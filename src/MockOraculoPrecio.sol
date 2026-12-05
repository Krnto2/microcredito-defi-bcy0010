// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title MockOraculoPrecio
 * @dev Oráculo de precio falso, SOLO para pruebas locales. Imita la interfaz AggregatorV3 de Chainlink
 *      (8 decimales) y permite fijar el precio y la hora de actualización para probar caídas de precio,
 *      precios inválidos y precios desactualizados. En Sepolia se usa el feed real ETH/USD de Chainlink.
 */
contract MockOraculoPrecio {
    int256 public precio;       // USD por ETH con 8 decimales (ej. 2000 USD = 2000_00000000)
    uint256 public actualizadoEn;
    uint80 public ronda;

    constructor(int256 _precioInicial) {
        fijarPrecio(_precioInicial);
    }

    function decimals() external pure returns (uint8) {
        return 8;
    }

    function fijarPrecio(int256 _precio) public {
        precio = _precio;
        actualizadoEn = block.timestamp;
        ronda++;
    }

    function fijarActualizadoEn(uint256 _timestamp) external {
        actualizadoEn = _timestamp;
    }

    function latestRoundData()
        external
        view
        returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound)
    {
        return (ronda, precio, actualizadoEn, actualizadoEn, ronda);
    }
}
