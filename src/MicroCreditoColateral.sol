// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// [IE6 - Ecosistema DeFi e Interfaces]
// Importación de las interfaces y contratos base de OpenZeppelin.
// Estas importaciones son resueltas de forma nativa por Remix IDE al usar rutas de npm.
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

// [IE9 - Rol de Oráculos]
// Interfaz mínima de un feed de precios de Chainlink (AggregatorV3Interface).
// Se declara aquí para no agregar dependencias: solo se usan las dos funciones que necesitamos.
// En Sepolia se conecta al feed ETH/USD de Chainlink; en pruebas locales, a MockOraculoPrecio.
interface AggregatorV3Interface {
    function decimals() external view returns (uint8);

    function latestRoundData()
        external
        view
        returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);
}

/**
 * @title MicroCreditoColateral
 * @author Docente Fundamentos de Blockchain (BCY0010) - Duoc UC (base) · Renato Pomeri (TODOs y mejoras)
 * @dev Contrato pedagógico para la Evaluación Final Transversal (EFT).
 * Implementa un sistema simplificado de microcréditos DeFi donde el prestatario
 * deposita Ether como colateral a cambio de retirar tokens de prueba como préstamo.
 *
 * Mejoras sobre el boilerplate:
 *  - Sobrecolateralización mínima de 150 % medida con un oráculo de precio ETH/USD
 *    (en el boilerplate, 1 wei de garantía permitía retirar todo el pool).
 *  - Validación del oráculo: precio > 0 y no desactualizado (máximo 1 hora).
 *  - Liquidación también cuando el colateral cae bajo 120 % del crédito (caída de precio).
 *  - Funciones de consulta (obtenerEstado, ratioColateralActual, creditoMaximoPara) para la interfaz.
 *  Convención: 1 TCRED = 1 USD (ambos con 18 decimales).
 */
contract MicroCreditoColateral is ReentrancyGuard {

    // --- Parámetros del acuerdo (términos y condiciones) ---
    uint256 public constant RATIO_COLATERAL_PCT = 150;     // colateral mínimo al tomar el crédito: 150 %
    uint256 public constant UMBRAL_LIQUIDACION_PCT = 120;  // bajo este ratio el owner puede liquidar antes del plazo
    uint256 public constant MAX_ANTIGUEDAD_PRECIO = 1 hours; // precio más antiguo que esto se considera desactualizado

    // --- Participantes y Roles ---
    address public owner;     // Administrador/Prestamista del pool (dueño del contrato)
    address public borrower;  // Prestatario actual que ha tomado el crédito

    // --- Estado del Préstamo (Máquina de Estados) ---
    enum EstadoPrestamo { INACTIVO, ACTIVO, PAGADO, LIQUIDADO }
    EstadoPrestamo public estadoPrestamo;
    // Como el contrato vuelve a INACTIVO tras cada ciclo, se guarda cómo terminó el último préstamo
    // para que la interfaz y los auditores lo puedan ver (PAGADO o LIQUIDADO).
    EstadoPrestamo public ultimoCierre;
    address public ultimoPrestatario;

    // --- Variables de los Términos Financieros ---
    IERC20 public tokenCredito;               // Interfaz del Token ERC20 usado para el crédito
    AggregatorV3Interface public oraculoPrecio; // Feed de precio ETH/USD
    uint256 public montoColateral;     // Cantidad de Ether depositado en garantía (en Wei)
    uint256 public montoCredito;       // Cantidad de tokens otorgados en préstamo
    uint256 public timestampLimite;    // Plazo máximo para devolver los tokens y recuperar el Ether

    // --- Eventos para Auditoría y Trazabilidad (IE5) ---
    event ColateralDepositado(address indexed prestatario, uint256 cantidadEth, uint256 cantidadCredito, uint256 limiteTiempo);
    event PrestamoPagado(address indexed prestatario, uint256 cantidadReembolsadaEth);
    event GarantiaLiquidada(address indexed liquidador, uint256 cantidadEthLiquidada);
    event PrecioConsultado(uint256 precioEthUsd, uint256 valorColateralUsd, uint256 ratioPct);

    // --- Modificadores ---
    modifier onlyOwner() {
        require(msg.sender == owner, "Error: Solo el administrador puede realizar esta accion");
        _;
    }

    /**
     * @dev Constructor que establece al desplegador como administrador del contrato y define el token y el oráculo.
     * @param _tokenCredito Dirección del smart contract del token ERC20 (por ejemplo, MockERC20).
     * @param _oraculoPrecio Dirección del feed ETH/USD (Chainlink en Sepolia o MockOraculoPrecio en local).
     */
    constructor(address _tokenCredito, address _oraculoPrecio) {
        require(_tokenCredito != address(0) && _oraculoPrecio != address(0), "Direcciones invalidas");
        // [IE5 - Wallets y Llaves]
        // Se utiliza msg.sender para registrar de forma inmutable a la cuenta/wallet que firma la
        // transacción de despliegue del contrato, otorgándole el rol de administrador (owner).
        owner = msg.sender;
        tokenCredito = IERC20(_tokenCredito);
        oraculoPrecio = AggregatorV3Interface(_oraculoPrecio);
        estadoPrestamo = EstadoPrestamo.INACTIVO;
    }

    /**
     * @notice Permite al Prestatario depositar Ether (garantía) y retirar tokens de crédito automatizadamente.
     * @param _montoCredito Cantidad de tokens ERC20 que se solicitan en préstamo (18 decimales).
     * @param _duracionSegundos Plazo del préstamo expresado en segundos.
     */
    function depositarColateralYTomarCredito(uint256 _montoCredito, uint256 _duracionSegundos) external payable nonReentrant {

        // TODO 1: el préstamo debe estar INACTIVO. Evita que un segundo prestatario pise al primero
        // o que alguien tome un crédito mientras otro sigue abierto (hay un único préstamo global).
        require(estadoPrestamo == EstadoPrestamo.INACTIVO, "El prestamo ya esta activo o en otro estado");

        // TODO 2: debe enviarse Ether como garantía. Sin colateral no hay nada que liquidar si no paga.
        require(msg.value > 0, "El colateral depositado debe ser mayor a cero");

        // TODO 3: el crédito debe ser > 0 y el pool debe tener tokens suficientes para entregarlo.
        require(_montoCredito > 0, "El monto de credito debe ser mayor a cero");
        require(tokenCredito.balanceOf(address(this)) >= _montoCredito, "El contrato no cuenta con suficiente liquidez de credito");

        // TODO 4: el plazo debe ser > 0; con plazo 0 el préstamo nacería vencido.
        require(_duracionSegundos > 0, "La duracion del prestamo debe ser mayor a cero");

        // MEJORA (IE8/IE9): sobrecolateralización con oráculo.
        // valor del colateral en USD (18 decimales) * 100 >= crédito (1 TCRED = 1 USD) * 150.
        // Así, con 1 wei de garantía ya no se puede vaciar el pool.
        (uint256 precio, uint256 valorUsd) = _valorColateralUsd(msg.value);
        require(valorUsd * 100 >= _montoCredito * RATIO_COLATERAL_PCT, "Colateral insuficiente: se exige 150% del credito");

        // =========================================================================
        // REGISTRO DE DATOS Y FIRMA DIGITAL (Checks -> Effects)
        // =========================================================================
        // [IE5 - Wallets y Llaves]
        // msg.sender representa la dirección de la wallet que firma digitalmente la transacción.
        borrower = msg.sender;
        montoColateral = msg.value;
        montoCredito = _montoCredito;
        timestampLimite = block.timestamp + _duracionSegundos;
        estadoPrestamo = EstadoPrestamo.ACTIVO;

        // =========================================================================
        // TRANSFERENCIA AUTOMATIZADA (IE6) (Interactions)
        // =========================================================================
        // TODO 5: el contrato entrega los tokens al prestatario; si transfer devuelve false, revierte todo.
        require(tokenCredito.transfer(borrower, _montoCredito), "Fallo la transferencia del credito");

        emit PrecioConsultado(precio, valorUsd, (valorUsd * 100) / _montoCredito);
        emit ColateralDepositado(borrower, msg.value, _montoCredito, timestampLimite);
    }

    /**
     * @notice Permite al Prestatario pagar su deuda devolviendo los tokens ERC20 al contrato para recuperar su Ether.
     * @dev Requiere un approve previo del prestatario sobre el token por al menos montoCredito.
     */
    function pagarPrestamo() external nonReentrant {

        // TODO 6: solo se paga un préstamo ACTIVO (no uno inexistente ni ya cerrado).
        require(estadoPrestamo == EstadoPrestamo.ACTIVO, "El prestamo no esta activo");

        // [IE5 - Wallets y Llaves]
        // TODO 7: solo el prestatario original paga y recupera SU colateral; la identidad la da la firma (msg.sender).
        require(msg.sender == borrower, "Solo el prestatario original puede pagar la deuda");

        // TODO 8: el pago debe llegar dentro del plazo; después, el colateral queda a disposición de la liquidación.
        require(block.timestamp <= timestampLimite, "El plazo para pagar la deuda ha expirado");

        // Effects: se marca PAGADO antes de mover fondos (patrón Checks-Effects-Interactions).
        estadoPrestamo = EstadoPrestamo.PAGADO;
        address prestatario = borrower;
        uint256 colateral = montoColateral;

        // TODO 9: el contrato retira los tokens del prestatario (necesita approve previo). Si falla, revierte todo.
        require(tokenCredito.transferFrom(msg.sender, address(this), montoCredito), "Fallo la devolucion de tokens de credito");

        // Se limpian los datos ANTES de enviar Ether, para que una reentrada no encuentre colateral que reclamar.
        _resetPrestamo(EstadoPrestamo.PAGADO, prestatario);

        // TODO 10: devolver el Ether con .call (no .transfer, que limita a 2300 gas) y comprobar el resultado.
        (bool success, ) = payable(prestatario).call{value: colateral}("");
        require(success, "Fallo el reintegro de Ether del colateral");

        emit PrestamoPagado(prestatario, colateral);
    }

    /**
     * @notice Permite al administrador (owner) liquidar la garantía si el préstamo expira sin pago,
     *         o si el valor del colateral cae bajo el 120 % del crédito según el oráculo.
     */
    function liquidarGarantia() external onlyOwner nonReentrant {

        // TODO 11: solo se liquida un préstamo ACTIVO.
        require(estadoPrestamo == EstadoPrestamo.ACTIVO, "No hay prestamo activo para liquidar");

        // TODO 12: el plazo debe haber expirado (estrictamente mayor). MEJORA: o el colateral cayó bajo el umbral.
        // Si el plazo venció no se consulta el oráculo (evaluación en cortocircuito), así una falla del oráculo
        // no impide liquidar un préstamo vencido.
        require(
            block.timestamp > timestampLimite || _ratioActual() < UMBRAL_LIQUIDACION_PCT,
            "El plazo de pago aun no ha expirado y el colateral sigue sobre el umbral"
        );

        // Effects
        estadoPrestamo = EstadoPrestamo.LIQUIDADO;
        uint256 colateralALiquidar = montoColateral;
        _resetPrestamo(EstadoPrestamo.LIQUIDADO, borrower);

        // TODO 13: el Ether de la garantía pasa al administrador, con .call y verificación del resultado.
        (bool success, ) = payable(owner).call{value: colateralALiquidar}("");
        require(success, "Fallo la transferencia del colateral liquidado");

        emit GarantiaLiquidada(msg.sender, colateralALiquidar);
    }

    // =========================================================================
    // ORÁCULO (IE9)
    // =========================================================================

    /// @notice Precio ETH/USD del oráculo normalizado a 18 decimales. Revierte si es inválido o antiguo.
    function obtenerPrecioEthUsd() public view returns (uint256) {
        (, int256 answer, , uint256 updatedAt, ) = oraculoPrecio.latestRoundData();
        require(answer > 0, "Oraculo: precio invalido");
        require(updatedAt != 0 && updatedAt <= block.timestamp, "Oraculo: ronda incompleta");
        require(block.timestamp - updatedAt <= MAX_ANTIGUEDAD_PRECIO, "Oraculo: precio desactualizado");
        uint8 dec = oraculoPrecio.decimals();
        // Normalizar a 18 decimales (Chainlink ETH/USD usa 8).
        if (dec < 18) return uint256(answer) * 10 ** (18 - dec);
        return uint256(answer) / 10 ** (dec - 18);
    }

    /// @notice Crédito máximo (en TCRED con 18 decimales) que permite un colateral dado, al 150 %.
    function creditoMaximoPara(uint256 colateralWei) external view returns (uint256) {
        (, uint256 valorUsd) = _valorColateralUsd(colateralWei);
        return (valorUsd * 100) / RATIO_COLATERAL_PCT;
    }

    /// @notice Ratio actual colateral/crédito en porcentaje (0 si no hay préstamo activo).
    function ratioColateralActual() external view returns (uint256) {
        if (estadoPrestamo != EstadoPrestamo.ACTIVO) return 0;
        return _ratioActual();
    }

    /**
     * @notice Estado completo para la interfaz (una sola llamada de lectura, sin gas).
     */
    function obtenerEstado()
        external
        view
        returns (
            EstadoPrestamo estado,
            address prestatario,
            uint256 colateralWei,
            uint256 credito,
            uint256 vencimiento,
            uint256 liquidezPool,
            uint256 balanceEthContrato,
            EstadoPrestamo cierreAnterior,
            address prestatarioAnterior
        )
    {
        return (
            estadoPrestamo,
            borrower,
            montoColateral,
            montoCredito,
            timestampLimite,
            tokenCredito.balanceOf(address(this)),
            address(this).balance,
            ultimoCierre,
            ultimoPrestatario
        );
    }

    // =========================================================================
    // INTERNAS
    // =========================================================================

    function _valorColateralUsd(uint256 colateralWei) internal view returns (uint256 precio, uint256 valorUsd) {
        precio = obtenerPrecioEthUsd();          // USD por ETH, 18 decimales
        valorUsd = (colateralWei * precio) / 1e18; // USD con 18 decimales
    }

    function _ratioActual() internal view returns (uint256) {
        (, uint256 valorUsd) = _valorColateralUsd(montoColateral);
        return (valorUsd * 100) / montoCredito;
    }

    /**
     * @dev Restablece las variables para permitir un nuevo ciclo y registra cómo terminó el anterior.
     */
    function _resetPrestamo(EstadoPrestamo cierre, address prestatario) internal {
        ultimoCierre = cierre;
        ultimoPrestatario = prestatario;
        borrower = address(0);
        montoColateral = 0;
        montoCredito = 0;
        timestampLimite = 0;
        estadoPrestamo = EstadoPrestamo.INACTIVO;
    }

    // =========================================================================
    // MARCADORES CONCEPTUALES PARA LA RÚBRICA Y EVALUACIÓN FINAL
    // =========================================================================

    // [IE9 - Rol de Oráculos]
    /*
     * La blockchain no puede consultar precios externos por sí misma (ejecución determinista).
     * El feed de Chainlink agrega el precio ETH/USD de varios operadores y lo publica en la cadena.
     * Este contrato lo usa para (1) exigir 150 % de colateral al otorgar y (2) permitir liquidar si el
     * ratio cae bajo 120 %. Riesgos: precio desactualizado (se controla con MAX_ANTIGUEDAD_PRECIO),
     * precio inválido (se exige > 0) y dependencia del proveedor (punto único de falla parcial).
     */

    // [IE11 - Marco Normativo y Ético]
    /*
     * Ver informe: Ley 21.521 (Fintec), protección de datos personales (Ley 19.628 / Ley 21.719),
     * Ley Marco de Ciberseguridad 21.663, y dilemas éticos de la liquidación algorítmica y la
     * exclusión financiera por sobrecolateralización.
     */
}
