// Sources flattened with hardhat v3.9.0 https://hardhat.org

// SPDX-License-Identifier: MIT

// File npm/@openzeppelin/contracts@5.6.1/token/ERC20/IERC20.sol

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.4.0) (token/ERC20/IERC20.sol)

pragma solidity >=0.4.16;

/**
 * @dev Interface of the ERC-20 standard as defined in the ERC.
 */
interface IERC20 {
    /**
     * @dev Emitted when `value` tokens are moved from one account (`from`) to
     * another (`to`).
     *
     * Note that `value` may be zero.
     */
    event Transfer(address indexed from, address indexed to, uint256 value);

    /**
     * @dev Emitted when the allowance of a `spender` for an `owner` is set by
     * a call to {approve}. `value` is the new allowance.
     */
    event Approval(address indexed owner, address indexed spender, uint256 value);

    /**
     * @dev Returns the value of tokens in existence.
     */
    function totalSupply() external view returns (uint256);

    /**
     * @dev Returns the value of tokens owned by `account`.
     */
    function balanceOf(address account) external view returns (uint256);

    /**
     * @dev Moves a `value` amount of tokens from the caller's account to `to`.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transfer(address to, uint256 value) external returns (bool);

    /**
     * @dev Returns the remaining number of tokens that `spender` will be
     * allowed to spend on behalf of `owner` through {transferFrom}. This is
     * zero by default.
     *
     * This value changes when {approve} or {transferFrom} are called.
     */
    function allowance(address owner, address spender) external view returns (uint256);

    /**
     * @dev Sets a `value` amount of tokens as the allowance of `spender` over the
     * caller's tokens.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * IMPORTANT: Beware that changing an allowance with this method brings the risk
     * that someone may use both the old and the new allowance by unfortunate
     * transaction ordering. One possible solution to mitigate this race
     * condition is to first reduce the spender's allowance to 0 and set the
     * desired value afterwards:
     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729
     *
     * Emits an {Approval} event.
     */
    function approve(address spender, uint256 value) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to` using the
     * allowance mechanism. `value` is then deducted from the caller's
     * allowance.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transferFrom(address from, address to, uint256 value) external returns (bool);
}


// File npm/@openzeppelin/contracts@5.6.1/utils/StorageSlot.sol

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.1.0) (utils/StorageSlot.sol)
// This file was procedurally generated from scripts/generate/templates/StorageSlot.js.

pragma solidity ^0.8.20;

/**
 * @dev Library for reading and writing primitive types to specific storage slots.
 *
 * Storage slots are often used to avoid storage conflict when dealing with upgradeable contracts.
 * This library helps with reading and writing to such slots without the need for inline assembly.
 *
 * The functions in this library return Slot structs that contain a `value` member that can be used to read or write.
 *
 * Example usage to set ERC-1967 implementation slot:
 * ```solidity
 * contract ERC1967 {
 *     // Define the slot. Alternatively, use the SlotDerivation library to derive the slot.
 *     bytes32 internal constant _IMPLEMENTATION_SLOT = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
 *
 *     function _getImplementation() internal view returns (address) {
 *         return StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value;
 *     }
 *
 *     function _setImplementation(address newImplementation) internal {
 *         require(newImplementation.code.length > 0);
 *         StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
 *     }
 * }
 * ```
 *
 * TIP: Consider using this library along with {SlotDerivation}.
 */
library StorageSlot {
    struct AddressSlot {
        address value;
    }

    struct BooleanSlot {
        bool value;
    }

    struct Bytes32Slot {
        bytes32 value;
    }

    struct Uint256Slot {
        uint256 value;
    }

    struct Int256Slot {
        int256 value;
    }

    struct StringSlot {
        string value;
    }

    struct BytesSlot {
        bytes value;
    }

    /**
     * @dev Returns an `AddressSlot` with member `value` located at `slot`.
     */
    function getAddressSlot(bytes32 slot) internal pure returns (AddressSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `BooleanSlot` with member `value` located at `slot`.
     */
    function getBooleanSlot(bytes32 slot) internal pure returns (BooleanSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `Bytes32Slot` with member `value` located at `slot`.
     */
    function getBytes32Slot(bytes32 slot) internal pure returns (Bytes32Slot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `Uint256Slot` with member `value` located at `slot`.
     */
    function getUint256Slot(bytes32 slot) internal pure returns (Uint256Slot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `Int256Slot` with member `value` located at `slot`.
     */
    function getInt256Slot(bytes32 slot) internal pure returns (Int256Slot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `StringSlot` with member `value` located at `slot`.
     */
    function getStringSlot(bytes32 slot) internal pure returns (StringSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns an `StringSlot` representation of the string storage pointer `store`.
     */
    function getStringSlot(string storage store) internal pure returns (StringSlot storage r) {
        assembly ("memory-safe") {
            r.slot := store.slot
        }
    }

    /**
     * @dev Returns a `BytesSlot` with member `value` located at `slot`.
     */
    function getBytesSlot(bytes32 slot) internal pure returns (BytesSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns an `BytesSlot` representation of the bytes storage pointer `store`.
     */
    function getBytesSlot(bytes storage store) internal pure returns (BytesSlot storage r) {
        assembly ("memory-safe") {
            r.slot := store.slot
        }
    }
}


// File npm/@openzeppelin/contracts@5.6.1/utils/ReentrancyGuard.sol

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.5.0) (utils/ReentrancyGuard.sol)

pragma solidity ^0.8.20;

/**
 * @dev Contract module that helps prevent reentrant calls to a function.
 *
 * Inheriting from `ReentrancyGuard` will make the {nonReentrant} modifier
 * available, which can be applied to functions to make sure there are no nested
 * (reentrant) calls to them.
 *
 * Note that because there is a single `nonReentrant` guard, functions marked as
 * `nonReentrant` may not call one another. This can be worked around by making
 * those functions `private`, and then adding `external` `nonReentrant` entry
 * points to them.
 *
 * TIP: If EIP-1153 (transient storage) is available on the chain you're deploying at,
 * consider using {ReentrancyGuardTransient} instead.
 *
 * TIP: If you would like to learn more about reentrancy and alternative ways
 * to protect against it, check out our blog post
 * https://blog.openzeppelin.com/reentrancy-after-istanbul/[Reentrancy After Istanbul].
 *
 * IMPORTANT: Deprecated. This storage-based reentrancy guard will be removed and replaced
 * by the {ReentrancyGuardTransient} variant in v6.0.
 *
 * @custom:stateless
 */
abstract contract ReentrancyGuard {
    using StorageSlot for bytes32;

    // keccak256(abi.encode(uint256(keccak256("openzeppelin.storage.ReentrancyGuard")) - 1)) & ~bytes32(uint256(0xff))
    bytes32 private constant REENTRANCY_GUARD_STORAGE =
        0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00;

    // Booleans are more expensive than uint256 or any type that takes up a full
    // word because each write operation emits an extra SLOAD to first read the
    // slot's contents, replace the bits taken up by the boolean, and then write
    // back. This is the compiler's defense against contract upgrades and
    // pointer aliasing, and it cannot be disabled.

    // The values being non-zero value makes deployment a bit more expensive,
    // but in exchange the refund on every call to nonReentrant will be lower in
    // amount. Since refunds are capped to a percentage of the total
    // transaction's gas, it is best to keep them low in cases like this one, to
    // increase the likelihood of the full refund coming into effect.
    uint256 private constant NOT_ENTERED = 1;
    uint256 private constant ENTERED = 2;

    /**
     * @dev Unauthorized reentrant call.
     */
    error ReentrancyGuardReentrantCall();

    constructor() {
        _reentrancyGuardStorageSlot().getUint256Slot().value = NOT_ENTERED;
    }

    /**
     * @dev Prevents a contract from calling itself, directly or indirectly.
     * Calling a `nonReentrant` function from another `nonReentrant`
     * function is not supported. It is possible to prevent this from happening
     * by making the `nonReentrant` function external, and making it call a
     * `private` function that does the actual work.
     */
    modifier nonReentrant() {
        _nonReentrantBefore();
        _;
        _nonReentrantAfter();
    }

    /**
     * @dev A `view` only version of {nonReentrant}. Use to block view functions
     * from being called, preventing reading from inconsistent contract state.
     *
     * CAUTION: This is a "view" modifier and does not change the reentrancy
     * status. Use it only on view functions. For payable or non-payable functions,
     * use the standard {nonReentrant} modifier instead.
     */
    modifier nonReentrantView() {
        _nonReentrantBeforeView();
        _;
    }

    function _nonReentrantBeforeView() private view {
        if (_reentrancyGuardEntered()) {
            revert ReentrancyGuardReentrantCall();
        }
    }

    function _nonReentrantBefore() private {
        // On the first call to nonReentrant, _status will be NOT_ENTERED
        _nonReentrantBeforeView();

        // Any calls to nonReentrant after this point will fail
        _reentrancyGuardStorageSlot().getUint256Slot().value = ENTERED;
    }

    function _nonReentrantAfter() private {
        // By storing the original value once again, a refund is triggered (see
        // https://eips.ethereum.org/EIPS/eip-2200)
        _reentrancyGuardStorageSlot().getUint256Slot().value = NOT_ENTERED;
    }

    /**
     * @dev Returns true if the reentrancy guard is currently set to "entered", which indicates there is a
     * `nonReentrant` function in the call stack.
     */
    function _reentrancyGuardEntered() internal view returns (bool) {
        return _reentrancyGuardStorageSlot().getUint256Slot().value == ENTERED;
    }

    function _reentrancyGuardStorageSlot() internal pure virtual returns (bytes32) {
        return REENTRANCY_GUARD_STORAGE;
    }
}


// File src/MicroCreditoColateral.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

// [IE6 - Ecosistema DeFi e Interfaces]
// Importación de las interfaces y contratos base de OpenZeppelin.
// Estas importaciones son resueltas de forma nativa por Remix IDE al usar rutas de npm.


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


// File npm/@openzeppelin/contracts@5.6.1/interfaces/draft-IERC6093.sol

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.5.0) (interfaces/draft-IERC6093.sol)

pragma solidity >=0.8.4;

/**
 * @dev Standard ERC-20 Errors
 * Interface of the https://eips.ethereum.org/EIPS/eip-6093[ERC-6093] custom errors for ERC-20 tokens.
 */
interface IERC20Errors {
    /**
     * @dev Indicates an error related to the current `balance` of a `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     * @param balance Current balance for the interacting account.
     * @param needed Minimum amount required to perform a transfer.
     */
    error ERC20InsufficientBalance(address sender, uint256 balance, uint256 needed);

    /**
     * @dev Indicates a failure with the token `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     */
    error ERC20InvalidSender(address sender);

    /**
     * @dev Indicates a failure with the token `receiver`. Used in transfers.
     * @param receiver Address to which tokens are being transferred.
     */
    error ERC20InvalidReceiver(address receiver);

    /**
     * @dev Indicates a failure with the `spender`’s `allowance`. Used in transfers.
     * @param spender Address that may be allowed to operate on tokens without being their owner.
     * @param allowance Amount of tokens a `spender` is allowed to operate with.
     * @param needed Minimum amount required to perform a transfer.
     */
    error ERC20InsufficientAllowance(address spender, uint256 allowance, uint256 needed);

    /**
     * @dev Indicates a failure with the `approver` of a token to be approved. Used in approvals.
     * @param approver Address initiating an approval operation.
     */
    error ERC20InvalidApprover(address approver);

    /**
     * @dev Indicates a failure with the `spender` to be approved. Used in approvals.
     * @param spender Address that may be allowed to operate on tokens without being their owner.
     */
    error ERC20InvalidSpender(address spender);
}

/**
 * @dev Standard ERC-721 Errors
 * Interface of the https://eips.ethereum.org/EIPS/eip-6093[ERC-6093] custom errors for ERC-721 tokens.
 */
interface IERC721Errors {
    /**
     * @dev Indicates that an address can't be an owner. For example, `address(0)` is a forbidden owner in ERC-721.
     * Used in balance queries.
     * @param owner Address of the current owner of a token.
     */
    error ERC721InvalidOwner(address owner);

    /**
     * @dev Indicates a `tokenId` whose `owner` is the zero address.
     * @param tokenId Identifier number of a token.
     */
    error ERC721NonexistentToken(uint256 tokenId);

    /**
     * @dev Indicates an error related to the ownership over a particular token. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     * @param tokenId Identifier number of a token.
     * @param owner Address of the current owner of a token.
     */
    error ERC721IncorrectOwner(address sender, uint256 tokenId, address owner);

    /**
     * @dev Indicates a failure with the token `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     */
    error ERC721InvalidSender(address sender);

    /**
     * @dev Indicates a failure with the token `receiver`. Used in transfers.
     * @param receiver Address to which tokens are being transferred.
     */
    error ERC721InvalidReceiver(address receiver);

    /**
     * @dev Indicates a failure with the `operator`’s approval. Used in transfers.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     * @param tokenId Identifier number of a token.
     */
    error ERC721InsufficientApproval(address operator, uint256 tokenId);

    /**
     * @dev Indicates a failure with the `approver` of a token to be approved. Used in approvals.
     * @param approver Address initiating an approval operation.
     */
    error ERC721InvalidApprover(address approver);

    /**
     * @dev Indicates a failure with the `operator` to be approved. Used in approvals.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     */
    error ERC721InvalidOperator(address operator);
}

/**
 * @dev Standard ERC-1155 Errors
 * Interface of the https://eips.ethereum.org/EIPS/eip-6093[ERC-6093] custom errors for ERC-1155 tokens.
 */
interface IERC1155Errors {
    /**
     * @dev Indicates an error related to the current `balance` of a `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     * @param balance Current balance for the interacting account.
     * @param needed Minimum amount required to perform a transfer.
     * @param tokenId Identifier number of a token.
     */
    error ERC1155InsufficientBalance(address sender, uint256 balance, uint256 needed, uint256 tokenId);

    /**
     * @dev Indicates a failure with the token `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     */
    error ERC1155InvalidSender(address sender);

    /**
     * @dev Indicates a failure with the token `receiver`. Used in transfers.
     * @param receiver Address to which tokens are being transferred.
     */
    error ERC1155InvalidReceiver(address receiver);

    /**
     * @dev Indicates a failure with the `operator`’s approval. Used in transfers.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     * @param owner Address of the current owner of a token.
     */
    error ERC1155MissingApprovalForAll(address operator, address owner);

    /**
     * @dev Indicates a failure with the `approver` of a token to be approved. Used in approvals.
     * @param approver Address initiating an approval operation.
     */
    error ERC1155InvalidApprover(address approver);

    /**
     * @dev Indicates a failure with the `operator` to be approved. Used in approvals.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     */
    error ERC1155InvalidOperator(address operator);

    /**
     * @dev Indicates an array length mismatch between ids and values in a safeBatchTransferFrom operation.
     * Used in batch transfers.
     * @param idsLength Length of the array of token identifiers
     * @param valuesLength Length of the array of token amounts
     */
    error ERC1155InvalidArrayLength(uint256 idsLength, uint256 valuesLength);
}


// File npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/IERC20Metadata.sol

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.4.0) (token/ERC20/extensions/IERC20Metadata.sol)

pragma solidity >=0.6.2;

/**
 * @dev Interface for the optional metadata functions from the ERC-20 standard.
 */
interface IERC20Metadata is IERC20 {
    /**
     * @dev Returns the name of the token.
     */
    function name() external view returns (string memory);

    /**
     * @dev Returns the symbol of the token.
     */
    function symbol() external view returns (string memory);

    /**
     * @dev Returns the decimals places of the token.
     */
    function decimals() external view returns (uint8);
}


// File npm/@openzeppelin/contracts@5.6.1/utils/Context.sol

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.0.1) (utils/Context.sol)

pragma solidity ^0.8.20;

/**
 * @dev Provides information about the current execution context, including the
 * sender of the transaction and its data. While these are generally available
 * via msg.sender and msg.data, they should not be accessed in such a direct
 * manner, since when dealing with meta-transactions the account sending and
 * paying for execution may not be the actual sender (as far as an application
 * is concerned).
 *
 * This contract is only required for intermediate, library-like contracts.
 */
abstract contract Context {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }

    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }

    function _contextSuffixLength() internal view virtual returns (uint256) {
        return 0;
    }
}


// File npm/@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.5.0) (token/ERC20/ERC20.sol)

pragma solidity ^0.8.20;




/**
 * @dev Implementation of the {IERC20} interface.
 *
 * This implementation is agnostic to the way tokens are created. This means
 * that a supply mechanism has to be added in a derived contract using {_mint}.
 *
 * TIP: For a detailed writeup see our guide
 * https://forum.openzeppelin.com/t/how-to-implement-erc20-supply-mechanisms/226[How
 * to implement supply mechanisms].
 *
 * The default value of {decimals} is 18. To change this, you should override
 * this function so it returns a different value.
 *
 * We have followed general OpenZeppelin Contracts guidelines: functions revert
 * instead returning `false` on failure. This behavior is nonetheless
 * conventional and does not conflict with the expectations of ERC-20
 * applications.
 */
abstract contract ERC20 is Context, IERC20, IERC20Metadata, IERC20Errors {
    mapping(address account => uint256) private _balances;

    mapping(address account => mapping(address spender => uint256)) private _allowances;

    uint256 private _totalSupply;

    string private _name;
    string private _symbol;

    /**
     * @dev Sets the values for {name} and {symbol}.
     *
     * Both values are immutable: they can only be set once during construction.
     */
    constructor(string memory name_, string memory symbol_) {
        _name = name_;
        _symbol = symbol_;
    }

    /**
     * @dev Returns the name of the token.
     */
    function name() public view virtual returns (string memory) {
        return _name;
    }

    /**
     * @dev Returns the symbol of the token, usually a shorter version of the
     * name.
     */
    function symbol() public view virtual returns (string memory) {
        return _symbol;
    }

    /**
     * @dev Returns the number of decimals used to get its user representation.
     * For example, if `decimals` equals `2`, a balance of `505` tokens should
     * be displayed to a user as `5.05` (`505 / 10 ** 2`).
     *
     * Tokens usually opt for a value of 18, imitating the relationship between
     * Ether and Wei. This is the default value returned by this function, unless
     * it's overridden.
     *
     * NOTE: This information is only used for _display_ purposes: it in
     * no way affects any of the arithmetic of the contract, including
     * {IERC20-balanceOf} and {IERC20-transfer}.
     */
    function decimals() public view virtual returns (uint8) {
        return 18;
    }

    /// @inheritdoc IERC20
    function totalSupply() public view virtual returns (uint256) {
        return _totalSupply;
    }

    /// @inheritdoc IERC20
    function balanceOf(address account) public view virtual returns (uint256) {
        return _balances[account];
    }

    /**
     * @dev See {IERC20-transfer}.
     *
     * Requirements:
     *
     * - `to` cannot be the zero address.
     * - the caller must have a balance of at least `value`.
     */
    function transfer(address to, uint256 value) public virtual returns (bool) {
        address owner = _msgSender();
        _transfer(owner, to, value);
        return true;
    }

    /// @inheritdoc IERC20
    function allowance(address owner, address spender) public view virtual returns (uint256) {
        return _allowances[owner][spender];
    }

    /**
     * @dev See {IERC20-approve}.
     *
     * NOTE: If `value` is the maximum `uint256`, the allowance is not updated on
     * `transferFrom`. This is semantically equivalent to an infinite approval.
     *
     * Requirements:
     *
     * - `spender` cannot be the zero address.
     */
    function approve(address spender, uint256 value) public virtual returns (bool) {
        address owner = _msgSender();
        _approve(owner, spender, value);
        return true;
    }

    /**
     * @dev See {IERC20-transferFrom}.
     *
     * Skips emitting an {Approval} event indicating an allowance update. This is not
     * required by the ERC. See {xref-ERC20-_approve-address-address-uint256-bool-}[_approve].
     *
     * NOTE: Does not update the allowance if the current allowance
     * is the maximum `uint256`.
     *
     * Requirements:
     *
     * - `from` and `to` cannot be the zero address.
     * - `from` must have a balance of at least `value`.
     * - the caller must have allowance for ``from``'s tokens of at least
     * `value`.
     */
    function transferFrom(address from, address to, uint256 value) public virtual returns (bool) {
        address spender = _msgSender();
        _spendAllowance(from, spender, value);
        _transfer(from, to, value);
        return true;
    }

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to`.
     *
     * This internal function is equivalent to {transfer}, and can be used to
     * e.g. implement automatic token fees, slashing mechanisms, etc.
     *
     * Emits a {Transfer} event.
     *
     * NOTE: This function is not virtual, {_update} should be overridden instead.
     */
    function _transfer(address from, address to, uint256 value) internal {
        if (from == address(0)) {
            revert ERC20InvalidSender(address(0));
        }
        if (to == address(0)) {
            revert ERC20InvalidReceiver(address(0));
        }
        _update(from, to, value);
    }

    /**
     * @dev Transfers a `value` amount of tokens from `from` to `to`, or alternatively mints (or burns) if `from`
     * (or `to`) is the zero address. All customizations to transfers, mints, and burns should be done by overriding
     * this function.
     *
     * Emits a {Transfer} event.
     */
    function _update(address from, address to, uint256 value) internal virtual {
        if (from == address(0)) {
            // Overflow check required: The rest of the code assumes that totalSupply never overflows
            _totalSupply += value;
        } else {
            uint256 fromBalance = _balances[from];
            if (fromBalance < value) {
                revert ERC20InsufficientBalance(from, fromBalance, value);
            }
            unchecked {
                // Overflow not possible: value <= fromBalance <= totalSupply.
                _balances[from] = fromBalance - value;
            }
        }

        if (to == address(0)) {
            unchecked {
                // Overflow not possible: value <= totalSupply or value <= fromBalance <= totalSupply.
                _totalSupply -= value;
            }
        } else {
            unchecked {
                // Overflow not possible: balance + value is at most totalSupply, which we know fits into a uint256.
                _balances[to] += value;
            }
        }

        emit Transfer(from, to, value);
    }

    /**
     * @dev Creates a `value` amount of tokens and assigns them to `account`, by transferring it from address(0).
     * Relies on the `_update` mechanism
     *
     * Emits a {Transfer} event with `from` set to the zero address.
     *
     * NOTE: This function is not virtual, {_update} should be overridden instead.
     */
    function _mint(address account, uint256 value) internal {
        if (account == address(0)) {
            revert ERC20InvalidReceiver(address(0));
        }
        _update(address(0), account, value);
    }

    /**
     * @dev Destroys a `value` amount of tokens from `account`, lowering the total supply.
     * Relies on the `_update` mechanism.
     *
     * Emits a {Transfer} event with `to` set to the zero address.
     *
     * NOTE: This function is not virtual, {_update} should be overridden instead
     */
    function _burn(address account, uint256 value) internal {
        if (account == address(0)) {
            revert ERC20InvalidSender(address(0));
        }
        _update(account, address(0), value);
    }

    /**
     * @dev Sets `value` as the allowance of `spender` over the `owner`'s tokens.
     *
     * This internal function is equivalent to `approve`, and can be used to
     * e.g. set automatic allowances for certain subsystems, etc.
     *
     * Emits an {Approval} event.
     *
     * Requirements:
     *
     * - `owner` cannot be the zero address.
     * - `spender` cannot be the zero address.
     *
     * Overrides to this logic should be done to the variant with an additional `bool emitEvent` argument.
     */
    function _approve(address owner, address spender, uint256 value) internal {
        _approve(owner, spender, value, true);
    }

    /**
     * @dev Variant of {_approve} with an optional flag to enable or disable the {Approval} event.
     *
     * By default (when calling {_approve}) the flag is set to true. On the other hand, approval changes made by
     * `_spendAllowance` during the `transferFrom` operation sets the flag to false. This saves gas by not emitting any
     * `Approval` event during `transferFrom` operations.
     *
     * Anyone who wishes to continue emitting `Approval` events on the `transferFrom` operation can force the flag to
     * true using the following override:
     *
     * ```solidity
     * function _approve(address owner, address spender, uint256 value, bool) internal virtual override {
     *     super._approve(owner, spender, value, true);
     * }
     * ```
     *
     * Requirements are the same as {_approve}.
     */
    function _approve(address owner, address spender, uint256 value, bool emitEvent) internal virtual {
        if (owner == address(0)) {
            revert ERC20InvalidApprover(address(0));
        }
        if (spender == address(0)) {
            revert ERC20InvalidSpender(address(0));
        }
        _allowances[owner][spender] = value;
        if (emitEvent) {
            emit Approval(owner, spender, value);
        }
    }

    /**
     * @dev Updates `owner`'s allowance for `spender` based on spent `value`.
     *
     * Does not update the allowance value in case of infinite allowance.
     * Revert if not enough allowance is available.
     *
     * Does not emit an {Approval} event.
     */
    function _spendAllowance(address owner, address spender, uint256 value) internal virtual {
        uint256 currentAllowance = allowance(owner, spender);
        if (currentAllowance < type(uint256).max) {
            if (currentAllowance < value) {
                revert ERC20InsufficientAllowance(spender, currentAllowance, value);
            }
            unchecked {
                _approve(owner, spender, currentAllowance - value, false);
            }
        }
    }
}


// File src/MockERC20.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

// [IE6 - Ecosistema DeFi e Interfaces]
// Importación directa del contrato base ERC20 de OpenZeppelin.

/**
 * @title MockERC20
 * @author Docente Fundamentos de Blockchain (BCY0010) - Duoc UC
 * @dev Token de prueba para simular el otorgamiento de crédito en el laboratorio.
 * Permite acuñar tokens de prueba a libre demanda para facilitar las simulaciones locales.
 */
contract MockERC20 is ERC20 {
    
    /**
     * @dev Constructor que inicializa el token con nombre "Token Credito Prueba" y símbolo "TCRED".
     * Acuña 1,000,000 de tokens al creador del contrato para fondear el pool inicial de préstamos.
     */
    constructor() ERC20("Token Credito Prueba", "TCRED") {
        // [IE5 - Wallets y Llaves]
        // Acuñamos balance a la wallet que despliega el contrato (msg.sender) para que actúe como
        // el fondeador del contrato de préstamos.
        _mint(msg.sender, 1_000_000 * 10**decimals());
    }

    /**
     * @notice Permite a cualquier cuenta acuñar tokens de prueba (simulación de faucet).
     * @param to Dirección que recibirá los tokens.
     * @param amount Cantidad de tokens a crear (en Wei de token, 18 decimales).
     */
    function mint(address to, uint256 amount) external {
        _mint(to, amount);
    }
}

