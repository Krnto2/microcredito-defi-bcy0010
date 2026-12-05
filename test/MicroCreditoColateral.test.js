import { describe, it, before, beforeEach } from "node:test";
import assert from "node:assert";
import hre from "hardhat";

// Pruebas locales (red simulada de Hardhat, NO Sepolia).
// Precio inicial del oráculo falso: 2000 USD/ETH (8 decimales, como Chainlink).
const PRECIO_INICIAL = 2000n * 10n ** 8n;

describe("MicroCreditoColateral", function () {
  let ethers, provider;
  let mockToken, oraculo, microCredito, microAddr;
  let owner, borrower, otro;

  before(async function () {
    const connection = await hre.network.create();
    ethers = connection.ethers;
    provider = connection.provider;
  });

  beforeEach(async function () {
    [owner, borrower, otro] = await ethers.getSigners();

    mockToken = await ethers.deployContract("MockERC20");
    oraculo = await ethers.deployContract("MockOraculoPrecio", [PRECIO_INICIAL]);
    microCredito = await ethers.deployContract("MicroCreditoColateral", [
      await mockToken.getAddress(),
      await oraculo.getAddress(),
    ]);
    microAddr = await microCredito.getAddress();

    // Fondear el pool del contrato de préstamo
    await (await mockToken.transfer(microAddr, ethers.parseEther("10000"))).wait();
  });

  async function avanzarTiempo(segundos) {
    await provider.request({ method: "evm_increaseTime", params: [segundos] });
    await provider.request({ method: "evm_mine", params: [] });
  }

  async function tomarCredito(monto = "100", colateral = "1", duracion = 3600) {
    const tx = await microCredito
      .connect(borrower)
      .depositarColateralYTomarCredito(ethers.parseEther(monto), duracion, { value: ethers.parseEther(colateral) });
    return tx.wait();
  }

  // ---------------------------------------------------------------- otorgamiento
  it("1. Otorga el credito con colateral suficiente (ACTIVO, tokens al prestatario)", async function () {
    await tomarCredito("100", "1");
    assert.strictEqual(Number(await microCredito.estadoPrestamo()), 1); // ACTIVO
    assert.strictEqual(await mockToken.balanceOf(borrower.address), ethers.parseEther("100"));
    assert.strictEqual(await microCredito.borrower(), borrower.address);
    assert.strictEqual(await provider.request({ method: "eth_getBalance", params: [microAddr, "latest"] }), "0xde0b6b3a7640000"); // 1 ETH
  });

  it("2. Rechaza colateral insuficiente (1 wei no vacia el pool)", async function () {
    await assert.rejects(
      microCredito.connect(borrower).depositarColateralYTomarCredito(ethers.parseEther("100"), 3600, { value: 1n }),
      /Colateral insuficiente/
    );
  });

  it("3. Rechaza credito por sobre el 150%: 1 ETH a 2000 USD permite como maximo 1333,33 TCRED", async function () {
    const max = await microCredito.creditoMaximoPara(ethers.parseEther("1"));
    assert.strictEqual(max, (ethers.parseEther("2000") * 100n) / 150n);
    await assert.rejects(tomarCredito("1334", "1"), /Colateral insuficiente/);
    await tomarCredito("1333", "1"); // justo bajo el limite: OK
  });

  it("4. Rechaza un segundo credito mientras hay uno activo", async function () {
    await tomarCredito();
    await assert.rejects(
      microCredito.connect(otro).depositarColateralYTomarCredito(ethers.parseEther("10"), 3600, { value: ethers.parseEther("1") }),
      /ya esta activo/
    );
  });

  it("5. Rechaza colateral cero, credito cero, plazo cero y falta de liquidez", async function () {
    await assert.rejects(tomarCredito("100", "0"), /mayor a cero/);
    await assert.rejects(tomarCredito("0", "1"), /monto de credito debe ser mayor a cero/);
    await assert.rejects(tomarCredito("100", "1", 0), /duracion/);
    await assert.rejects(tomarCredito("20000", "100"), /liquidez/);
  });

  // ---------------------------------------------------------------- pago
  it("6. Pago a tiempo: devuelve tokens, recupera el ETH y registra PAGADO", async function () {
    await tomarCredito("100", "1");
    await (await mockToken.connect(borrower).approve(microAddr, ethers.parseEther("100"))).wait();
    const antes = await ethers.provider.getBalance(borrower.address);
    const rc = await (await microCredito.connect(borrower).pagarPrestamo()).wait();
    const gas = rc.gasUsed * rc.gasPrice;
    const despues = await ethers.provider.getBalance(borrower.address);

    assert.strictEqual(despues - antes + gas, ethers.parseEther("1")); // recupero exactamente 1 ETH
    assert.strictEqual(Number(await microCredito.estadoPrestamo()), 0); // INACTIVO (listo para otro ciclo)
    assert.strictEqual(Number(await microCredito.ultimoCierre()), 2); // PAGADO
    assert.strictEqual(await mockToken.balanceOf(microAddr), ethers.parseEther("10000"));
    assert.strictEqual(await ethers.provider.getBalance(microAddr), 0n);
  });

  it("7. Pago sin approve es rechazado", async function () {
    await tomarCredito();
    await assert.rejects(microCredito.connect(borrower).pagarPrestamo(), /ERC20InsufficientAllowance|reverted/);
    assert.strictEqual(Number(await microCredito.estadoPrestamo()), 1); // sigue ACTIVO
  });

  it("8. Pago fuera de plazo es rechazado", async function () {
    await tomarCredito("100", "1", 120);
    await (await mockToken.connect(borrower).approve(microAddr, ethers.parseEther("100"))).wait();
    await avanzarTiempo(121);
    await assert.rejects(microCredito.connect(borrower).pagarPrestamo(), /plazo para pagar la deuda ha expirado/);
  });

  it("9. Pago desde otra wallet es rechazado", async function () {
    await tomarCredito();
    await (await mockToken.mint(otro.address, ethers.parseEther("100"))).wait();
    await (await mockToken.connect(otro).approve(microAddr, ethers.parseEther("100"))).wait();
    await assert.rejects(microCredito.connect(otro).pagarPrestamo(), /Solo el prestatario original/);
  });

  // ---------------------------------------------------------------- liquidación
  it("10. Liquidacion antes del plazo (con precio estable) es rechazada", async function () {
    await tomarCredito("100", "1", 3600);
    await assert.rejects(microCredito.liquidarGarantia(), /aun no ha expirado/);
  });

  it("11. Liquidacion despues del plazo: el ETH pasa al owner y queda LIQUIDADO", async function () {
    await tomarCredito("100", "1", 120);
    await avanzarTiempo(121);
    const antes = await ethers.provider.getBalance(owner.address);
    const rc = await (await microCredito.liquidarGarantia()).wait();
    const despues = await ethers.provider.getBalance(owner.address);
    assert.strictEqual(despues - antes + rc.gasUsed * rc.gasPrice, ethers.parseEther("1"));
    assert.strictEqual(Number(await microCredito.ultimoCierre()), 3); // LIQUIDADO
    assert.strictEqual(Number(await microCredito.estadoPrestamo()), 0);
  });

  it("12. Un no-owner no puede liquidar", async function () {
    await tomarCredito("100", "1", 120);
    await avanzarTiempo(121);
    await assert.rejects(microCredito.connect(otro).liquidarGarantia(), /Solo el administrador/);
  });

  it("13. Liquidacion vencida funciona aunque el oraculo este desactualizado", async function () {
    await tomarCredito("100", "1", 120);
    await avanzarTiempo(4000); // el precio del mock queda con mas de 1 hora
    await microCredito.liquidarGarantia();
    assert.strictEqual(Number(await microCredito.ultimoCierre()), 3);
  });

  // ---------------------------------------------------------------- oráculo
  it("14. Oraculo con precio 0 o negativo: se rechaza el credito", async function () {
    await (await oraculo.fijarPrecio(0)).wait();
    await assert.rejects(tomarCredito(), /precio invalido/);
    await (await oraculo.fijarPrecio(-1)).wait();
    await assert.rejects(tomarCredito(), /precio invalido/);
  });

  it("15. Oraculo desactualizado (> 1 hora): se rechaza el credito", async function () {
    const bloque = await ethers.provider.getBlock("latest");
    await (await oraculo.fijarActualizadoEn(bloque.timestamp - 3700)).wait();
    await assert.rejects(tomarCredito(), /desactualizado/);
  });

  it("16. Caida de precio: ratio baja de 200% a 110% y el owner puede liquidar antes del plazo", async function () {
    await tomarCredito("1000", "1", 3600); // 2000 USD de colateral / 1000 TCRED = 200 %
    assert.strictEqual(await microCredito.ratioColateralActual(), 200n);

    await (await oraculo.fijarPrecio(1300n * 10n ** 8n)).wait(); // 130 %: aun sobre el umbral de 120 %
    assert.strictEqual(await microCredito.ratioColateralActual(), 130n);
    await assert.rejects(microCredito.liquidarGarantia(), /sigue sobre el umbral/);

    await (await oraculo.fijarPrecio(1100n * 10n ** 8n)).wait(); // 110 %: bajo el umbral
    assert.strictEqual(await microCredito.ratioColateralActual(), 110n);
    await microCredito.liquidarGarantia();
    assert.strictEqual(Number(await microCredito.ultimoCierre()), 3); // LIQUIDADO
  });

  it("17. Caida de precio: el mismo colateral ya no alcanza para el mismo credito", async function () {
    await (await oraculo.fijarPrecio(1000n * 10n ** 8n)).wait(); // 1 ETH = 1000 USD -> maximo 666,66 TCRED
    await assert.rejects(tomarCredito("1000", "1"), /Colateral insuficiente/);
    await tomarCredito("600", "1");
  });

  // ---------------------------------------------------------------- consulta
  it("18. obtenerEstado entrega participantes, montos y liquidez para la interfaz", async function () {
    await tomarCredito("100", "1", 3600);
    const e = await microCredito.obtenerEstado();
    assert.strictEqual(Number(e.estado), 1);
    assert.strictEqual(e.prestatario, borrower.address);
    assert.strictEqual(e.colateralWei, ethers.parseEther("1"));
    assert.strictEqual(e.credito, ethers.parseEther("100"));
    assert.strictEqual(e.liquidezPool, ethers.parseEther("9900"));
    assert.strictEqual(e.balanceEthContrato, ethers.parseEther("1"));
    assert.strictEqual(await microCredito.obtenerPrecioEthUsd(), ethers.parseEther("2000"));
  });

  it("19. Permite un nuevo ciclo despues de pagar", async function () {
    await tomarCredito("100", "1");
    await (await mockToken.connect(borrower).approve(microAddr, ethers.parseEther("100"))).wait();
    await (await microCredito.connect(borrower).pagarPrestamo()).wait();
    await tomarCredito("50", "1");
    assert.strictEqual(Number(await microCredito.estadoPrestamo()), 1);
  });
});
