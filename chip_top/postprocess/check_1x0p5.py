"""Connectivity check of the 1x0p5 die from the real layout shapes (independent of LVS, which treats the macros as
black boxes).

  * Nets are extracted from Metal1..Metal5 + Via1..Via4 of the GDS with KLayout (labels: datatype 10).
  * Instance names, positions and orientations come from the LibreLane DEF; pin rectangles from the LEF views.
  * Every listed pin is probed (5 points per rectangle) in the extracted layout.

Checks:
  1. each supply domain (VDD, VDDA, VDDV, VDD_BB, VDD_555, VSS, TEG ground) is one extracted net;
  2. no two domains share an extracted net (no supply shorts);
  3. every pad <-> block signal pair is on one net and on no other pair's net.

usage: python3 check_1x0p5.py chip_top.gds chip_top.def [report.json]
"""
import collections
import glob
import json
import os
import re
import sys

import klayout.db as db

GDS, DEF = sys.argv[1], sys.argv[2]
OUT = sys.argv[3] if len(sys.argv) > 3 else None
CHIP = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MACRO = "i_chip_core.i_afe"

# ------------------------------------------------------------------ LEF pins
ML = [("Metal1", 34), ("Metal2", 36), ("Metal3", 42), ("Metal4", 46), ("Metal5", 81)]
LI = {n: i for i, (n, _) in enumerate(ML)}
lefs = glob.glob(os.path.join(CHIP, "ip", "*", "lef", "*.lef")) + \
    glob.glob(os.path.join(os.environ.get("PDK_ROOT", os.path.expanduser("~/pdk")), os.environ.get("PDK", "gf180mcuD"),
                        "libs.ref/gf180mcu_fd_io/lef/gf180mcu_fd_io__*.lef"))
# the rotated GNSS macro view wins over the 0p5x1 / 0p5x0p5 ones
lefs = [f for f in lefs if "gnss_afe_analog_r5_0p5x1" not in f and "/gnss_afe_analog_r5/" not in f]
PINS, SIZE = {}, {}
for f in lefs:
    t = open(f).read()
    for mm in re.finditer(r"MACRO (\S+)\n(.*?)\nEND \1", t, re.S):
        cell, body = mm.group(1), mm.group(2)
        sz = re.search(r"SIZE (\S+) BY (\S+)", body)
        SIZE[cell] = (float(sz.group(1)), float(sz.group(2)))
        d = {}
        for m in re.finditer(r"  PIN (\S+)\n(.*?)  END \1", body, re.S):
            rects = []
            for port in re.findall(r"PORT\n(.*?)END", m.group(2), re.S):
                cur = None
                for tok in re.finditer(r"LAYER (\w+)|RECT\s+([-\d.]+)\s+([-\d.]+)\s+([-\d.]+)\s+([-\d.]+)", port):
                    if tok.group(1):
                        cur = tok.group(1)
                    elif cur in LI:
                        rects.append((cur,) + tuple(map(float, tok.groups()[1:])))
            d[m.group(1)] = rects
        PINS[cell] = d

# ------------------------------------------------------------------ DEF components
t = open(DEF).read()
units = int(re.search(r"UNITS DISTANCE MICRONS (\d+)", t).group(1))
COMP = {}
for name, master, x, y, o in re.findall(r"- (\S+) (\S+) \+ (?:FIXED|PLACED) \( (-?\d+) (-?\d+) \) (\S+)", t):
    COMP[name.replace("\\", "")] = (master, int(x) / units, int(y) / units, o)


def xform(name):
    master, x, y, o = COMP[name]
    w, h = SIZE[master]
    # DEF orientation -> (x, y) map on the cell, then shift so the placed bbox starts at (x, y)
    f = {"N": lambda a, b: (a, b), "S": lambda a, b: (-a, -b), "W": lambda a, b: (-b, a), "E": lambda a, b: (b, -a),
         "FN": lambda a, b: (-a, b), "FS": lambda a, b: (a, -b), "FW": lambda a, b: (b, a), "FE": lambda a, b: (-b, -a)}[o]
    cs = [f(a, b) for a, b in ((0, 0), (w, 0), (0, h), (w, h))]
    ox, oy = x - min(c[0] for c in cs), y - min(c[1] for c in cs)
    return lambda a, b: (f(a, b)[0] + ox, f(a, b)[1] + oy)


# ------------------------------------------------------------------ extraction
L = db.Layout()
L.read(GDS)
top = L.top_cell()
l2n = db.LayoutToNetlist(db.RecursiveShapeIterator(L, top, []))
l2n.threads = 16
M = [l2n.make_layer(L.layer(l, 0), n) for n, l in ML]
V = [l2n.make_layer(L.layer(l, 0), n) for n, l in [("v1", 35), ("v2", 38), ("v3", 40), ("v4", 41)]]
for i, (n, l) in enumerate(ML):
    tl = l2n.make_text_layer(L.layer(l, 10), "t" + n)
    l2n.connect(M[i], tl)
for m in M:
    l2n.connect(m)
for i, v in enumerate(V):
    l2n.connect(M[i], v)
    l2n.connect(v, M[i + 1])
l2n.extract_netlist()
print("extracted", file=sys.stderr)


def probe(inst, pin, layers=None):
    master = COMP[inst][0]
    tr = xform(inst)
    nets = collections.Counter()
    for lay, x1, y1, x2, y2 in PINS[master][pin]:
        if layers and lay not in layers:
            continue
        for fx, fy in ((.5, .5), (.1, .1), (.9, .9), (.1, .9), (.9, .1)):
            px, py = tr(x1 + (x2 - x1) * fx, y1 + (y2 - y1) * fy)
            n = l2n.probe_net(M[LI[lay]], db.DPoint(px, py))
            nets[n.cluster_id if n else None] += 1
    return nets


def nid(inst, pin, layers=None):
    c = probe(inst, pin, layers)
    ids = [k for k in c if k is not None]
    return ids


# ------------------------------------------------------------------ expectations
sup = lambda pfx, ks: [(pfx % k, p) for k in ks for p in ("VDD", "DVDD")]
DOMAINS = {
    "VDD": [("dvdd_pads[0].pad", "DVDD"), ("dvdd_pads[1].pad", "DVDD")] + sup("sup_vdd_g%d", range(1, 6)) +
           sup("sup_dvdd_g%d", range(1, 6)) + [(n, "DVDD") for n in ("gnss_dvss_w1", "gnss_dvss_w11", "gnss_dvss_s5",
                                                                     "gnss_dvss_n5")],
    "VDDA": [("afe_w_pad", "VDDA"), (MACRO, "VDDA")],
    "VDDV": [("afe_w_pad", "VDDV"), (MACRO, "VDDV")],
    "VDD_BB": [("bb_dvdd_pad", "DVDD"), ("i_megabytebeat", "VDD_BB")] + sup("sup_bb_vdd_b%d", range(1, 6)) +
              sup("sup_bb_dvdd_b%d", range(1, 6)) + [(n, "DVDD") for n in ("bb_dvss_s", "bb_dvss_e1", "bb_dvss_e11",
                                                                            "bb_dvss_n23")],
    "VDD_555": [("n555_dvdd_pad", "DVDD"), ("i_ne555", "vdd"), ("sup_555_vdd_c1", "VDD"), ("sup_555_vdd_c1", "DVDD"),
                ("sup_555_dvdd_c1", "VDD"), ("sup_555_dvdd_c1", "DVDD")],
    "VSS": [("afe_w_pad", "VSS"), (MACRO, "VSS"), ("i_megabytebeat", "VSS"), ("i_ne555", "vss")] +
           [(n, "DVSS") for n in ("gnss_dvss_w1", "gnss_dvss_w11", "gnss_dvss_s5", "gnss_dvss_n5", "bb_dvss_s",
                                  "bb_dvss_e1", "bb_dvss_e11", "bb_dvss_n23")],
    "TEG_VSS": [("ind_vss_pad", "ASIG5V"), ("i_ind_teg", "VSS")],
}
SIG = {
    "RF": [("afe_w_pad", "RF"), (MACRO, "RFIN")],
    "REFIN": [("afe_w_pad", "REFIN"), (MACRO, "REFIN")],
    "AFCOUT": [("afe_w_pad", "AFCOUT"), (MACRO, "AFCOUT")],
    "VCTRL": [("afe_w_pad", "VCTRL"), (MACRO, "VCTRL")],
    "ATI": [("tpad[0].pad", "ASIG5V"), (MACRO, "ATI")],
    "ATQ": [("tpad[1].pad", "ASIG5V"), (MACRO, "ATQ")],
    "AMUX": [("tpad[2].pad", "ASIG5V"), (MACRO, "AMUX")],
    "VBGT": [("tpad[3].pad", "ASIG5V"), (MACRO, "VBGT")],
    "IBIAS": [("tpad[4].pad", "ASIG5V"), (MACRO, "IBIAS")],
    "L9_P1": [("ind_p1_pad", "ASIG5V"), ("i_ind_teg", "L9_P1")],
    "L9_P2": [("ind_p2_pad", "ASIG5V"), ("i_ind_teg", "L9_P2")],
}
for k in range(6):
    SIG["ua[%d]" % k] = [("bb_ua[%d].pad" % k, "ASIG5V"), ("i_megabytebeat", "ua[%d]" % k)]
for k, p in enumerate(("reset", "out", "trig", "disch", "thresh", "ctrl")):
    SIG["n555_" + p] = [("n555_sig[%d].pad" % k, "ASIG5V"), ("i_ne555", p)]
for pad, pin in (("bb_clk_pad", "clk"), ("bb_rst_n_pad", "rst_n"), ("bb_ena_pad", "ena"), ("bb_step_in_pad", "step_in"),
                 ("bb_step_mode_pad", "step_mode"), ("bb_t_reset_pad", "t_reset"), ("bb_grain_up_pad", "grain_up"),
                 ("bb_grain_down_pad", "grain_down"), ("bb_adc_en_pad", "adc_en"), ("bb_needle_en_pad", "needle_en"),
                 ("bb_track_up_pad", "track_up"), ("bb_track_down_pad", "track_down")):
    SIG["bb_" + pin] = [(pad, "Y"), ("i_megabytebeat", pin)]
PULL = {"bb_vdd_hi_s": [("i_megabytebeat", "vdd_bb_hi_s")] + [(p, "PD") for p in (
            "bb_clk_pad", "bb_rst_n_pad", "bb_ena_pad", "bb_step_in_pad", "bb_step_mode_pad", "bb_t_reset_pad",
            "bb_grain_up_pad", "bb_grain_down_pad", "bb_adc_en_pad", "bb_needle_en_pad", "bb_track_up_pad",
            "bb_track_down_pad")],
        "bb_vss_lo_s": [("i_megabytebeat", "vss_lo_s")] + [(p, "PU") for p in (
            "bb_clk_pad", "bb_rst_n_pad", "bb_ena_pad", "bb_step_in_pad", "bb_step_mode_pad", "bb_t_reset_pad",
            "bb_grain_up_pad", "bb_grain_down_pad", "bb_adc_en_pad", "bb_needle_en_pad", "bb_track_up_pad",
            "bb_track_down_pad")]}

report = {"groups": {}, "errors": []}
owner = {}


def check(group, items):
    ids = set()
    detail = []
    for inst, pin in items:
        got = nid(inst, pin)
        detail.append((inst, pin, got))
        if not got:
            report["errors"].append("%s: %s/%s touches no metal" % (group, inst, pin))
        ids.update(got)
    if len(ids) != 1:
        report["errors"].append("%s: %d extracted nets %s" % (group, len(ids), sorted(ids)))
    for i in ids:
        if i in owner and owner[i] != group:
            if {owner[i], group} == {"L9_P1", "L9_P2"}:
                # the two TEG ports are joined by the inductor coil (DC path); Metal4_Res only splits them for LVS
                report.setdefault("notes", []).append("L9_P1 and L9_P2 are one DC net through the inductor coil")
                continue
            report["errors"].append("SHORT: %s and %s share extracted net %d" % (owner[i], group, i))
        owner[i] = group
    report["groups"][group] = {"nets": sorted(ids), "pins": len(items)}


for g, items in list(DOMAINS.items()) + list(SIG.items()) + list(PULL.items()):
    check(g, items)

print("checked %d groups (%d supply domains, %d signals, %d pull nets)" % (
    len(report["groups"]), len(DOMAINS), len(SIG), len(PULL)))
for g, v in report["groups"].items():
    print("  %-12s %3d pins -> extracted net %s" % (g, v["pins"], v["nets"]))
for n in report.get("notes", []):
    print("note: " + n)
print("errors: %d" % len(report["errors"]))
for e in report["errors"]:
    print("  " + e)
if OUT:
    json.dump(report, open(OUT, "w"), indent=1)
