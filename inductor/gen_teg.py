#!/usr/bin/env python3
"""LC-VCO Symmetric Differential Inductor TEG Generator for GF180MCU (5LM 11K & 30K).

Generates a complete on-wafer RF characterization TEG (Test Element Group) targeting
next-generation GNSS 3.14 GHz (2x GPS L1 LO) / 1.57 GHz LC-VCO symmetric differential
inductors:
  - 7 Symmetric Differential LC-VCO Inductor DUTs (orthogonal N, W, Din, oct/sq sweeps)
  - 3 De-embedding / Calibration Standards (CAL_OPEN, CAL_SHORT, CAL_THRU)
  - Uniform 100 um-pitch West/East GSG RF microprobe padframes (420 um W-E probe pitch)
  - Open-top (U-shaped) low-inductance ground frame (zero closed eddy-current loop)
  - Grounded slotted Metal1 shield under Signal pads (lossless ~28 fF Cpad, high isolation)
  - Microscope-readable DRC-clean Metal5 cell ID markings (OP, SH, TH, D1..D7)
  - Top-level 2-column x 5-row TEG array (1016 x 2250 um, fits inside slot 0p5x1 south core)
  - Full Metal1_BLK .. Metal5_BLK dummy-metal keepout + IND_MK markers
  - Official GF180MCU KLayout DRC (5LM/30K & 5LM/11K) + MSLOT.1 clean
"""
import argparse
import json
import math
import os
import sys

import klayout.db as db

# Import verified coil primitives from gen_inductor.py
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
if SCRIPT_DIR not in sys.path:
    sys.path.insert(0, SCRIPT_DIR)

from gen_inductor import (
    GRID,
    VIA_SZ,
    VIA_PITCH,
    VIA_ENC,
    CO_SZ,
    CO_PITCH,
    CO_COMP_ENC,
    PP_COMP_ENC,
    snap,
    snap_up,
    via_array,
    mohan_inductance_nh,
    build_symmetric,
    build_guard_ring,
)

# Full 5LM GF180MCU GDS Layer/Datatype map (verified from gf180mcu.lyp)
LAYERS = {
    "COMP":         (22, 0),
    "Pplus":        (31, 0),
    "Contact":      (33, 0),
    "Metal1":       (34, 0),
    "Metal1_Label": (34, 10),
    "Via1":         (35, 0),
    "Metal2":       (36, 0),
    "Pad":          (37, 0),
    "Via2":         (38, 0),
    "Metal3":       (42, 0),
    "Via3":         (40, 0),
    "Metal4":       (46, 0),
    "Metal4_Label": (46, 10),
    "Via4":         (41, 0),
    "Metal5":       (81, 0),
    "Metal5_Label": (81, 10),
    "Metal1_BLK":   (34, 5),
    "Metal2_BLK":   (36, 5),
    "Metal3_BLK":   (42, 5),
    "Metal4_BLK":   (46, 5),
    "Metal5_BLK":   (81, 5),
    "IND_MK":       (151, 5),
}

# TEG Padframe & Array Constants (in nm, dbu = 1 nm)
GSG_PITCH_Y   = 100_000   # 100 um standard RF GSG probe pitch
PROBE_PITCH_X = 420_000   # 420 um fixed West-East probe-to-probe spacing (center-to-center)
PAD_M5_SIZE   = 56_000    # 56 x 56 um Metal5 pad (exempt from MSLOT5.1 via 50x50 Pad + 5um halo)
PAD_OPEN_SIZE = 50_000    # 50 x 50 um Pad (37/0) passivation opening (3.0 um M5 enclosure all around)
FEED_W        = 10_000    # 10 um Metal5 horizontal feedline width along y = 0
PORT_GAP      = 6_000     # 6 um gap between P1 and P2 at reference plane x = 0
Y_COIL_BOT    = 24_000    # Bottom outer edge of EVERY inductor coil sits at y = +24 um
GUARD_GAP     = 15_000    # 15 um coil-to-guard-ring clearance
GUARD_W       = 4_000     # 4 um guard ring width
BLK_MARGIN    = 8_000     # 8 um dummy-metal keepout halo around each cell

# 2-column x 5-row array stepping (fits inside 1052 x 2333 um slot 0p5x1 south core)
COL_PITCH_X   = 520_000   # 520 um column step (44 um metal gap between Col 0 and Col 1 pads)
ROW_PITCH_Y   = 450_000   # 450 um uniform vertical step for probe station automation

# Default 10-cell LC-VCO Symmetric Inductor TEG Matrix:
# Placed as (col, row) where row 0 is South (bottom) and row 4 is North (top).
# Every DUT is symmetric differential with center tap (CT) and open P-sub guard ring.
TEG_MATRIX = [
    # Row 0: Primary Open & Short De-embedding Standards
    {
        "id": "OP", "name": "teg_cal_open", "kind": "open", "col": 0, "row": 0,
        "desc": "Open de-embedding standard (GSG pads + feedlines open at ref plane)",
    },
    {
        "id": "SH", "name": "teg_cal_short", "kind": "short", "col": 1, "row": 0,
        "desc": "Short de-embedding standard (GSG pads + feedlines shorted to GND bus at ref plane)",
    },
    # Row 1: Thru Calibration + Baseline LC-VCO Reference
    {
        "id": "TH", "name": "teg_cal_thru", "kind": "thru", "col": 0, "row": 1,
        "desc": "Thru verification standard (direct M5 S1-S2 line for VNA/Rsh check)",
    },
    {
        "id": "L1", "name": "teg_dut1_oct_3t_w10_d120", "kind": "dut", "col": 1, "row": 1,
        "shape": "oct", "turns": 3, "width": 10.0, "space": 3.0, "inner_diam": 120.0,
        "center_tap": True, "guard_ring": "open",
        "desc": "Baseline 3.14 GHz LC-VCO ref (oct, N=3, W=10, Din=120, L~2.18 nH)",
    },
    # Row 2: 3.14 GHz LC-VCO Sweet Spot & High-Q Wide-Trace Candidate
    {
        "id": "L2", "name": "teg_dut2_oct_3t_w12_d140", "kind": "dut", "col": 0, "row": 2,
        "shape": "oct", "turns": 3, "width": 12.0, "space": 3.0, "inner_diam": 140.0,
        "center_tap": True, "guard_ring": "open",
        "desc": "3.14 GHz sweet spot C=1.0pF (oct, N=3, W=12, Din=140, L~2.54 nH)",
    },
    {
        "id": "L3", "name": "teg_dut3_oct_3t_w14_d160", "kind": "dut", "col": 1, "row": 2,
        "shape": "oct", "turns": 3, "width": 14.0, "space": 3.0, "inner_diam": 160.0,
        "center_tap": True, "guard_ring": "open",
        "desc": "High-Q wide-trace 11kA LC-VCO primary (oct, N=3, W=14, Din=160, L~2.90 nH)",
    },
    # Row 3: Orthogonal Turn-Count Sweep (N=2 vs L3, N=4 vs L1)
    {
        "id": "L4", "name": "teg_dut4_oct_2t_w14_d160", "kind": "dut", "col": 0, "row": 3,
        "shape": "oct", "turns": 2, "width": 14.0, "space": 3.0, "inner_diam": 160.0,
        "center_tap": True, "guard_ring": "open",
        "desc": "N=2 sweep vs L3 (oct, N=2, W=14, Din=160, L~1.36 nH, high-swing/high-fSRF)",
    },
    {
        "id": "L5", "name": "teg_dut5_oct_4t_w10_d120", "kind": "dut", "col": 1, "row": 3,
        "shape": "oct", "turns": 4, "width": 10.0, "space": 3.0, "inner_diam": 120.0,
        "center_tap": True, "guard_ring": "open",
        "desc": "N=4 sweep vs L1 (oct, N=4, W=10, Din=120, L~3.79 nH, low-power 3.14G / 1.57G)",
    },
    # Row 4: Width/Diameter Separation (vs L1 & L3) + Oct vs Square Comparison (vs L1)
    {
        "id": "L6", "name": "teg_dut6_oct_3t_w10_d150", "kind": "dut", "col": 0, "row": 4,
        "shape": "oct", "turns": 3, "width": 10.0, "space": 3.0, "inner_diam": 150.0,
        "center_tap": True, "guard_ring": "open",
        "desc": "Din/W isolation vs L1 & L3 (oct, N=3, W=10, Din=150, L~2.79 nH)",
    },
    {
        "id": "L7", "name": "teg_dut7_sq_3t_w14_d100", "kind": "dut", "col": 1, "row": 4,
        "shape": "sq", "turns": 3, "width": 14.0, "space": 3.0, "inner_diam": 100.0,
        "center_tap": True, "guard_ring": "open",
        "desc": "Square vs Octagon L1 same area/L (sq, N=3, W=14, Din=100, L~2.05 nH)",
    },
]


# ---------------------------------------------------------------------------
# DRC-clean orthogonal Metal5 stroke font (5x7 grid, stroke width = 3.0 um)
# Every segment >= 3.0 um (> MT30.1b 2.2 um), spacing >= 3.0 um (> MT30.2 1.8 um)
# ---------------------------------------------------------------------------
FONT_5X7 = {
    "0": [(0,0,4,0), (4,0,4,6), (4,6,0,6), (0,6,0,0)],
    "1": [(2,0,2,6), (1,5,2,6), (1,0,3,0)],  # simplified orthogonal below
    "2": [(0,6,4,6), (4,6,4,3), (4,3,0,3), (0,3,0,0), (0,0,4,0)],
    "3": [(0,6,4,6), (4,6,4,0), (0,3,4,3), (0,0,4,0)],
    "4": [(0,6,0,3), (0,3,4,3), (4,6,4,0)],
    "5": [(4,6,0,6), (0,6,0,3), (0,3,4,3), (4,3,4,0), (4,0,0,0)],
    "6": [(4,6,0,6), (0,6,0,0), (0,0,4,0), (4,0,4,3), (4,3,0,3)],
    "7": [(0,6,4,6), (4,6,4,0)],
    "8": [(0,0,4,0), (4,0,4,6), (4,6,0,6), (0,6,0,0), (0,3,4,3)],
    "9": [(4,0,4,6), (4,6,0,6), (0,6,0,3), (0,3,4,3), (0,0,4,0)],
    "D": [(0,0,0,6), (0,6,3,6), (3,6,4,5), (4,5,4,1), (4,1,3,0), (3,0,0,0)],
    "L": [(0,6,0,0), (0,0,4,0)],
    "O": [(0,0,4,0), (4,0,4,6), (4,6,0,6), (0,6,0,0)],
    "P": [(0,0,0,6), (0,6,4,6), (4,6,4,3), (4,3,0,3)],
    "S": [(4,6,0,6), (0,6,0,3), (0,3,4,3), (4,3,4,0), (4,0,0,0)],
    "H": [(0,0,0,6), (4,0,4,6), (0,3,4,3)],
    "T": [(0,6,4,6), (2,0,2,6)],
}
# Make "1" and "D" strictly Manhattan (zero diagonals, guaranteed >= 3 um notch/space!)
FONT_5X7["1"] = [(2,0,2,6), (1,0,3,0)]
FONT_5X7["D"] = [(0,0,0,6), (0,6,3,6), (3,6,3,0), (0,0,3,0)]


def render_m5_label(text: str, x0: int, y0: int, unit: int = 4500, stroke: int = 3000) -> db.Region:
    """Render strictly Manhattan Metal5 text at (x0, y0) (bottom-left of first char).
    With unit=4.5 um and stroke=3.0 um: min width=3.0 um, min internal gap >= 6.0 um -> 100% DRC clean."""
    reg = db.Region()
    hs = stroke // 2
    cx = x0
    for ch in text:
        segs = FONT_5X7.get(ch.upper(), [])
        for (gx1, gy1, gx2, gy2) in segs:
            px1, py1 = cx + gx1 * unit, y0 + gy1 * unit
            px2, py2 = cx + gx2 * unit, y0 + gy2 * unit
            xlo, xhi = min(px1, px2) - hs, max(px1, px2) + hs
            ylo, yhi = min(py1, py2) - hs, max(py1, py2) + hs
            reg += db.Region(db.Box(snap(xlo), snap(ylo), snap(xhi), snap(yhi)))
        cx += 6 * unit
    return reg.merged()


def make_shapes_dict():
    return {
        "COMP": db.Region(),
        "Pplus": db.Region(),
        "Contact": [],
        "Metal1": db.Region(),
        "Via1": [],
        "Metal2": db.Region(),
        "Via2": [],
        "Metal3": db.Region(),
        "Via3": [],
        "Metal4": db.Region(),
        "Via4": [],
        "Metal5": db.Region(),
        "Pad": db.Region(),
    }


def add_ground_pad(sh: dict, cx: int, cy: int):
    """Build a 56x56 um GSG Ground pad with 50x50 um Pad opening and full M5..M1..COMP stack.
    Lower metals (M1..M4) use two 22x54 um bars (gap 8 um) so every bar < 30 um (MSLOT.1 clean!)."""
    hm5 = PAD_M5_SIZE // 2
    hpad = PAD_OPEN_SIZE // 2

    # Top Metal5 solid pad + Passivation opening (exempt from MSLOT5.1 because M5 within Pad+5um)
    sh["Metal5"] += db.Region(db.Box(cx - hm5, cy - hm5, cx + hm5, cy + hm5))
    sh["Pad"] += db.Region(db.Box(cx - hpad, cy - hpad, cx + hpad, cy + hpad))

    # Two parallel 22 x 54 um bars on M4..M1 + COMP + Pplus (each 22 um < 30 um MSLOT.1 limit)
    bar_w = 22_000
    bar_gap = 8_000
    bar_h = 54_000
    hb_h = bar_h // 2
    x_offsets = [-(bar_gap // 2 + bar_w), (bar_gap // 2)]

    for xo in x_offsets:
        bx = db.Box(cx + xo, cy - hb_h, cx + xo + bar_w, cy + hb_h)
        for ml in ("Metal4", "Metal3", "Metal2", "Metal1"):
            sh[ml] += db.Region(bx)
        vias = via_array(bx, sz=VIA_SZ, pitch=1600, enc=VIA_ENC)
        for vl in ("Via4", "Via3", "Via2", "Via1"):
            sh[vl].extend(vias)
        # Substrate tap directly under each ground bar
        comp_box = db.Box(bx.left + 1000, bx.bottom + 1000, bx.right - 1000, bx.top - 1000)
        sh["COMP"] += db.Region(comp_box)
        sh["Pplus"] += db.Region(comp_box.enlarged(PP_COMP_ENC))
        sh["Contact"].extend(via_array(comp_box, sz=CO_SZ, pitch=1300, enc=CO_COMP_ENC))


def add_signal_pad(sh: dict, cx: int, cy: int):
    """Build a low-capacitance 56x56 um RF Signal pad (Metal5 + Pad opening only) over a
    grounded slotted Metal1 shield (three 16 um bars tied at top/bottom, < 30 um MSLOT1.1 clean)."""
    hm5 = PAD_M5_SIZE // 2
    hpad = PAD_OPEN_SIZE // 2

    sh["Metal5"] += db.Region(db.Box(cx - hm5, cy - hm5, cx + hm5, cy + hm5))
    sh["Pad"] += db.Region(db.Box(cx - hpad, cy - hpad, cx + hpad, cy + hpad))

    # Grounded Metal1 shield underneath Signal pad (eliminates lossy Si substrate coupling & crosstalk)
    # Three 16 um x 68 um vertical bars (gap 4 um, span 56 um) tied by 6 um crossbars at y = +-36 um
    bar_w = 16_000
    gap = 4_000
    xs = [-(bar_w + gap + bar_w // 2), -(bar_w // 2), (bar_w // 2 + gap)]
    for xo in xs:
        sh["Metal1"] += db.Region(db.Box(cx + xo, cy - 34_000, cx + xo + bar_w, cy + 34_000))
    for yt in (-39_000, +33_000):
        sh["Metal1"] += db.Region(db.Box(cx - 26_000, cy + yt, cx + 26_000, cy + yt + 6_000))


def build_gsg_padframe(sh: dict):
    """Build West & East 100 um-pitch GSG probe pads + U-shaped (open-top!) low-L ground frame.
    Returns key coordinates dict for connecting DUT/Open/Short/Thru."""
    hx = PROBE_PITCH_X // 2   # 210 um
    hm5 = PAD_M5_SIZE // 2    # 28 um

    # West and East GSG triplets
    for sx in (-hx, +hx):
        add_ground_pad(sh, sx, -GSG_PITCH_Y)
        add_signal_pad(sh, sx, 0)
        add_ground_pad(sh, sx, +GSG_PITCH_Y)

        # Vertical M1 ground tie bars connecting G_N -> M1 shield under S -> G_S (width 16 um < 30 um)
        # Uses outer edge bars of the G pads so M1 shield is solidly grounded at both North & South!
        for xo in (-26_000, 10_000):  # two 16 um bars inside [-26, +26]
            sh["Metal1"] += db.Region(db.Box(sx + xo, -GSG_PITCH_Y, sx + xo + 16_000, +GSG_PITCH_Y))

    # Continuous South Ground Return Bus connecting West G_S (-210, -100) to East G_S (+210, -100)
    # Width = 26 um (< 30 um MSLOT.1 limit) on M5, M4, M3, M2, M1 for ultra-low return inductance!
    # Crucially: NO North closing bar -> open-top U-frame prevents closed eddy-current loop around coil!
    gbus_y1 = -GSG_PITCH_Y - 13_000  # -113 um
    gbus_y2 = -GSG_PITCH_Y + 13_000  #  -87 um (26 um wide)
    sh["Metal5"] += db.Region(db.Box(-hx, gbus_y1, +hx, gbus_y2))
    for ml in ("Metal4", "Metal3", "Metal2", "Metal1"):
        # Terminate at inner edge of inner G-pad bar (-186..+186 um) so pad bars stay cleanly slotted
        sh[ml] += db.Region(db.Box(-hx + 16_000, gbus_y1, +hx - 16_000, gbus_y2))

    # Add distributed substrate contacts + multi-level vias along the South ground bus (outside pad centers)
    for seg_x1, seg_x2 in ((-172_000, -30_000), (-26_000, 26_000), (30_000, 172_000)):
        seg_box = db.Box(seg_x1, gbus_y1 + 2000, seg_x2, gbus_y2 - 2000)
        # Keep via arrays <= 22 um tall, well inside the 26 um bar
        v = via_array(seg_box, sz=VIA_SZ, pitch=1280, enc=VIA_ENC)
        for vl in ("Via4", "Via3", "Via2", "Via1"):
            sh[vl].extend(v)
        sh["COMP"] += db.Region(seg_box)
        sh["Pplus"] += db.Region(seg_box.enlarged(PP_COMP_ENC))
        sh["Contact"].extend(via_array(seg_box, sz=CO_SZ, pitch=1040, enc=CO_COMP_ENC))

    # Local CPW-style South Ground Reference Shelf at y in [-46, -24 um] (width 22 um < 30 um MSLOT.1!)
    # Runs below the y=0 feedlines (19 um gap to M5 feedline, 48 um away from coil!) so SHORT stub is only 24 um!
    shelf_y1 = -46_000
    shelf_y2 = -24_000
    shelf_x = 160_000
    for ml in ("Metal5", "Metal4", "Metal1"):
        sh[ml] += db.Region(db.Box(-shelf_x, shelf_y1, +shelf_x, shelf_y2))

    # Connect Ground Shelf (y=-46..-24) down to South Ground Bus (y=-113..-87) with 5 symmetric 20 um pillars
    # (width 20 um < 30 um MSLOT.1; pillars spaced by >= 40 um so zero wide-metal merge!)
    for px in (-140_000, -70_000, 0, +70_000, +140_000):
        pbox = db.Box(px - 10_000, gbus_y2 - 2000, px + 10_000, shelf_y1 + 2000)
        for ml in ("Metal5", "Metal4", "Metal1"):
            sh[ml] += db.Region(pbox)
        # Tie M5-M4-M3-M2-M1 at each pillar junction on the shelf
        jbox = db.Box(px - 9_000, shelf_y1 + 1000, px + 9_000, shelf_y2 - 1000)
        for ml in ("Metal3", "Metal2"):
            sh[ml] += db.Region(jbox)
        vj = via_array(jbox, sz=VIA_SZ, pitch=1280, enc=VIA_ENC)
        for vl in ("Via4", "Via3", "Via2", "Via1"):
            sh[vl].extend(vj)
        sh["COMP"] += db.Region(jbox)
        sh["Pplus"] += db.Region(jbox.enlarged(PP_COMP_ENC))
        sh["Contact"].extend(via_array(jbox, sz=CO_SZ, pitch=1040, enc=CO_COMP_ENC))

    return {
        "x_pad_w_center": -hx,
        "x_pad_e_center": +hx,
        "x_pad_w_inner": -hx + hm5,  # -182 um
        "x_pad_e_inner": +hx - hm5,  # +182 um
        "shelf_y_top": shelf_y2,     # -24 um
        "gbus_y_bot": gbus_y1,       # -113 um
    }


def add_feedlines(sh: dict, pad_info: dict, x_stop: int):
    """Add 100% mirror-symmetric straight Metal5 feedlines along y = 0 from West S1 & East S2
    inward to x = -x_stop and x = +x_stop."""
    hw = FEED_W // 2
    # Slight overlap (+2 um) into S pads for clean merge
    sh["Metal5"] += db.Region(db.Box(pad_info["x_pad_w_inner"] - 2000, -hw, -x_stop, +hw))
    sh["Metal5"] += db.Region(db.Box(+x_stop, -hw, pad_info["x_pad_e_inner"] + 2000, +hw))


def build_teg_cell(spec: dict, ly: db.Layout, li: dict, bare_out_dir: str = None):
    """Build one complete TEG unit cell (DUT or OPEN/SHORT/THRU calibration cell) in Layout ly."""
    cell_name = spec["name"]
    cell = ly.create_cell(cell_name)
    sh = make_shapes_dict()
    pad_info = build_gsg_padframe(sh)

    x_ref = PORT_GAP // 2  # 3.0 um from x = 0 (edges of P1 & P2 at reference plane)
    coil_meta = None
    ind_mk_box = None

    if spec["kind"] == "open":
        # Exact same feedlines stopping at reference plane x = +-3 um, nothing attached
        add_feedlines(sh, pad_info, x_ref)

    elif spec["kind"] == "short":
        # Exact same feedlines reaching x = +-3 um, shorted straight down to Ground Shelf (y=-24 um)
        # Two symmetric 10 um wide M5 shorting straps at P1 ([-13,-3]) and P2 ([+3,+13]) -> < 8 pH stub!
        add_feedlines(sh, pad_info, x_ref)
        hw = FEED_W // 2
        strap_w = 12_000
        sh["Metal5"] += db.Region(db.Box(-x_ref - strap_w, pad_info["shelf_y_top"] - 2000, -x_ref, +hw))
        sh["Metal5"] += db.Region(db.Box(+x_ref, pad_info["shelf_y_top"] - 2000, +x_ref + strap_w, +hw))

    elif spec["kind"] == "thru":
        # Continuous straight 10 um Metal5 line connecting West S1 directly to East S2
        hw = FEED_W // 2
        sh["Metal5"] += db.Region(db.Box(pad_info["x_pad_w_inner"] - 2000, -hw,
                                         pad_info["x_pad_e_inner"] + 2000, +hw))

    elif spec["kind"] == "dut":
        w = snap(spec["width"] * 1000.0)
        s = snap(spec["space"] * 1000.0)
        d_in = snap(spec["inner_diam"] * 1000.0)
        # Coil sits above y = 0 with bottom outer turn at Y_COIL_BOT = +24 um.
        # Feed_len = 24 um + FEED_W/2 = 29 um so P1/P2 stubs land flush with y = -5..+5 um feedlines!
        feed_len_coil = Y_COIL_BOT + FEED_W // 2  # 29 um
        m5_c, m4_c, m3_c, v4_c, v3_c, ports_c, r_outer = build_symmetric(
            spec["shape"], spec["turns"], w, s, d_in, feed_len_coil,
            spec.get("center_tap", True), PORT_GAP
        )
        # Build open P-sub guard ring around the coil
        comp_g, pp_g, co_g, m1_g, gnd_p = build_guard_ring(
            r_outer, feed_len_coil, GUARD_GAP, GUARD_W,
            spec.get("guard_ring", "open"), spec["shape"], spec.get("center_tap", True)
        )

        # Shift entire coil + guard ring North by dy_shift = Y_COIL_BOT + r_outer
        # so bottom edge of coil (-r_outer) moves to Y_COIL_BOT (+24 um) and P1/P2 tips land at y = -5 um!
        dy_shift = Y_COIL_BOT + r_outer
        t_shift = db.Trans(0, dy_shift)

        sh["Metal5"] += m5_c.transformed(t_shift)
        sh["Metal4"] += m4_c.transformed(t_shift)
        if not m3_c.is_empty():
            sh["Metal3"] += m3_c.transformed(t_shift)
        sh["Via4"].extend([b.transformed(t_shift) for b in v4_c])
        sh["Via3"].extend([b.transformed(t_shift) for b in v3_c])

        if not comp_g.is_empty():
            sh["COMP"] += comp_g.transformed(t_shift)
            sh["Pplus"] += pp_g.transformed(t_shift)
            sh["Metal1"] += m1_g.transformed(t_shift)
            sh["Contact"].extend([b.transformed(t_shift) for b in co_g])

            # Tie the South center of the M1 guard ring down to the M1 Ground Shelf (y=-24 um)
            # Guard ring South bar is at y = Y_COIL_BOT - GUARD_GAP - GUARD_W = +5..+9 um!
            # Use two symmetric 4 um M1 straps at x = +-28 um (outside P1/P2 stubs!) down to y = -26 um
            y_gr_bot = Y_COIL_BOT - GUARD_GAP - GUARD_W
            for gx in (-28_000, +28_000):
                sh["Metal1"] += db.Region(db.Box(gx - 2000, pad_info["shelf_y_top"] - 2000,
                                                 gx + 2000, y_gr_bot + 2000))

        # Connect West S1 & East S2 horizontal feedlines right into the P1/P2 stubs at x = +-x_ref
        add_feedlines(sh, pad_info, x_ref)

        # IND_MK covering the coil
        ind_mk_box = db.Box(-r_outer - 2000, Y_COIL_BOT - 2000,
                            +r_outer + 2000, Y_COIL_BOT + 2 * r_outer + 2000)

        est = mohan_inductance_nh(spec["shape"], spec["turns"], spec["width"], spec["space"], spec["inner_diam"])
        coil_meta = {
            "shape": spec["shape"],
            "turns": spec["turns"],
            "width_um": spec["width"],
            "space_um": spec["space"],
            "inner_diam_um": spec["inner_diam"],
            "outer_diam_um": round(2.0 * r_outer / 1000.0, 2),
            "coil_center_um": [0.0, round(dy_shift / 1000.0, 2)],
            "center_tap": bool(spec.get("center_tap", True)),
            "guard_ring": spec.get("guard_ring", "open"),
            "analytical_estimate": est,
        }

        # Also export standalone bare inductor GDS + JSON for direct OpenEMS 3D EM simulation
        if bare_out_dir is not None:
            _export_bare_inductor(spec, bare_out_dir)

    else:
        raise ValueError(f"Unknown TEG cell kind: {spec['kind']}")

    # Microscope-readable DRC-clean Metal5 ID label (e.g. "OP", "SH", "TH", "D1".."D7")
    # Placed in the clean bottom-left pocket (x = -175..-115, y = -80..-53 um) between G_WS and Ground Shelf
    # Wait: verify clearance from G_WS (-182 um), Ground Bus (y=-87 um), Shelf (y=-46 um), Pillar at x=-140!
    # Pillar is at x=[-150, -130], another at [-80, -60]. Clear pocket is x in [-126, -84] (width 42 um) x y in [-83, -50] (height 33 um)!
    # With unit=3500 nm, stroke=2400 nm: 2 chars span (6+4)*3.5 + 2.4 = 37.4 um <= 42 um, height = 6*3.5 + 2.4 = 23.4 um <= 33 um!
    # Even cleaner: put it on the West outer wing above G_N (y = +145..+175, x = -234..-186 -> 48x30 um completely open!)
    # Wait: check vertical bounds! G_N top is +128 um. Putting label at x = -232 um, y = +142 um (top = +169 um)
    # is COMPLETELY clear of EVERY coil (coil radius <= 128 um, guard ring <= 147 um -> x = -232..-185 is 38 um clear!)
    # AND inside the cell's vertical bbox for DUTs (for open/short/thru, top stays +169 um << +310 um)!
    lbl_reg = render_m5_label(spec["id"], x0=-232_000, y0=144_000, unit=4000, stroke=2600)
    sh["Metal5"] += lbl_reg

    # Insert merged regions & via boxes into cell
    for ml in ("COMP", "Pplus", "Metal1", "Metal2", "Metal3", "Metal4", "Metal5", "Pad"):
        if not sh[ml].is_empty():
            cell.shapes(li[ml]).insert(sh[ml].merged())
    for vl in ("Contact", "Via1", "Via2", "Via3", "Via4"):
        for b in sh[vl]:
            cell.shapes(li[vl]).insert(b)

    if ind_mk_box is not None:
        cell.shapes(li["IND_MK"]).insert(ind_mk_box)

    # Pin text labels on GSG pads for LVS / LayoutToNetlist verification
    hx = PROBE_PITCH_X // 2
    cell.shapes(li["Metal5_Label"]).insert(db.Text("S1", db.Trans(-hx, 0)))
    cell.shapes(li["Metal5_Label"]).insert(db.Text("S2", db.Trans(+hx, 0)))
    for sx in (-hx, +hx):
        for sy in (-GSG_PITCH_Y, +GSG_PITCH_Y):
            cell.shapes(li["Metal5_Label"]).insert(db.Text("GND", db.Trans(sx, sy)))

    # Dummy-metal keepout (Metal1_BLK .. Metal5_BLK) covering full cell + BLK_MARGIN
    bb = cell.bbox()
    blk_box = db.Box(snap(bb.left - BLK_MARGIN), snap(bb.bottom - BLK_MARGIN),
                     snap(bb.right + BLK_MARGIN), snap(bb.top + BLK_MARGIN))
    for blk_l in ("Metal1_BLK", "Metal2_BLK", "Metal3_BLK", "Metal4_BLK", "Metal5_BLK"):
        cell.shapes(li[blk_l]).insert(blk_box)

    # Built-in MSLOT.1 self-check on all metals (exempting Metal5 under Pad+5um per mslot.rb)
    m5_exempt = sh["Pad"].sized(5000)
    h15 = 15_000
    for nm in ("Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
        reg = sh[nm].merged()
        if nm == "Metal5":
            reg = reg - m5_exempt
        big = reg.sized(0, -h15, 2).sized(-h15, 0, 2).sized(0, h15, 2).sized(h15, 0, 2)
        if big.count() > 0:
            raise RuntimeError(f"MSLOT.1 self-check FAILED on {cell_name}/{nm}: {big.count()} wide regions > 30 um")

    bb_final = cell.bbox()
    meta = {
        "id": spec["id"],
        "name": cell_name,
        "kind": spec["kind"],
        "col": spec["col"],
        "row": spec["row"],
        "desc": spec["desc"],
        "bbox_um": [round(bb_final.left / 1000.0, 2), round(bb_final.bottom / 1000.0, 2),
                    round(bb_final.right / 1000.0, 2), round(bb_final.top / 1000.0, 2)],
        "size_um": [round(bb_final.width() / 1000.0, 2), round(bb_final.height() / 1000.0, 2)],
        "gsg_pitch_um": GSG_PITCH_Y / 1000.0,
        "probe_pitch_x_um": PROBE_PITCH_X / 1000.0,
        "pad_open_um": PAD_OPEN_SIZE / 1000.0,
    }
    if coil_meta:
        meta["coil"] = coil_meta
    return cell, meta


def _export_bare_inductor(spec: dict, bare_out_dir: str):
    """Export standalone bare inductor GDS + JSON using gen_inductor.py for OpenEMS simulation."""
    from types import SimpleNamespace
    from gen_inductor import generate_inductor

    bare_name = spec["name"].replace("teg_", "bare_")
    ns = SimpleNamespace(
        shape=spec["shape"],
        topology="sym",
        turns=spec["turns"],
        width=spec["width"],
        space=spec["space"],
        inner_diam=spec["inner_diam"],
        feed_len=30.0,
        port_gap=PORT_GAP / 1000.0,
        center_tap=spec.get("center_tap", True),
        guard_ring=spec.get("guard_ring", "open"),
        guard_gap=GUARD_GAP / 1000.0,
        guard_width=GUARD_W / 1000.0,
        blk_margin=10.0,
        ind_mk=True,
        name=bare_name,
        out_dir=bare_out_dir,
    )
    generate_inductor(ns)


def verify_cell_connectivity(gds_path: str, kind: str) -> dict:
    """Fast, exact multi-layer polygon-graph connectivity verifier across M1..M5 and Via1..Via4."""
    ly = db.Layout()
    ly.read(gds_path)
    top = ly.top_cell()

    def get_merged(layer, dt):
        li = ly.find_layer(layer, dt)
        return db.Region(top.begin_shapes_rec(li)).merged() if li is not None else db.Region()

    def get_raw(layer, dt):
        li = ly.find_layer(layer, dt)
        return db.Region(top.begin_shapes_rec(li)).dup() if li is not None else db.Region()

    metals = {
        "M1": list(get_merged(34, 0).each()),
        "M2": list(get_merged(36, 0).each()),
        "M3": list(get_merged(42, 0).each()),
        "M4": list(get_merged(46, 0).each()),
        "M5": list(get_merged(81, 0).each()),
    }
    vias = [
        ("M1", "M2", get_raw(35, 0)),
        ("M2", "M3", get_raw(38, 0)),
        ("M3", "M4", get_raw(40, 0)),
        ("M4", "M5", get_raw(41, 0)),
    ]

    # Build union-find over all metal polygons (layer, idx)
    parent = {}
    for ml, polys in metals.items():
        for i in range(len(polys)):
            parent[(ml, i)] = (ml, i)

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    def union(a, b):
        ra, rb = find(a), find(b)
        if ra != rb:
            parent[ra] = rb

    for ma, mb, vreg in vias:
        if vreg.is_empty():
            continue
        # Pre-filter polygons by via bbox intersection for speed
        for ia, pa in enumerate(metals[ma]):
            va = vreg.interacting(db.Region(pa))
            if va.is_empty():
                continue
            vbb = va.bbox()
            for ib, pb in enumerate(metals[mb]):
                if not vbb.overlaps(pb.bbox()):
                    continue
                if not va.interacting(db.Region(pb)).is_empty():
                    union((ma, ia), (mb, ib))

    # Map Metal5 text labels (S1, S2, GND) to connected component roots
    li_lbl = ly.find_layer(81, 10)
    pin_roots = {}
    gnd_roots = set()
    if li_lbl is not None:
        for s in top.shapes(li_lbl).each():
            if s.is_text():
                t = s.text
                pt_box = db.Box(t.x - 10, t.y - 10, t.x + 10, t.y + 10)
                pt_reg = db.Region(pt_box)
                for i5, p5 in enumerate(metals["M5"]):
                    if not db.Region(p5).interacting(pt_reg).is_empty():
                        r = find(("M5", i5))
                        if t.string == "GND":
                            gnd_roots.add(r)
                        else:
                            pin_roots[t.string] = r
                        break

    s1_r = pin_roots.get("S1")
    s2_r = pin_roots.get("S2")
    all_gnd_tied = (len(gnd_roots) == 1)
    gnd_r = next(iter(gnd_roots)) if gnd_roots else None

    # Also verify ALL M1 polygons (including S-pad shields and guard ring!) are tied to GND
    m1_all_gnd = all(find(("M1", i)) == gnd_r for i in range(len(metals["M1"])))

    if kind == "open":
        ok = (s1_r is not None and s2_r is not None and all_gnd_tied and m1_all_gnd and
              s1_r != s2_r and s1_r != gnd_r and s2_r != gnd_r)
    elif kind == "short":
        ok = (s1_r is not None and s2_r is not None and all_gnd_tied and m1_all_gnd and
              s1_r == gnd_r and s2_r == gnd_r)
    elif kind in ("thru", "dut"):
        ok = (s1_r is not None and s2_r is not None and all_gnd_tied and m1_all_gnd and
              s1_r == s2_r and s1_r != gnd_r)
    else:
        ok = False

    # Count distinct nets
    distinct_nets = len({find(k) for k in parent})
    return {
        "ok": ok,
        "s1_eq_s2": (s1_r == s2_r),
        "s1_eq_gnd": (s1_r == gnd_r),
        "s2_eq_gnd": (s2_r == gnd_r),
        "all_4_gnd_pads_tied": all_gnd_tied,
        "all_m1_shield_guard_tied_gnd": m1_all_gnd,
        "total_nets": distinct_nets,
    }


def generate_teg(out_dir: str, top_name: str = "ind_teg_top"):
    os.makedirs(out_dir, exist_ok=True)
    cells_dir = os.path.join(out_dir, "cells")
    bare_dir = os.path.join(out_dir, "bare")
    os.makedirs(cells_dir, exist_ok=True)
    os.makedirs(bare_dir, exist_ok=True)

    # Top-level assembled layout
    ly_top = db.Layout()
    ly_top.dbu = 0.001
    top = ly_top.create_cell(top_name)
    li_top = {k: ly_top.layer(*v) for k, v in LAYERS.items()}

    cell_metas = []
    for spec in TEG_MATRIX:
        # 1. Build standalone cell GDS
        ly_one = db.Layout()
        ly_one.dbu = 0.001
        li_one = {k: ly_one.layer(*v) for k, v in LAYERS.items()}
        _, meta = build_teg_cell(spec, ly_one, li_one, bare_out_dir=bare_dir)
        cell_gds = os.path.join(cells_dir, f"{spec['name']}.gds")
        ly_one.write(cell_gds)

        # Verify standalone connectivity immediately
        conn = verify_cell_connectivity(cell_gds, spec["kind"])
        meta["connectivity"] = conn
        if not conn["ok"]:
            raise RuntimeError(f"Connectivity check FAILED for {spec['name']}: {conn}")

        # 2. Build cell inside top-level TEG layout and instantiate on uniform grid
        sub_cell, _ = build_teg_cell(spec, ly_top, li_top, bare_out_dir=None)
        ox = spec["col"] * COL_PITCH_X
        oy = spec["row"] * ROW_PITCH_Y
        top.insert(db.CellInstArray(sub_cell.cell_index(), db.Trans(ox, oy)))

        # Record global probe coordinates in top-level array (will shift to origin >= 0 below)
        meta["origin_raw_um"] = [ox / 1000.0, oy / 1000.0]
        cell_metas.append(meta)

    # Shift top-level instances so overall bbox starts cleanly at (0, 0)
    bb_raw = top.bbox()
    shift_x = -snap(bb_raw.left)
    shift_y = -snap(bb_raw.bottom)
    for inst in list(top.each_inst()):
        t = inst.trans
        inst.transform(db.Trans(shift_x, shift_y))

    bb_top = top.bbox()
    # Update global probe coordinates relative to (0, 0) bottom-left of ind_teg_top
    hx_um = (PROBE_PITCH_X // 2) / 1000.0
    for m in cell_metas:
        gx = round(m["origin_raw_um"][0] + shift_x / 1000.0, 2)
        gy = round(m["origin_raw_um"][1] + shift_y / 1000.0, 2)
        m["origin_um"] = [gx, gy]
        m["probe_west_S1_um"] = [round(gx - hx_um, 2), gy]
        m["probe_east_S2_um"] = [round(gx + hx_um, 2), gy]
        del m["origin_raw_um"]

    top_gds = os.path.join(out_dir, f"{top_name}.gds")
    ly_top.write(top_gds)

    summary = {
        "top_cell": top_name,
        "top_gds": os.path.abspath(top_gds),
        "total_bbox_um": [round(bb_top.left / 1000.0, 2), round(bb_top.bottom / 1000.0, 2),
                          round(bb_top.right / 1000.0, 2), round(bb_top.top / 1000.0, 2)],
        "total_size_um": [round(bb_top.width() / 1000.0, 2), round(bb_top.height() / 1000.0, 2)],
        "slot_0p5x1_south_core_um": [1052.0, 2333.0],
        "fits_slot_0p5x1_south": (bb_top.width() / 1000.0 <= 1052.0 and bb_top.height() / 1000.0 <= 2333.0),
        "array_grid": {
            "columns": 2,
            "rows": 5,
            "col_pitch_x_um": COL_PITCH_X / 1000.0,
            "row_pitch_y_um": ROW_PITCH_Y / 1000.0,
            "gsg_pitch_y_um": GSG_PITCH_Y / 1000.0,
            "probe_pitch_x_um": PROBE_PITCH_X / 1000.0,
            "pad_m5_um": PAD_M5_SIZE / 1000.0,
            "pad_open_um": PAD_OPEN_SIZE / 1000.0,
        },
        "cells": cell_metas,
    }
    manifest_path = os.path.join(out_dir, f"{top_name}_manifest.json")
    with open(manifest_path, "w") as f:
        json.dump(summary, f, indent=2)

    print("=" * 80)
    print(f"[OK] Generated Top-Level Inductor TEG: {top_gds}")
    print(f"     Total Footprint : {summary['total_size_um'][0]:.1f} x {summary['total_size_um'][1]:.1f} um "
          f"(slot 0p5x1 south core: 1052 x 2333 um -> FITS={summary['fits_slot_0p5x1_south']})")
    print(f"     Probe Stepping  : W-E={PROBE_PITCH_X/1000:.0f} um, GSG={GSG_PITCH_Y/1000:.0f} um, "
          f"dX={COL_PITCH_X/1000:.0f} um, dY={ROW_PITCH_Y/1000:.0f} um")
    print("-" * 80)
    for m in cell_metas:
        extra = ""
        if "coil" in m:
            c = m["coil"]
            e = c["analytical_estimate"]
            extra = f" | {c['shape']} N={c['turns']} W={c['width_um']:.0f} Din={c['inner_diam_um']:.0f} Dout={c['outer_diam_um']:.0f} L≈{e['L_mohan_nH']:.2f}nH"
        print(f"  [{m['id']}] ({m['col']},{m['row']}) {m['name']:26s} S1={m['probe_west_S1_um']} S2={m['probe_east_S2_um']} Conn=OK{extra}")
    print("=" * 80)
    return top_gds, manifest_path


def main():
    p = argparse.ArgumentParser(description="Generate GF180MCU LC-VCO Symmetric Inductor TEG (10-cell array)")
    p.add_argument("--out-dir", default=os.path.join(SCRIPT_DIR, "teg"), help="Output directory for TEG files")
    p.add_argument("--top-name", default="ind_teg_top", help="Top cell & GDS filename")
    args = p.parse_args()
    generate_teg(args.out_dir, args.top_name)


if __name__ == "__main__":
    main()
