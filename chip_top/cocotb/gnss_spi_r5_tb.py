# SPDX-FileCopyrightText: © 2026 GNSS AFE Authors
# SPDX-License-Identifier: Apache-2.0
"""SPI control register, SC BWK/BWN trim, and automatic AGC/VCO test for rev.5 chip_top (RTL or GL=1)."""
import os
import random
from pathlib import Path

import cocotb
from cocotb.triggers import Timer
from cocotb_tools.runner import get_runner

gl = os.getenv("GL", False)
PNL = Path(__file__).resolve().parent / ".." / os.getenv("FINAL", "final_r5") / "pnl/chip_top.pnl.v"
pdk_root = os.getenv("PDK_ROOT", Path(__file__).resolve().parent / "../gf180mcu")
pdk = os.getenv("PDK", "gf180mcuD")
scl = os.getenv("SCL", "gf180mcu_fd_sc_mcu7t5v0")
pad = os.getenv("PAD", "gf180mcu_fd_io")
sram = os.getenv("SRAM", "gf180mcu_fd_ip_sram")
slot = os.getenv("SLOT", "0p5x0p5")

NAMES = ["IG1A", "IG1B", "IG2A", "IG2B", "IG3A", "IG3B", "B0", "B1"] + ["AFC%d" % i for i in range(8)] + ["ICP2"]
MAN = (1 << 22) | (1 << 23)   # manual AGC + manual VCO
T = 100            # ns per SCLK half period (5 MHz)
TICK = 1000900     # ns, step of automatic adjustments


class GlMacro:
    def __init__(self, dut):
        import re
        t = open(PNL).read(); t = t[t.index(" gnss_afe_analog_r5 \\i_chip_core.i_afe "):]; t = t[:t.index(";")]
        self.dut = dut; self.net = dict(re.findall(r"\.(\w+)\(\s*(\\?[^\s)]+)\s*\)", t))

    def __getattr__(self, pin):
        name = self.net[pin]
        for n in (name + " ", name, name.lstrip("\\")):
            try:
                return self.dut._id(n, extended=False)
            except (AttributeError, KeyError):
                continue
        raise AttributeError(pin)


def macro(dut):
    if gl:
        return GlMacro(dut)
    return dut.i_chip_core.i_afe


def ctl17(dut):
    """bits 0..16 (IG, B, AFC, ICP2) at macro pins"""
    m = macro(dut)
    return sum(int(getattr(m, n).value) << i for i, n in enumerate(NAMES))


def bw_pins(dut):
    m = macro(dut)
    return (int(m.BWK.value), int(m.BWN.value))


async def frame(dut, word, bits=24, raise_cs=True):
    dut.input_PAD.value = 0b00
    await Timer(T, "ns")
    rd = 0
    for k in reversed(range(bits)):
        b = (word >> k) & 1
        dut.input_PAD.value = b
        await Timer(T, "ns")
        rd = (rd << 1) | int(dut.bidir_PAD.value[5])
        dut.clk_PAD.value = 1
        await Timer(T, "ns")
        dut.clk_PAD.value = 0
    await Timer(T, "ns")
    if raise_cs:
        dut.input_PAD.value = 0b10
        await Timer(2 * T, "ns")
    return rd


def pads(dut):
    v = dut.bidir_PAD.value
    return [int(v[i]) for i in range(5)]


async def clkout_edges(dut, ns=2000):
    n = 0; last = int(dut.bidir_PAD.value[4])
    for _ in range(ns // 5):
        await Timer(5, "ns")
        v = int(dut.bidir_PAD.value[4])
        n += v != last; last = v
    return n


async def reset(dut):
    dut.rst_n_PAD.value = 0
    await Timer(500, "ns")
    assert ctl17(dut) == 0x08003, "reset ctl17 %05x" % ctl17(dut)
    assert bw_pins(dut) == (1, 0), "reset BWK/BWN %s != (1,0)" % (bw_pins(dut),)
    dut.rst_n_PAD.value = 1
    await Timer(200, "ns")


@cocotb.test()
async def test_spi_r5(dut):
    if gl:
        for n in ("VDD", "VDDA", "VDDV", "DVDD", "VDD_BB", "VDD_555"):
            if hasattr(dut, n):
                getattr(dut, n).value = 1
        for n in ("VSS", "DVSS"):
            if hasattr(dut, n):
                getattr(dut, n).value = 0
    dut.clk_PAD.value = 0
    dut.input_PAD.value = 0b10
    # analog_PAD is left undriven: the macro model drives the five test pads (analog_PAD[7:3]) with the decoded selects
    await reset(dut)
    n = await clkout_edges(dut)
    assert 63 <= n <= 67, "CLKOUT pad: %d edges in 2 us" % n

    # Check SC BW trim encoding (00->(1,0) nom, 01->(0,0) wide, 10->(1,1) narrow, 11->(1,0) nom)
    for code, exp in [(0b00, (1, 0)), (0b01, (0, 0)), (0b10, (1, 1)), (0b11, (1, 0))]:
        await frame(dut, MAN | (code << 17))
        assert bw_pins(dut) == exp, "BW code %d -> %s, expected %s" % (code, bw_pins(dut), exp)

    # Test select ctl[21:19] (rev.5b): one-hot selects at the macro pins; in code 111 AM0=1 clamps AMUX to VCM_BG (never floats)
    m = macro(dut)
    for code, ta, am in [(0, (0, 0, 0), (1, 0, 0, 0)), (1, (1, 0, 0), (1, 0, 0, 0)), (2, (0, 0, 0), (0, 1, 0, 0)),
                         (3, (0, 0, 1), (0, 0, 1, 0)), (4, (0, 0, 0), (0, 1, 0, 0)), (5, (0, 0, 0), (0, 0, 1, 0)),
                         (6, (0, 0, 0), (0, 0, 0, 1)), (7, (0, 0, 0), (1, 0, 0, 0))]:
        await frame(dut, MAN | (code << 19))
        got_ta = tuple(int(getattr(m, n).value) for n in ("TA0", "TA1", "TA2"))
        got_am = tuple(int(getattr(m, n).value) for n in ("AM0", "AM1", "AM2", "AM3"))
        assert got_ta == ta and got_am == am, "test code %d: TA %s AM %s, expected %s %s" % (code, got_ta, got_am, ta, am)
        seen = [set(), set()]
        for _ in range(40):
            await Timer(7, "ns")
            v = dut.bidir_PAD.value
            for k in (0, 1):
                seen[k].add(str(v[6 + k]).lower())
        if code == 7:
            assert all(sv <= {"0", "z"} for sv in seen), "test clock pads not quiet in code 7: %s" % seen
        else:
            assert all({"0", "1"} <= sv for sv in seen), "test clock pads do not toggle in code %d: %s" % (code, seen)
    await frame(dut, MAN)

    # Check manual pad wiring I_SIGN..Q_MAG = AFC0..3
    for a in range(16):
        await frame(dut, MAN | (a << 8))
        assert ctl17(dut) == (a << 8), "ctl17 %05x" % ctl17(dut)
        e = [(a >> k) & 1 for k in range(4)]
        assert pads(dut)[:4] == e, "AFC %02x: pads %s, expected %s" % (a, pads(dut)[:4], e)

    # Random manual words + readback check
    rnd = random.Random(1)
    for _ in range(30):
        w = rnd.getrandbits(19)
        before = ctl17(dut)
        rd = await frame(dut, MAN | w)
        assert (rd & 0x1FFFF) == before, "readback %06x vs %05x" % (rd, before)
        assert (rd >> 21) & 1 == 1, "bit 21 (SC active) should be 1"
        assert ctl17(dut) == (w & 0x1FFFF)
    assert str(dut.bidir_PAD.value[5]).lower() not in ("1", "x"), "SDO driven while CS_N high"

    # Automatic AGC + VCO band/ICP2 after reset
    await reset(dut)
    await Timer(12 * TICK, "ns")
    rd = await frame(dut, 0x008000)
    assert (rd & 0x1FFFF) == 0x0803F and (rd >> 21) == 0b111, "auto reset readback %06x" % rd
    # MAG=1, VC_HI=1 -> gain down to 0, band up to 3, ICP2=1
    await frame(dut, 0x002A00)
    await Timer(14 * TICK, "ns")
    rd = await frame(dut, 0x002A00)
    assert (rd & 0x1FFFF) == 0x12AC0 and ((rd >> 21) & 0b111) == 0b011, "MAG hi VC_HI: %06x" % rd
    # MAG=0, VC_LO=1 -> gain up to 9, band down to 0, ICP2=0
    await frame(dut, 0x004000)
    await Timer(14 * TICK, "ns")
    rd = await frame(dut, 0x004000)
    assert (rd & 0x1FFFF) == 0x0403F and ((rd >> 21) & 0b111) == 0b011, "MAG lo VC_LO: %06x" % rd

    await reset(dut)
    dut._log.info("rev.5 SPI + BWK/BWN + AGC + VCO test PASSED (%s)" % ("gate level" if gl else "RTL"))


def runner():
    proj = Path(__file__).resolve().parent
    defines = {f"SLOT_{slot.upper()}": True, f"PDK_{pdk.replace('-', '_')}": True, f"SCL_{scl}": True,
               f"PAD_{pad}": True, f"SRAM_{sram}": True}
    sources = []
    if gl:
        sources.append(Path(pdk_root) / pdk / "libs.ref" / scl / "verilog" / f"{scl}.v")
        sources.append(Path(pdk_root) / pdk / "libs.ref" / scl / "verilog" / "primitives.v")
        sources.append(PNL)
        defines.update({"FUNCTIONAL": True, "USE_POWER_PINS": True})
    else:
        sources += [proj / "../src/chip_top.sv", proj / "../src/chip_core.sv"]
    sources += [proj / "gnss_afe_analog_r5_model.v",
                Path(pdk_root) / pdk / f"libs.ref/{pad}/verilog/{pad}.v",
                Path(pdk_root) / pdk / f"libs.ref/{sram}/verilog/{sram}__sram512x8m8wm1.v"]
    sources += [proj / f"../ip/{ip}/vh/{ip}.v" for ip in ("gf180mcu_gnss_io", "gf180mcu_ws_ip__logo", "gf180mcu_ws_ip__marker",
                "gf180mcu_ws_ip__qrcode_id", "gf180mcu_ws_ip__shuttle_id", "gf180mcu_ws_ip__project_id",
                "ne555_core", "teg7p_L9_open_short_gr_open")
                if (proj / f"../ip/{ip}/vh/{ip}.v").exists()]
    for mvh in (
        proj / "../ip/megabytebeat_macro/vh/megabytebeat_macro.vh",
        proj / "../ip/art_MA_KYUNGTAE/vh/MA_KYUNGTAE.v",
        proj / "../ip/art_PROPPY/vh/PROPPY.v",
        proj / "../ip/art_NORITSUNA/vh/NORITSUNA.v",
        proj / "../ip/art_ISHI/vh/ISHI.v",
    ):
        if mvh.exists():
            sources.append(mvh)
    r = get_runner(os.getenv("SIM", "icarus"))
    r.build(sources=sources, hdl_toplevel="chip_top", defines=defines, always=True,
            includes=[proj / "../src/"], build_dir="sim_build_spi_r5" + ("_gl" if gl else ""), waves=False)
    r.test(hdl_toplevel="chip_top", test_module="gnss_spi_r5_tb", build_dir="sim_build_spi_r5" + ("_gl" if gl else ""))


if __name__ == "__main__":
    runner()
