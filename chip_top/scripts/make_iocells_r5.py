"""Custom padring cells for GNSS AFE rev.5 hybrid (P1-3: full ESD isolation of REFIN, AFCOUT, VCTRL).

Generates inside rev5_hybrid/chip/ip/gf180mcu_gnss_io/:
  - fill10_noVDD                 : 10 um DVDD/VDD ring break (DVSS/VSS continuous)
  - gf180mcu_gnss_io__afe_rf     : 7-pad north-east block (699.0 um, x=826.5..1525.5):
                                   VCTRL(asig, VDDV) | VDDV(dvdd) [break] VSS | VDDA(dvdd) | VSS | RF(asig, VDDA) | VSS
  - gf180mcu_gnss_io__afe_aux    : 2-pad north-west block (179.0 um, x=410.5..589.5):
                                   REFIN(asig, VDDV) [break] AFCOUT(asig, VDDA)
                                   with core-facing Metal2 VDDV / VDDA tabs extending the foundry DVDD M2 bars
                                   by 1.61 um to y=350.0 so Odb.GnssAnalogStraps connects them cleanly on Metal2.

All 56 Wafer.Space COB bondpad opening centers remain identical to 0.000 um.
"""
import klayout.db as db
import os
import re

FD = os.path.expanduser("~/pdk/gf180mcuD/libs.ref/gf180mcu_fd_io")
CHIP_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(CHIP_DIR, "ip", "gf180mcu_gnss_io")
UM = 1000
M2, M5_TXT = (36, 0), (81, 10)
M2_TXT = (36, 10)

_A = {"DVDD": "VDDA", "DVSS": "VSS", "VDD": "VDDA", "VSS": "VSS"}
_V = {"DVDD": "VDDV", "DVSS": "VSS", "VDD": "VDDV", "VSS": "VSS"}
_BRK = {"DVSS": "VSS", "VSS": "VSS"}


def _fill(mp, n10, n5, n1):
    return ([("gf180mcu_fd_io__fill10", 10.0, mp)] * n10 +
            [("gf180mcu_fd_io__fill5", 5.0, mp)] * n5 +
            [("gf180mcu_fd_io__fill1", 1.0, mp)] * n1)


_GAP_A = _fill(_A, 2, 1, 4)   # 29 um gap on VDDA
_GAP_V = _fill(_V, 2, 1, 4)   # 29 um gap on VDDV
_GAP_VA = _fill(_V, 0, 1, 4) + [("fill10_noVDD", 10.0, _BRK)] + _fill(_A, 1, 0, 0)  # 29 um VDDV|VDDA break


def lef_pins(path):
    t = open(path).read()
    pins = {}
    for m in re.finditer(r"  PIN (\S+)\n(.*?)  END \1\n", t, re.S):
        pins[m.group(1)] = re.findall(r"    PORT\n(.*?)    END\n", m.group(2), re.S)
    obs = re.search(r"  OBS\n(.*?)  END\n", t, re.S)
    return pins, obs.group(1) if obs else ""


def shift(body, dx):
    return re.sub(
        r"RECT\s+(\S+)\s+(\S+)\s+(\S+)\s+(\S+)",
        lambda m: "RECT %.3f %s %.3f %s" % (float(m.group(1)) + dx, m.group(2), float(m.group(3)) + dx, m.group(4)),
        body,
    )


def ensure_fill10_novdd_lef():
    t10 = open(os.path.join(FD, "lef/gf180mcu_fd_io__fill10.lef")).read().replace("gf180mcu_fd_io__fill10", "fill10_noVDD")
    for pn in ("DVDD", "VDD"):
        m = re.search(r"  PIN %s\n.*?  END %s\n" % (pn, pn), t10, re.S)
        if m:
            t10 = t10[:m.start()] + t10[m.end():]
    open(os.path.join(OUT, "lef/fill10_noVDD.lef"), "w").write(t10)


def build_block(bname, block, port_use, m5_labels, m2_tabs=()):
    """Build GDS, LEF, SPICE snippet, and Verilog blackbox snippet for a composite pad block."""
    wb = sum(w for _, w, _ in block)
    ly = db.Layout()
    ly.dbu = 0.001
    ly.read(os.path.join(FD, "gds/gf180mcu_fd_io.gds"))
    ly.read(os.path.join(OUT, "gds/fill10_noVDD.gds"))
    top = ly.create_cell(bname)
    x = 0.0
    for cn, w, _ in block:
        top.insert(db.CellInstArray(ly.cell(cn).cell_index(), db.Trans(int(round(x * UM)), 0)))
        x += w
    for net, (lx, ly_) in m5_labels:
        top.shapes(ly.layer(*M5_TXT)).insert(db.Text(net, db.Trans(int(round(lx * UM)), int(round(ly_ * UM)))))
    # Optional core-facing Metal2 tabs extending existing asig_5p0 DVDD M2 bars (y=348.39 -> 350.00)
    l_m2 = ly.layer(*M2)
    l_m2t = ly.layer(*M2_TXT)
    for net, x1, y1, x2, y2 in m2_tabs:
        top.shapes(l_m2).insert(db.Box(int(round(x1 * UM)), int(round(y1 * UM)), int(round(x2 * UM)), int(round(y2 * UM))))
        top.shapes(l_m2t).insert(db.Text(net, db.Trans(int(round(((x1 + x2) / 2.0) * UM)), int(round(((y1 + y2) / 2.0) * UM)))))
    opt = db.SaveLayoutOptions()
    opt.add_cell(top.cell_index())
    ly.write(os.path.join(OUT, "gds/%s.gds" % bname), opt)

    lefsrc = {"fill10_noVDD": os.path.join(OUT, "lef/fill10_noVDD.lef")}
    for cn in ("dvdd", "dvss", "asig_5p0", "fill10", "fill5", "fill1"):
        lefsrc["gf180mcu_fd_io__" + cn] = os.path.join(FD, "lef/gf180mcu_fd_io__%s.lef" % cn)
    ports = {pn: [] for pn in port_use}
    obs = []
    x = 0.0
    for cn, w, mp in block:
        pins, ob = lef_pins(lefsrc[cn])
        for pn, plist in pins.items():
            ports[mp[pn]] += [shift(p, x) for p in plist]
        obs.append(shift(ob, x))
        x += w
    for net, x1, y1, x2, y2 in m2_tabs:
        ports[net].append("      LAYER Metal2 ;\n        RECT %.3f %.3f %.3f %.3f ;\n" % (x1, y1, x2, y2))

    o = [
        "VERSION 5.7 ;",
        'BUSBITCHARS "[]" ;',
        'DIVIDERCHAR "/" ;',
        "MACRO %s" % bname,
        "  CLASS PAD INOUT ;",
        "  ORIGIN 0 0 ;",
        "  FOREIGN %s 0 0 ;" % bname,
        "  SIZE %.3f BY 350.000 ;" % wb,
        "  SYMMETRY X Y R90 ;",
        "  SITE GF_IO_Site ;",
    ]
    for pn, plist in ports.items():
        o += ["  PIN %s" % pn, "    DIRECTION INOUT ;", "    USE %s ;" % port_use[pn]]
        for p in plist:
            o += ["    PORT", p.rstrip("\n"), "    END"]
        o += ["  END %s" % pn]
    o += ["  OBS"] + [b.rstrip("\n") for b in obs if b.strip()] + ["  END", "END %s" % bname, "END LIBRARY"]
    open(os.path.join(OUT, "lef/%s.lef" % bname), "w").write("\n".join(o) + "\n")

    fdsp = open(os.path.join(FD, "spice/gf180mcu_fd_io.spice")).read()
    order = {"fill10_noVDD": ["DVSS", "VSS"]}
    pnames = list(port_use.keys())
    sp = ".SUBCKT %s %s\n" % (bname, " ".join(pnames))
    for i, (cn, w, mp) in enumerate(block):
        if cn not in order:
            order[cn] = re.search(r"\.SUBCKT %s (.*)\n" % cn, fdsp).group(1).split()
        sp += "X%d %s %s\n" % (i, " ".join(mp[pn] for pn in order[cn]), cn)
    sp += ".ENDS\n"
    vh = "(* blackbox *)\nmodule %s (%s);\nendmodule\n" % (bname, ", ".join("inout %s" % p for p in pnames))
    print("Built %s: width=%.1f um, ports=%s" % (bname, wb, pnames))
    return sp, vh


def main():
    ensure_fill10_novdd_lef()

    # 1. gf180mcu_gnss_io__afe_rf (7 pads, 699.0 um, chip x = 826.5..1525.5):
    #    VCTRL(VDDV) + VDDV | break | VSS + VDDA + VSS + RF(VDDA) + VSS
    block_rf = (
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_V, ASIG5V="VCTRL"))] + _GAP_V +
        [("gf180mcu_fd_io__dvdd", 75.0, _V)] + _GAP_VA +
        [("gf180mcu_fd_io__dvss", 75.0, _A)] + _GAP_A +
        [("gf180mcu_fd_io__dvdd", 75.0, _A)] + _GAP_A +
        [("gf180mcu_fd_io__dvss", 75.0, _A)] + _GAP_A +
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_A, ASIG5V="RF"))] + _GAP_A +
        [("gf180mcu_fd_io__dvss", 75.0, _A)]
    )
    sp_rf, vh_rf = build_block(
        "gf180mcu_gnss_io__afe_rf",
        block_rf,
        {"RF": "SIGNAL", "VCTRL": "SIGNAL", "VDDA": "POWER", "VDDV": "POWER", "VSS": "GROUND"},
        [("VCTRL", (37.5, 32.0)), ("VDDV", (104.0 + 37.5, 32.0)), ("VDDA", (312.0 + 37.5, 32.0)), ("RF", (520.0 + 37.5, 32.0))],
    )

    # 2. gf180mcu_gnss_io__afe_aux (2 pads, 179.0 um, chip x = 410.5..589.5):
    #    REFIN(VDDV) | break | AFCOUT(VDDA)
    #    Extend foundry DVDD M2 bars (62.80..65.34 & 68.48..71.02) from y=348.39 -> 350.00 for clean M2 straps
    block_aux = (
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_V, ASIG5V="REFIN"))] + _GAP_VA +
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_A, ASIG5V="AFCOUT"))]
    )
    tabs_aux = [
        ("VDDV", 62.80, 348.39, 65.34, 350.00),
        ("VDDV", 68.48, 348.39, 71.02, 350.00),
        ("VDDA", 104.0 + 62.80, 348.39, 104.0 + 65.34, 350.00),
        ("VDDA", 104.0 + 68.48, 348.39, 104.0 + 71.02, 350.00),
    ]
    sp_aux, vh_aux = build_block(
        "gf180mcu_gnss_io__afe_aux",
        block_aux,
        {"REFIN": "SIGNAL", "AFCOUT": "SIGNAL", "VDDA": "POWER", "VDDV": "POWER", "VSS": "GROUND"},
        [("REFIN", (37.5, 32.0)), ("AFCOUT", (104.0 + 37.5, 32.0))],
        m2_tabs=tabs_aux,
    )

    # 3. gf180mcu_gnss_io__afe_n (slot 0p5x1: all 8 north pads on the 138 um pitch, 1041.0 um, chip x = 447.5..1488.5):
    #    REFIN(VDDV) | AFCOUT(VDDV) | VDDV | VSS | break | [COB VDD pad, cut off] | break | VDDA | RF(VDDA) | VSS
    #    COB mezzanine run-2 0p5x1: the pad at chip x = 899 um is GND, the one at 1037 um is the VDD_IO_1 rail.
    #    The COB supply rails are not used (2026-11-29): the pad at 1037 um keeps the foundry dvdd cell, with a ring
    #    break (fill10_noVDD) on each side; its DVDD / VDD ring piece is the block pin VDDC (no connection on the chip).
    _X = {"DVDD": "VDDC", "DVSS": "VSS", "VDD": "VDDC", "VSS": "VSS"}
    gap_a = _fill(_A, 6, 0, 3)                                                               # 63 um on VDDA
    gap_v = _fill(_V, 6, 0, 3)                                                               # 63 um on VDDV
    gap_vx = _fill(_V, 2, 1, 1) + [("fill10_noVDD", 10.0, _BRK)] + _fill(_X, 2, 1, 2)        # 63 um VDDV | break | VDDC
    gap_xa = _fill(_X, 2, 1, 1) + [("fill10_noVDD", 10.0, _BRK)] + _fill(_A, 2, 1, 2)        # 63 um VDDC | break | VDDA
    block_n = (
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_V, ASIG5V="REFIN"))] + gap_v +
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_V, ASIG5V="AFCOUT"))] + gap_v +
        [("gf180mcu_fd_io__dvdd", 75.0, _V)] + gap_v +
        [("gf180mcu_fd_io__dvss", 75.0, _V)] + gap_vx +
        [("gf180mcu_fd_io__dvdd", 75.0, _X)] + gap_xa +
        [("gf180mcu_fd_io__dvdd", 75.0, _A)] + gap_a +
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_A, ASIG5V="RF"))] + gap_a +
        [("gf180mcu_fd_io__dvss", 75.0, _A)]
    )
    sp_n, vh_n = build_block(
        "gf180mcu_gnss_io__afe_n",
        block_n,
        {"RF": "SIGNAL", "REFIN": "SIGNAL", "AFCOUT": "SIGNAL", "VDDC": "SIGNAL", "VDDA": "POWER", "VDDV": "POWER", "VSS": "GROUND"},
        [("REFIN", (37.5, 32.0)), ("AFCOUT", (138.0 + 37.5, 32.0)), ("VDDV", (276.0 + 37.5, 32.0)), ("VDDC", (552.0 + 37.5, 32.0)),
         ("VDDA", (690.0 + 37.5, 32.0)), ("RF", (828.0 + 37.5, 32.0))],
    )

    # 4. gf180mcu_gnss_io__vddx: the foundry dvdd pad with its DVDD / VDD ring pins renamed to VDDX (a signal pin, so that
    #    neither the global connections nor the PDN tie it to the chip supply).  For the COB supply pads on the west /
    #    east / south sides, each between two fill10_noVDD ring breaks.
    sp_x, vh_x = build_block(
        "gf180mcu_gnss_io__vddx",
        [("gf180mcu_fd_io__dvdd", 75.0, {"DVDD": "VDDX", "DVSS": "VSS", "VDD": "VDDX", "VSS": "VSS"})],
        {"VDDX": "SIGNAL", "VSS": "GROUND"},
        [("VDDX", (37.5, 32.0))],
    )

    # Write combined SPICE & Verilog blackbox files (preserving vdda / fill1_novdd / fill10_noVDD definitions)
    fdsp = open(os.path.join(FD, "spice/gf180mcu_fd_io.spice")).read()
    m_dvdd = re.search(r"\.SUBCKT gf180mcu_fd_io__dvdd DVDD DVSS VSS\n(.*?)\.ENDS", fdsp, re.S)
    vdda_body = re.sub(r"\bDVDD\b", "VDD", m_dvdd.group(1))
    sp_all = (
        "* custom gnss AFE rev.5 padring cells (P1-3: REFIN/AFCOUT/VCTRL isolated from digital DVDD)\n"
        ".SUBCKT gf180mcu_gnss_io__vdda DVDD DVSS VDD VSS\n" + vdda_body + ".ENDS\n\n"
        ".SUBCKT gf180mcu_gnss_io__fill1_novdd DVDD DVSS VSS\n.ENDS\n\n"
        ".SUBCKT fill10_noVDD DVSS VSS\n.ENDS\n\n"
        ".SUBCKT fill10_supplyVDD DVDD DVSS VDD VSS\n.ENDS\n\n"
        ".SUBCKT fill10_supplyDVDD DVDD DVSS VDD VSS\n.ENDS\n\n"
        + sp_rf + "\n" + sp_aux + "\n" + sp_n + "\n" + sp_x
    )
    open(os.path.join(OUT, "spice/gf180mcu_gnss_io.spice"), "w").write(sp_all)

    vh_all = (
        "(* blackbox *)\nmodule gf180mcu_gnss_io__vdda (inout DVDD, inout DVSS, inout VDD, inout VSS);\nendmodule\n"
        "(* blackbox *)\nmodule gf180mcu_gnss_io__fill1_novdd (inout DVDD, inout DVSS, inout VSS);\nendmodule\n"
        "(* blackbox *)\nmodule fill10_noVDD (inout DVSS, inout VSS);\nendmodule\n"
        "(* blackbox *)\nmodule fill10_supplyVDD (inout DVDD, inout DVSS, inout VDD, inout VSS);\nendmodule\n"
        "(* blackbox *)\nmodule fill10_supplyDVDD (inout DVDD, inout DVSS, inout VDD, inout VSS);\nendmodule\n"
        + vh_rf + vh_aux + vh_n + vh_x
    )
    open(os.path.join(OUT, "vh/gf180mcu_gnss_io.v"), "w").write(vh_all)
    print("Updated", OUT)


if __name__ == "__main__":
    main()
