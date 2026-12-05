# Microcréditos colateralizados en DeFi — EFT BCY0010

Proyecto de la Evaluación Final Transversal de **Fundamentos de Blockchain (BCY0010)**, Duoc UC, sección 004D.
Estudiante: Renato Pomeri · Docente: José Molina.

Basado en el repositorio del docente [`worktechcode/eft_microcredito_defi`](https://github.com/worktechcode/eft_microcredito_defi):
se completaron los 13 TODOs y se agregaron mejoras de seguridad con un oráculo de precios.

> ⚠️ Proyecto académico. Solo red de pruebas **Sepolia**. No envíe fondos reales.

## Qué hace

1. El **prestatario** deposita ETH como garantía y recibe tokens **TCRED** (ERC-20 de prueba, 1 TCRED = 1 USD).
2. El contrato consulta el precio **ETH/USD de Chainlink** y exige que la garantía valga al menos **150 %** del crédito.
3. Para pagar, el prestatario autoriza (`approve`) los TCRED y llama a `pagarPrestamo()`; el contrato los retira (`transferFrom`) y le devuelve su ETH.
4. Si vence el plazo sin pago, o si el colateral cae bajo **120 %** del crédito, el **administrador** puede liquidar la garantía.

## Arquitectura

```
 Navegador (web/index.html, ethers v6)
   │  firma de términos (signMessage, ECDSA)        lectura: RPC público de Sepolia
   │  transacciones firmadas en MetaMask
   ▼
 MicroCreditoColateral.sol ──transfer/transferFrom──► MockERC20 (TCRED)
   │ latestRoundData()
   ▼
 Chainlink ETH/USD (Sepolia) 0x694AA1769357215DE4FAC081bf1f309aDC325306
```

| Archivo | Descripción |
|---|---|
| `src/MicroCreditoColateral.sol` | Contrato principal: máquina de estados INACTIVO → ACTIVO → PAGADO/LIQUIDADO, oráculo, ratio 150 %, CEI + `ReentrancyGuard` |
| `src/MockERC20.sol` | Token de crédito TCRED (de prueba, `mint` público) |
| `src/MockOraculoPrecio.sol` | Oráculo falso **solo para pruebas locales** |
| `test/MicroCreditoColateral.test.js` | 19 pruebas (Hardhat 3 + node:test) |
| `web/index.html` | Interfaz: participantes, términos, estado, funciones y firma digital para iniciar |

### Mejoras respecto del boilerplate
- **Sobrecolateralización con oráculo**: en el original, 1 wei de garantía permitía retirar todo el pool.
- **Validación del oráculo**: precio > 0 y antigüedad ≤ 1 hora.
- **Liquidación por caída de precio** (ratio < 120 %), además de la liquidación por plazo vencido.
- Reintegros con `.call` + `require(success)`, efectos antes de las interacciones.
- `obtenerEstado()`, `ratioColateralActual()`, `creditoMaximoPara()` para la interfaz; `ultimoCierre` registra si el último préstamo terminó PAGADO o LIQUIDADO.

## Cómo correr las pruebas

```bash
npm install
npx hardhat test          # 19 pruebas en red local simulada
npx hardhat run deploy.js # despliegue local de demostración (usa oráculo falso)
```

Para probar la interfaz en local: `npx hardhat node`, `npx hardhat run deploy.js --network localhost`,
`node scripts/servir.cjs` y abrir `http://127.0.0.1:8080/?local=1&contrato=<dirección>`.

## Despliegue en Sepolia

Se despliega con **Remix + Injected Provider (MetaMask)**: no hay claves privadas en el repositorio.

| Elemento | Dirección |
|---|---|
| MockERC20 (TCRED) | [`0x2696c945145a58983f565e85f25c2ca2a9e62749`](https://sepolia.etherscan.io/address/0x2696c945145a58983f565e85f25c2ca2a9e62749) |
| MicroCreditoColateral | [`0xcf1929415d17e0c82ed14b230d4e81c33b051710`](https://sepolia.etherscan.io/address/0xcf1929415d17e0c82ed14b230d4e81c33b051710) |
| Oráculo Chainlink ETH/USD | `0x694AA1769357215DE4FAC081bf1f309aDC325306` |

**Aplicación:** https://krnto2.github.io/microcredito-defi-bcy0010/ (requiere MetaMask en Sepolia)

## Limitaciones conocidas
Préstamo único global; sin interés; pool fondeado por el administrador; token de prueba con `mint` público;
precio del oráculo de testnet; sin KYC/AML; liquidación solo por el administrador (no pública).

## Licencia
MIT (como el repositorio base).
