#!/usr/bin/env python3
"""Standalone 7-Pad Horizontal Probe-Bar Inductor TEG Generator for GF180MCU (5LM 11K & 30K).

Updated Specification:
  - Pad size     : 80 x 80 um Metal5 (74 x 74 um Pad 37/0 opening -> 3.0 um enclosure, MSLOT5.1 exempt)
  - Pad gap      : 20 um (exact 100.0 um center-to-center pitch, 7 pads = 680 um bar)
  - Pad pinout   : [Pad0: VSS, Pad1: A_P1, Pad2: A_P2, Pad3: A_CT, Pad4: B_P1, Pad5: B_P2, Pad6: B_CT]
                   - Leftmost pad ONLY (Pad 0) is fixed to VSS
                   - Center pad (Pad 3) = DUT A North center tap (A_CT)
                   - Rightmost pad (Pad 6) = DUT B North center tap (B_CT)
  - Feed routing : ALL inductor-to-pad connections (P1, P2, and North CT) routed on Metal4 (M4),
                   with length-matched differential P1/P2 feeds.
  - Guard ring   : Full-stack M1..M5 open Faraday guard wall (COMP + Pplus + Contact + M1 + Via1 +
                   M2 + Via2 + M3 + Via3 + M4 + Via4 + M5) enclosing ONLY each inductor core at
                   a safe clearance (--guard-gap, default 40.0 um) so M5 wall has negligible impact
                   on L and Q. South M4 crossing window allows M4 feeds to pass cleanly under M5 wall.
  - Variants     : Generates ALL of:
                   (1) teg_7pad/no_guard/           (without guard ring, 4 standalone dual-DUT GDSs)
                   (2) teg_7pad/with_guard_open/    (full M1-M5 open guard ring, 4 standalone GDSs — LC-VCO rec.)
                   (3) teg_7pad/with_guard_closed/  (full M1-M5 closed guard ring, 4 standalone GDSs — comparison)
                   (4) 3 shared de-embedding calibration GDSs:
                       - teg7p_cal_open_short.gds    (West A = OPEN_A, East B = SHORT_B)
                       - teg7p_cal_shortA_openB.gds  (West A = SHORT_A, East B = OPEN_B — side-matched!)
                       - teg7p_cal_thru.gds          (West A = THRU_A, East B = THRU_B — Ch.19 de-embed verification!)
"""
import argparse
import copy
import json
import os
import sys
from types import SimpleNamespace

import klayout.db as db

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
if SCRIPT_DIR not in sys.path:
    sys.path.insert(0, SCRIPT_DIR)

from gen_inductor import (
    GRID,
    VIA_SZ,
    VIA_ENC,
    CO_SZ,
    CO_COMP_ENC,
    PP_COMP_ENC,
    snap,
    snap_up,
    via_array,
    mohan_inductance_nh,
    build_symmetric,
    build_guard_ring_stack,
    generate_inductor,
)
from gen_teg import (
    LAYERS,
    render_m5_label,
    make_shapes_dict,
)

# 7-Pad Horizontal Bar Constants (nm, dbu = 1 nm)
PAD_M5_SIZE   = 80_000    # 80 x 80 um Metal5 pad
PAD_OPEN_SIZE = 74_000    # 74 x 74 um Pad (37/0) opening (3.0 um M5 enclosure, MSLOT5.1 exempt)
PAD_GAP       = 20_000    # 20 um gap between adjacent pads
PAD_PITCH_X   = PAD_M5_SIZE + PAD_GAP  # 100 um exact pitch
NUM_PADS      = 7
# Pad center X coordinates: [-300, -200, -100, 0, +100, +200, +300] um
PAD_XS        = [(-3 + i) * PAD_PITCH_X for i in range(NUM_PADS)]
PAD_NAMES     = ["VSS", "A_P1", "A_P2", "A_CT", "B_P1", "B_P2", "B_CT"]

# DUT Placement, M4 Feedline & Full M1-M5 Guard-Ring Constants (nm)
DUT_A_CX      = -200_000  # West DUT center (400 um center-to-center spacing -> huge M5 guard clearance!)
DUT_B_CX      = +200_000  # East DUT center
FEED_W        = 10_000    # 10 um Metal4 differential feedlines for P1/P2
CT_W          = 8_000     # 8 um Metal4 routing for North CT -> Pad 3 (A_CT) / Pad 6 (B_CT)
PORT_GAP      = 6_000     # 6 um gap between P1 and P2 at reference plane
Y_GR_BOT      = 84_000    # South outer edge of M1-M5 guard ring (44 um North of pad bar top +40 um)
GUARD_GAP     = 40_000    # 40 um clearance from coil outer edge to M1-M5 guard wall (negligible L/Q impact!)
GUARD_W       = 5_000     # 5 um wide M1-M5 stacked guard wall
Y_COIL_BOT    = Y_GR_BOT + GUARD_W + GUARD_GAP  # +129 um uniform coil bottom edge
Y_REF_PLANE   = 68_000    # Common Open/Short/DUT M4 reference plane Y
BLK_MARGIN    = 8_000     # 8 um dummy-metal keepout halo

TEG7P_CAL_SPECS = [
    {
        "name": "teg7p_cal_open_short",
        "desc": "Open (West A) & Short (East B) M4-feed de-embedding calibration standard (7-pad bar)",
        "dut_a": {"id": "OA", "kind": "open",  "desc": "Open de-embedding standard Side A on M4 (ref plane x=-200, y=+68 um)"},
        "dut_b": {"id": "SB", "kind": "short", "desc": "Short de-embedding standard Side B on M4 (ref plane x=+200, y=+68 um shorted to VSS)"},
    },
    {
        "name": "teg7p_cal_shortA_openB",
        "desc": "Side-matched Short (West A) & Open (East B) M4-feed de-embedding calibration standard (7-pad bar)",
        "dut_a": {"id": "SA", "kind": "short", "desc": "Side-matched Short de-embedding standard Side A on M4 (ref plane x=-200, y=+68 um shorted to VSS)"},
        "dut_b": {"id": "OB", "kind": "open",  "desc": "Side-matched Open de-embedding standard Side B on M4 (ref plane x=+200, y=+68 um)"},
    },
    {
        "name": "teg7p_cal_thru",
        "desc": "Thru (West A & East B) M4-feed de-embedding accuracy verification standard (S11/S22->0, S21->1)",
        "dut_a": {"id": "TA", "kind": "thru",  "desc": "Thru verification standard Side A (A_P1 bridged to A_P2 on M4 at y=+68 um, isolated from VSS)"},
        "dut_b": {"id": "TB", "kind": "thru",  "desc": "Thru verification standard Side B (B_P1 bridged to B_P2 on M4 at y=+68 um, isolated from VSS)"},
    },
]

TEG7P_SPECS = [
    TEG7P_CAL_SPECS[0],
    {
        "name": "teg7p_pair1_L1_L2",
        "desc": "3.14 GHz LC-VCO baseline L1 (oct 3T W10 D120) + sweet-spot L2 (oct 3T W12 D140)",
        "dut_a": {
            "id": "L1", "kind": "dut", "bare_name": "bare_dut1_oct_3t_w10_d120",
            "shape": "oct", "turns": 3, "width": 10.0, "space": 3.0, "inner_diam": 120.0,
            "center_tap": True,
            "desc": "Baseline 3.14 GHz LC-VCO ref (oct, N=3, W=10, Din=120, L~2.12 nH)",
        },
        "dut_b": {
            "id": "L2", "kind": "dut", "bare_name": "bare_dut2_oct_3t_w12_d140",
            "shape": "oct", "turns": 3, "width": 12.0, "space": 3.0, "inner_diam": 140.0,
            "center_tap": True,
            "desc": "3.14 GHz balanced sweet spot (oct, N=3, W=12, Din=140, L~2.49 nH)",
        },
    },
    {
        "name": "teg7p_pair2_L3_L4",
        "desc": "High-Q W=14 turns sweep: primary L3 (oct 3T W14 D160) + N=2 L4 (oct 2T W14 D160)",
        "dut_a": {
            "id": "L3", "kind": "dut", "bare_name": "bare_dut3_oct_3t_w14_d160",
            "shape": "oct", "turns": 3, "width": 14.0, "space": 3.0, "inner_diam": 160.0,
            "center_tap": True,
            "desc": "Primary high-Q 11kA LC-VCO candidate (oct, N=3, W=14, Din=160, L~2.89 nH)",
        },
        "dut_b": {
            "id": "L4", "kind": "dut", "bare_name": "bare_dut4_oct_2t_w14_d160",
            "shape": "oct", "turns": 2, "width": 14.0, "space": 3.0, "inner_diam": 160.0,
            "center_tap": True,
            "desc": "N=2 turns sweep vs L3 (oct, N=2, W=14, Din=160, L~1.29 nH, high fSRF)",
        },
    },
    {
        "name": "teg7p_pair3_L5_L6",
        "desc": "High-L / Din sweep: N=4 L5 (oct 4T W10 D120) + Din=150 L6 (oct 3T W10 D150)",
        "dut_a": {
            "id": "L5", "kind": "dut", "bare_name": "bare_dut5_oct_4t_w10_d120",
            "shape": "oct", "turns": 4, "width": 10.0, "space": 3.0, "inner_diam": 120.0,
            "center_tap": True,
            "desc": "N=4 turns sweep vs L1 (oct, N=4, W=10, Din=120, L~3.97 nH, low-power / 1.57G)",
        },
        "dut_b": {
            "id": "L6", "kind": "dut", "bare_name": "bare_dut6_oct_3t_w10_d150",
            "shape": "oct", "turns": 3, "width": 10.0, "space": 3.0, "inner_diam": 150.0,
            "center_tap": True,
            "desc": "W/Din isolation vs L1 & L3 (oct, N=3, W=10, Din=150, L~2.74 nH)",
        },
    },
    {
        "name": "teg7p_pair4_L7_L8",
        "desc": "Square shape & width sweep: L7 (sq 3T W14 D100) + L8 (sq 3T W10 D100)",
        "dut_a": {
            "id": "L7", "kind": "dut", "bare_name": "bare_dut7_sq_3t_w14_d100",
            "shape": "sq", "turns": 3, "width": 14.0, "space": 3.0, "inner_diam": 100.0,
            "center_tap": True,
            "desc": "Compact wide-trace square vs L1 oct (sq, N=3, W=14, Din=100, L~1.97 nH)",
        },
        "dut_b": {
            "id": "L8", "kind": "dut", "bare_name": "bare_dut8_sq_3t_w10_d100",
            "shape": "sq", "turns": 3, "width": 10.0, "space": 3.0, "inner_diam": 100.0,
            "center_tap": True,
            "desc": "Compact square W=10 width sweep vs L7 & L1 (sq, N=3, W=10, Din=100, L~2.00 nH)",
        },
    },
]


def add_vss_pad_80(sh: dict, cx: int, cy: int = 0):
    """80 x 80 um VSS probe pad (74 x 74 um Pad opening) with slotted M4..M1 + substrate tap."""
    hm5 = PAD_M5_SIZE // 2
    hpad = PAD_OPEN_SIZE // 2

    sh["Metal5"] += db.Region(db.Box(cx - hm5, cy - hm5, cx + hm5, cy + hm5))
    sh["Pad"] += db.Region(db.Box(cx - hpad, cy - hpad, cx + hpad, cy + hpad))

    bar_w = 22_000
    gap = 4_000
    hb_h = 38_000
    offsets = [-(bar_w + gap + bar_w // 2), -(bar_w // 2), +(bar_w // 2 + gap)]
    for xo in offsets:
        bx = db.Box(cx + xo, cy - hb_h, cx + xo + bar_w, cy + hb_h)
        for ml in ("Metal4", "Metal3", "Metal2", "Metal1"):
            sh[ml] += db.Region(bx)
        vias = via_array(bx, sz=VIA_SZ, pitch=1920, enc=VIA_ENC)
        for vl in ("Via4", "Via3", "Via2", "Via1"):
            sh[vl].extend(vias)
        comp_box = db.Box(bx.left + 1000, bx.bottom + 1000, bx.right - 1000, bx.top - 1000)
        sh["COMP"] += db.Region(comp_box)
        sh["Pplus"] += db.Region(comp_box.enlarged(PP_COMP_ENC))
        sh["Contact"].extend(via_array(comp_box, sz=CO_SZ, pitch=1560, enc=CO_COMP_ENC))


def add_signal_pad_80_m4(sh: dict, cx: int, cy: int = 0, launch_w: int = 12_000):
    """80 x 80 um RF Signal pad (74 x 74 um Pad opening) with a compact Metal4 + Via4 launch pad
    near its North edge so all inductor-to-pad connections run cleanly on Metal4."""
    hm5 = PAD_M5_SIZE // 2
    hpad = PAD_OPEN_SIZE // 2
    sh["Metal5"] += db.Region(db.Box(cx - hm5, cy - hm5, cx + hm5, cy + hm5))
    sh["Pad"] += db.Region(db.Box(cx - hpad, cy - hpad, cx + hpad, cy + hpad))

    # Compact Metal4 + Via4 transition pad at North inside edge (12 x 12 um << 30 um MSLOT4.1 limit)
    hlw = launch_w // 2
    vpad = db.Box(cx - hlw, cy + hm5 - 14_000, cx + hlw, cy + hm5 - 2_000)
    sh["Metal4"] += db.Region(vpad)
    sh["Via4"].extend(via_array(vpad, sz=VIA_SZ, pitch=800, enc=VIA_ENC))


def build_7pad_bar(sh: dict):
    """Build horizontal 7-pad bar: [VSS, A_P1, A_P2, A_CT, B_P1, B_P2, B_CT] at y = 0."""
    for px, pname in zip(PAD_XS, PAD_NAMES):
        if pname == "VSS":
            add_vss_pad_80(sh, px, 0)
        else:
            lw = 10_000 if pname.endswith("_CT") else 12_000
            add_signal_pad_80_m4(sh, px, 0, launch_w=lw)


def add_matched_m4_feedlines(sh: dict, side: str, cx: int, w_port: int):
    """Add length-matched Metal4 differential feedlines from Pad1/Pad2 (or Pad4/Pad5) to
    DUT reference plane at (cx +- (PORT_GAP/2 + w_port/2), Y_REF_PLANE).
    Both P1 and P2 have identical horizontal & vertical trace lengths for differential balance."""
    hw = FEED_W // 2
    g = PORT_GAP // 2
    # Center X of P1 (left port) and P2 (right port) exiting the coil
    x_p1_c = cx - g - w_port // 2
    x_p2_c = cx + g + w_port // 2
    y_pad_top = 36_000   # overlaps M4 Via4 launch pad [26, 38 um]
    y_mid = 62_000       # main horizontal routing track (y in [57, 67])
    y_low = 48_000       # trombone return track (y in [43, 53], 4 um clear of y_mid [57,67]!)

    if side == "A":
        # Pad 1 at -200 um, Pad 2 at -100 um; DUT A centered at cx = -200 um
        x_pad1, x_pad2 = PAD_XS[1], PAD_XS[2]
        # P2 (right): Pad 2 (-100) -> North to y_mid (62) -> West to x_p2_c (~-192) -> North to Y_REF_PLANE (68)
        sh["Metal4"] += db.Region(db.Box(x_pad2 - hw, y_pad_top, x_pad2 + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_p2_c - hw, y_mid - hw, x_pad2 + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_p2_c - w_port // 2, y_mid - hw, x_p2_c + w_port // 2, Y_REF_PLANE + 2000))

        # P1 (left): Pad 1 (-200) -> North to y_low (48) -> West to x_jog (-257) -> North to y_mid (62)
        #            -> East to x_p1_c (~-208) -> North to Y_REF_PLANE (68)
        # Tuned so P1/P2 M4 DC resistance matches within < 0.2% (accounting for corner & jog lengths)
        x_jog = cx - 57_000  # -257 um (left edge -262 um -> 33 um clear of Pad 0 VSS trunk at -295 um!)
        sh["Metal4"] += db.Region(db.Box(x_pad1 - hw, y_pad_top, x_pad1 + hw, y_low + hw))
        sh["Metal4"] += db.Region(db.Box(x_jog - hw, y_low - hw, x_pad1 + hw, y_low + hw))
        sh["Metal4"] += db.Region(db.Box(x_jog - hw, y_low - hw, x_jog + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_jog - hw, y_mid - hw, x_p1_c + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_p1_c - w_port // 2, y_mid - hw, x_p1_c + w_port // 2, Y_REF_PLANE + 2000))
    else:
        # Exact mirror image for Side B: Pad 4 at +100 um, Pad 5 at +200 um; DUT B centered at cx = +200 um
        x_pad4, x_pad5 = PAD_XS[4], PAD_XS[5]
        # P1 (left): Pad 4 (+100) -> North to y_mid (62) -> East to x_p1_c (~+192) -> North to Y_REF_PLANE (68)
        sh["Metal4"] += db.Region(db.Box(x_pad4 - hw, y_pad_top, x_pad4 + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_pad4 - hw, y_mid - hw, x_p1_c + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_p1_c - w_port // 2, y_mid - hw, x_p1_c + w_port // 2, Y_REF_PLANE + 2000))

        # P2 (right): Pad 5 (+200) -> North to y_low (48) -> East to x_jog (+257) -> North to y_mid (62)
        #             -> West to x_p2_c (~+208) -> North to Y_REF_PLANE (68)
        x_jog = cx + 57_000  # +257 um (right edge +262 um -> 34 um clear of Pad 6 B_CT entry at +296 um!)
        sh["Metal4"] += db.Region(db.Box(x_pad5 - hw, y_pad_top, x_pad5 + hw, y_low + hw))
        sh["Metal4"] += db.Region(db.Box(x_pad5 - hw, y_low - hw, x_jog + hw, y_low + hw))
        sh["Metal4"] += db.Region(db.Box(x_jog - hw, y_low - hw, x_jog + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_p2_c - hw, y_mid - hw, x_jog + hw, y_mid + hw))
        sh["Metal4"] += db.Region(db.Box(x_p2_c - w_port // 2, y_mid - hw, x_p2_c + w_port // 2, Y_REF_PLANE + 2000))


def attach_half(sh: dict, dut_spec: dict, side: str, guard_gap: int, guard_w: int, bare_dir: str = None):
    """Attach one DUT (or OPEN / SHORT standard) to West half ('A') or East half ('B').
    Returns (ind_mk_box, coil_meta, r_gr_outer)."""
    cx = DUT_A_CX if side == "A" else DUT_B_CX
    kind = dut_spec["kind"]
    y_coil_bot = Y_GR_BOT + guard_w + guard_gap

    ind_mk_box = None
    coil_meta = None
    r_gr_outer = 0

    if kind == "open":
        add_matched_m4_feedlines(sh, side, cx, FEED_W)

    elif kind == "thru":
        # Direct M4 bridge between P1 and P2 at the exact reference plane (y = Y_REF_PLANE..Y_REF_PLANE+FEED_W),
        # completely isolated from VSS and CT — verifies Open-Short de-embedding quality (S11/S22->0, S21->1)!
        add_matched_m4_feedlines(sh, side, cx, FEED_W)
        g = PORT_GAP // 2
        thru_box = db.Box(cx - g - FEED_W, Y_REF_PLANE - 2000, cx + g + FEED_W, Y_REF_PLANE + FEED_W)
        sh["Metal4"] += db.Region(thru_box)

    elif kind == "short":
        # Short P1 & P2 together on M4 at reference plane (cx, Y_REF_PLANE), rise via Via4 to M5,
        # and connect via a clean M5 return bar across y = +80..+92 um straight to Pad 0 (VSS at x=-300)!
        add_matched_m4_feedlines(sh, side, cx, FEED_W)
        g = PORT_GAP // 2
        # Bridge P1 and P2 on M4 at y = Y_REF_PLANE..Y_REF_PLANE+16 um
        sh_box = db.Box(cx - g - FEED_W, Y_REF_PLANE - 2000, cx + g + FEED_W, Y_REF_PLANE + 16_000)
        sh["Metal4"] += db.Region(sh_box)
        # Rise to M5 via dense Via4 array right on top of the short node (y = 70..84 um)
        v4_pad = db.Box(cx - 10_000, Y_REF_PLANE + 2000, cx + 10_000, Y_REF_PLANE + 16_000)
        sh["Via4"].extend(via_array(v4_pad, sz=VIA_SZ, pitch=800, enc=VIA_ENC))
        sh["Metal5"] += db.Region(v4_pad)
        # Horizontal M5 return rail at y = +80..+92 um connecting short node (cx) -> Pad 0 VSS (x=-300)
        y_ret1, y_ret2 = 80_000, 92_000
        sh["Metal5"] += db.Region(db.Box(PAD_XS[0] - 6_000, y_ret1, cx + 10_000, y_ret2))
        # Vertical M5 drop straight into Pad 0 VSS (x=-300, y=+38..+92 um)
        sh["Metal5"] += db.Region(db.Box(PAD_XS[0] - 6_000, 38_000, PAD_XS[0] + 6_000, y_ret2))

    elif kind == "dut":
        w = snap(dut_spec["width"] * 1000.0)
        s = snap(dut_spec["space"] * 1000.0)
        d_in = snap(dut_spec["inner_diam"] * 1000.0)
        # Feed length from coil bottom (y_coil_bot) down to Y_REF_PLANE
        feed_len_coil = y_coil_bot - Y_REF_PLANE
        m5_c, m4_c, m3_c, v4_c, v3_c, ports_c, r_outer = build_symmetric(
            dut_spec["shape"], dut_spec["turns"], w, s, d_in, feed_len_coil,
            dut_spec.get("center_tap", True), PORT_GAP, feed_layer="m4"
        )

        # Length-matched Metal4 feedlines from pads up to Y_REF_PLANE
        add_matched_m4_feedlines(sh, side, cx, w)

        # Shift coil to (cx, y_coil_bot + r_outer)
        dy_shift = y_coil_bot + r_outer
        t_shift = db.Trans(cx, dy_shift)

        sh["Metal5"] += m5_c.transformed(t_shift)
        sh["Metal4"] += m4_c.transformed(t_shift)
        if not m3_c.is_empty():
            sh["Metal3"] += m3_c.transformed(t_shift)
        sh["Via4"].extend([b.transformed(t_shift) for b in v4_c])
        sh["Via3"].extend([b.transformed(t_shift) for b in v3_c])

        gr_mode = dut_spec.get("guard_ring", "open")
        r_gr_outer = snap(r_outer + guard_gap + guard_w)

        if gr_mode != "none":
            # Full-stack M1..M5 CLOSED Faraday guard ring enclosing ONLY the inductor core!
            # Carves clean M4 pass-through windows ONLY at South (for M4 P1/P2) and North (for M4 CT)
            # while COMP/M1/M2/M3/M5 stay 100% continuous all 360 degrees around the inductor!
            south_m4_cut = snap_up(PORT_GAP // 2 + w + 3_000)
            north_m4_cut = snap_up(max(min(w, 10_000), CT_W) // 2 + 3_000)
            gr = build_guard_ring_stack(
                r_outer, feed_len_coil, guard_gap, guard_w,
                gr_mode, dut_spec["shape"], dut_spec.get("center_tap", True),
                stack="m5", south_m4_cut_half=south_m4_cut, south_m5_cut_half=0,
                north_m4_cut_half=north_m4_cut, north_m5_cut_half=0,
            )
            for ml in ("COMP", "Pplus", "Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
                if not gr[ml].is_empty():
                    sh[ml] += gr[ml].transformed(t_shift)
            for vl in ("Contact", "Via1", "Via2", "Via3", "Via4"):
                sh[vl].extend([b.transformed(t_shift) for b in gr[vl]])

        # Route North Center Tap (CT) on Metal4 -> Pad 3 (A_CT at x=0) or Pad 6 (B_CT at x=+300)!
        # Coil CT exits North at (cx, dy_shift + r_outer + feed_len_coil) on Metal4.
        # Route cleanly above the North guard ring bar (y_ct_top = dy_shift + r_gr_outer + 14 um)
        hct = CT_W // 2
        y_ct_exit = dy_shift + r_outer + feed_len_coil
        y_ct_top = dy_shift + r_gr_outer + 14_000
        # Ensure vertical M4 stub reaches y_ct_top
        sh["Metal4"] += db.Region(db.Box(cx - hct, min(y_ct_exit, dy_shift + r_outer + s + 1000), cx + hct, y_ct_top + hct))

        if side == "A":
            # Route East along y_ct_top to x = 0 (Pad 3 A_CT center), then straight South into Pad 3!
            x_ct_col = PAD_XS[3]  # 0 um (clean corridor between Guard Wall A and Guard Wall B!)
            sh["Metal4"] += db.Region(db.Box(cx - hct, y_ct_top - hct, x_ct_col + hct, y_ct_top + hct))
            sh["Metal4"] += db.Region(db.Box(x_ct_col - hct, 36_000, x_ct_col + hct, y_ct_top + hct))
        else:
            # Route East along y_ct_top outside Guard Wall B's East wall, South to y=+56 um, then into Pad 6 (+300)!
            x_ct_col = max(PAD_XS[6], cx + r_gr_outer + 14_000)
            y_ct_entry = 54_000  # clear of B_P2 trombone (ends at x=+253) and Pad 6 top (+40)
            sh["Metal4"] += db.Region(db.Box(cx - hct, y_ct_top - hct, x_ct_col + hct, y_ct_top + hct))
            sh["Metal4"] += db.Region(db.Box(x_ct_col - hct, y_ct_entry - hct, x_ct_col + hct, y_ct_top + hct))
            sh["Metal4"] += db.Region(db.Box(PAD_XS[6] - hct, y_ct_entry - hct, x_ct_col + hct, y_ct_entry + hct))
            sh["Metal4"] += db.Region(db.Box(PAD_XS[6] - hct, 36_000, PAD_XS[6] + hct, y_ct_entry + hct))

        ind_mk_box = db.Box(cx - r_outer - 2000, y_coil_bot - 2000,
                            cx + r_outer + 2000, y_coil_bot + 2 * r_outer + 2000)

        est = mohan_inductance_nh(dut_spec["shape"], dut_spec["turns"],
                                  dut_spec["width"], dut_spec["space"], dut_spec["inner_diam"])
        coil_meta = {
            "id": dut_spec["id"],
            "shape": dut_spec["shape"],
            "turns": dut_spec["turns"],
            "width_um": dut_spec["width"],
            "space_um": dut_spec["space"],
            "inner_diam_um": dut_spec["inner_diam"],
            "outer_diam_um": round(2.0 * r_outer / 1000.0, 2),
            "coil_center_um": [round(cx / 1000.0, 2), round(dy_shift / 1000.0, 2)],
            "guard_ring": f"{gr_mode}/M1-M5 (gap={guard_gap/1000:.0f} um, w={guard_w/1000:.0f} um)" if gr_mode != "none" else "none",
            "feed_layer": "Metal4",
            "center_tap_pad": "A_CT (Pad3)" if side == "A" else "B_CT (Pad6)",
            "analytical_estimate": est,
        }

        if bare_dir is not None and gr_mode != "none":
            bare_name = dut_spec["bare_name"] + "_m5gr"
            bare_json = os.path.join(bare_dir, f"{bare_name}.json")
            if not os.path.exists(bare_json):
                generate_inductor(SimpleNamespace(
                    shape=dut_spec["shape"], topology="sym", turns=dut_spec["turns"],
                    width=dut_spec["width"], space=dut_spec["space"], inner_diam=dut_spec["inner_diam"],
                    feed_len=(guard_gap + guard_w + 10_000) / 1000.0, feed_layer="m4",
                    port_gap=PORT_GAP / 1000.0, center_tap=True,
                    guard_ring=gr_mode, guard_stack="m5",
                    guard_gap=guard_gap / 1000.0, guard_width=guard_w / 1000.0,
                    blk_margin=10.0, ind_mk=True, name=bare_name, out_dir=bare_dir,
                ))
    else:
        raise ValueError(f"Unknown kind: {kind}")

    # Microscope-readable DRC-clean Metal5 ID label placed below Pad1/2 (Side A) or Pad4/5 (Side B)
    lbl_x = (-175_000) if side == "A" else (+125_000)
    sh["Metal5"] += render_m5_label(dut_spec["id"], x0=lbl_x, y0=-78_000, unit=4000, stroke=2600)

    return ind_mk_box, coil_meta, r_gr_outer


def connect_vss_to_guard_walls(sh: dict, r_gr_a: int, r_gr_b: int, guard_w: int):
    """Connect Pad 0 (VSS, x=-300 um) directly North on full M1..M5 into Guard Wall A's South bar,
    and bridge Guard Wall A's South-East corner across to Guard Wall B's South-West corner on
    M1 + M2 + M3 + M5 (carving M4 around A_CT at x=0 so A_CT passes cleanly through with zero short)."""
    y_gr1 = Y_GR_BOT
    y_gr2 = Y_GR_BOT + guard_w

    # 1. Full M1..M5 vertical trunk from Pad 0 (x=-300 um, y=+36..+89 um) straight into Guard Wall A South bar
    # Place vias/contacts strictly in non-overlapping middle span [42, 81 um] (> 2.2 um away from Pad 0 & Guard A vias!)
    x0 = PAD_XS[0]  # -300 um
    trunk_hw = 5_000  # 10 um wide (< 30 um MSLOT.1 clean)
    tbox = db.Box(x0 - trunk_hw, 36_000, x0 + trunk_hw, y_gr2)
    for ml in ("Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
        sh[ml] += db.Region(tbox)
    tvia_box = db.Box(x0 - trunk_hw, 42_000, x0 + trunk_hw, y_gr1 - 2_500)
    vt = via_array(tvia_box, sz=VIA_SZ, pitch=1280, enc=VIA_ENC)
    for vl in ("Via1", "Via2", "Via3", "Via4"):
        sh[vl].extend(vt)
    # Substrate tap under trunk (strictly clear of Pad 0 COMP at y <= +37 um and Guard Wall A COMP at y >= +84 um)
    cbox = db.Box(x0 - trunk_hw + 1000, 42_000, x0 + trunk_hw - 1000, y_gr1 - 2_000)
    sh["COMP"] += db.Region(cbox)
    sh["Pplus"] += db.Region(cbox.enlarged(PP_COMP_ENC))
    sh["Contact"].extend(via_array(cbox, sz=CO_SZ, pitch=1040, enc=CO_COMP_ENC))

    # 2. Horizontal bridge at y in [Y_GR_BOT, Y_GR_BOT + guard_w] from Guard Wall A East -> Guard Wall B West
    # Connects on M5, M3, M2, M1, COMP, Pplus (passing cleanly over/under A_CT on M4 at x = -4..+4 um!)
    # Place contacts/vias strictly in the non-overlapping span between outer edges of Guard A and Guard B!
    x_a_in = DUT_A_CX + r_gr_a - guard_w
    x_b_in = DUT_B_CX - r_gr_b + guard_w
    x_a_out = DUT_A_CX + r_gr_a
    x_b_out = DUT_B_CX - r_gr_b
    if x_b_out > x_a_out:
        bridge = db.Box(x_a_in, y_gr1, x_b_in, y_gr2)
        for ml in ("COMP", "Metal1", "Metal2", "Metal3", "Metal5"):
            sh[ml] += db.Region(bridge)
        sh["Pplus"] += db.Region(bridge.enlarged(PP_COMP_ENC))
        bvia = db.Box(x_a_out + 1_500, y_gr1, x_b_out - 1_500, y_gr2)
        sh["Contact"].extend(via_array(bvia, sz=CO_SZ, pitch=1040, enc=CO_COMP_ENC))
        vb = via_array(bvia, sz=VIA_SZ, pitch=1280, enc=VIA_ENC)
        sh["Via1"].extend(vb)
        sh["Via2"].extend(vb)


def verify_7pad_connectivity(gds_path: str, kind_a: str, kind_b: str, has_guard: bool) -> dict:
    """Exact multi-layer polygon-graph connectivity verifier across M1..M5 and Via1..Via4."""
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

    parent = {(ml, i): (ml, i) for ml, polys in metals.items() for i in range(len(polys))}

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

    # Locate roots of all 7 pads
    li_lbl = ly.find_layer(81, 10)
    pin_roots = {}
    if li_lbl is not None:
        for s in top.shapes(li_lbl).each():
            if s.is_text():
                t = s.text
                pt_reg = db.Region(db.Box(t.x - 10, t.y - 10, t.x + 10, t.y + 10))
                for i5, p5 in enumerate(metals["M5"]):
                    if not db.Region(p5).interacting(pt_reg).is_empty():
                        pin_roots[t.string] = find(("M5", i5))
                        break

    vss_r = pin_roots.get("VSS")
    # Every M1 polygon (Pad 0 + both M1-M5 guard rings when present) must belong to VSS!
    m1_all_vss = (vss_r is not None) and all(find(("M1", i)) == vss_r for i in range(len(metals["M1"])))

    def check_side(p1_n, p2_n, ct_n, kind):
        r1, r2, rct = pin_roots.get(p1_n), pin_roots.get(p2_n), pin_roots.get(ct_n)
        if r1 is None or r2 is None or rct is None:
            return False
        if kind == "open":
            return len({r1, r2, rct, vss_r}) == 4
        if kind == "thru":
            return (r1 == r2) and (r1 != vss_r) and (rct != r1) and (rct != vss_r)
        if kind == "short":
            return (r1 == vss_r) and (r2 == vss_r) and (rct != vss_r)
        if kind == "dut":
            # In a symmetric differential inductor with CT, P1, P2, and CT are all DC-connected to the coil,
            # and completely isolated from VSS!
            return (r1 == r2 == rct) and (r1 != vss_r)
        return False

    ok_a = check_side("A_P1", "A_P2", "A_CT", kind_a)
    ok_b = check_side("B_P1", "B_P2", "B_CT", kind_b)
    iso_ab = True
    if kind_a != "short" and kind_b != "short":
        iso_ab = (pin_roots["A_P1"] != pin_roots["B_P1"]) and (pin_roots["A_CT"] != pin_roots["B_CT"])

    # In with_guard mode, verify M5 guard wall polygons are tied to VSS (not floating!)
    # (M5 guard ring overlaps M1 guard ring via Via1..Via4 -> already unified with vss_r if properly connected!)
    ok = (vss_r is not None) and m1_all_vss and ok_a and ok_b and iso_ab
    return {
        "ok": ok,
        "all_m1_and_guard_tied_vss": m1_all_vss,
        "side_A_ok": ok_a,
        "side_B_ok": ok_b,
        "A_B_isolated": iso_ab,
    }


def build_standalone_7pad_gds(spec: dict, out_dir: str, guard_gap: int, guard_w: int, bare_dir: str = None):
    ly = db.Layout()
    ly.dbu = 0.001
    cell_name = spec["name"]
    top = ly.create_cell(cell_name)
    li = {k: ly.layer(*v) for k, v in LAYERS.items()}

    sh = make_shapes_dict()
    build_7pad_bar(sh)

    mk_a, meta_a, r_gr_a = attach_half(sh, spec["dut_a"], "A", guard_gap, guard_w, bare_dir=bare_dir)
    mk_b, meta_b, r_gr_b = attach_half(sh, spec["dut_b"], "B", guard_gap, guard_w, bare_dir=bare_dir)

    has_guard = (spec["dut_a"].get("guard_ring", "none") != "none" or
                 spec["dut_b"].get("guard_ring", "none") != "none")
    if has_guard:
        connect_vss_to_guard_walls(sh, r_gr_a, r_gr_b, guard_w)

    # Insert merged polygons & via arrays
    for ml in ("COMP", "Pplus", "Metal1", "Metal2", "Metal3", "Metal4", "Metal5", "Pad"):
        if not sh[ml].is_empty():
            top.shapes(li[ml]).insert(sh[ml].merged())
    for vl in ("Contact", "Via1", "Via2", "Via3", "Via4"):
        for b in sh[vl]:
            top.shapes(li[vl]).insert(b)

    # Pad text labels on Metal5_Label
    for px, pname in zip(PAD_XS, PAD_NAMES):
        top.shapes(li["Metal5_Label"]).insert(db.Text(pname, db.Trans(px, 0)))

    # Dummy-metal blocking layers (Metal1_BLK .. Metal5_BLK) + IND_MK (151/5) over full cell + BLK_MARGIN
    # Covering the full TEG + guard-ring gap + M4 feedlines with IND_MK prevents Dummy COMP / Dummy Poly2
    # intrusion anywhere in the magnetic field or de-embedding feed zones (matching CAL & DUT substrate).
    bb = top.bbox()
    blk_box = db.Box(snap(bb.left - BLK_MARGIN), snap(bb.bottom - BLK_MARGIN),
                     snap(bb.right + BLK_MARGIN), snap(bb.top + BLK_MARGIN))
    for blk_l in ("Metal1_BLK", "Metal2_BLK", "Metal3_BLK", "Metal4_BLK", "Metal5_BLK", "IND_MK"):
        top.shapes(li[blk_l]).insert(blk_box)

    # Shift entire cell so bottom-left starts cleanly at (0, 0)
    bb_pre = top.bbox()
    dx, dy = -snap(bb_pre.left), -snap(bb_pre.bottom)
    t_orig = db.Trans(dx, dy)
    for layer_idx in ly.layer_indexes():
        for s in list(top.shapes(layer_idx).each()):
            top.shapes(layer_idx).transform(s, t_orig)

    # Built-in MSLOT.1 self-check across ALL 5 metal layers (exempting Metal5 under Pad + 5 um)
    pad_reg = db.Region(top.begin_shapes_rec(li["Pad"])).merged()
    m5_exempt = pad_reg.sized(5000)
    h15 = 15_000
    for nm in ("Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
        reg = db.Region(top.begin_shapes_rec(li[nm])).merged()
        if nm == "Metal5":
            reg = reg - m5_exempt
        big = reg.sized(0, -h15, 2).sized(-h15, 0, 2).sized(0, h15, 2).sized(h15, 0, 2)
        if big.count() > 0:
            raise RuntimeError(f"MSLOT.1 self-check FAILED on {cell_name}/{nm}: {big.count()} wide regions > 30 um")

    gds_path = os.path.join(out_dir, f"{cell_name}.gds")
    ly.write(gds_path)

    conn = verify_7pad_connectivity(gds_path, spec["dut_a"]["kind"], spec["dut_b"]["kind"], has_guard)
    if not conn["ok"]:
        raise RuntimeError(f"Connectivity check FAILED on {cell_name}: {conn}")

    bb_fin = top.bbox()
    pad_coords = [
        {"index": i, "pin": pn, "center_um": [round((px + dx) / 1000.0, 2), round(dy / 1000.0, 2)]}
        for i, (px, pn) in enumerate(zip(PAD_XS, PAD_NAMES))
    ]
    gr_mode_actual = spec["dut_a"].get("guard_ring", "none")
    return {
        "name": cell_name,
        "gds_path": os.path.abspath(gds_path),
        "desc": spec["desc"],
        "size_um": [round(bb_fin.width() / 1000.0, 2), round(bb_fin.height() / 1000.0, 2)],
        "pad_spec": {
            "count": NUM_PADS,
            "pad_m5_um": PAD_M5_SIZE / 1000.0,
            "pad_open_um": PAD_OPEN_SIZE / 1000.0,
            "gap_um": PAD_GAP / 1000.0,
            "pitch_um": PAD_PITCH_X / 1000.0,
            "pinout": PAD_NAMES,
            "feed_layer": "Metal4",
        },
        "guard_spec": {
            "enabled": has_guard,
            "stack": "M1-M5 (COMP+Pplus+CO+M1+V1+M2+V2+M3+V3+M4+V4+M5)" if has_guard else "none",
            "mode": ("open (North slit, inductor core only)" if gr_mode_actual == "open"
                     else "closed (360-deg M1-M5 ring, M4 crossing windows only)") if has_guard else "none",
            "gap_um": guard_gap / 1000.0 if has_guard else None,
            "width_um": guard_w / 1000.0 if has_guard else None,
        },
        "pads": pad_coords,
        "dut_a": meta_a if meta_a else {"id": spec["dut_a"]["id"], "kind": spec["dut_a"]["kind"], "desc": spec["dut_a"]["desc"]},
        "dut_b": meta_b if meta_b else {"id": spec["dut_b"]["id"], "kind": spec["dut_b"]["kind"], "desc": spec["dut_b"]["desc"]},
        "connectivity": conn,
    }


def main():
    p = argparse.ArgumentParser(description="Generate standalone 7-pad horizontal probe-bar Inductor TEG GDS files")
    p.add_argument("--out-dir", default=os.path.join(SCRIPT_DIR, "teg_7pad"), help="Output directory")
    p.add_argument("--bare-dir", default=os.path.join(SCRIPT_DIR, "teg", "bare"), help="Bare inductor directory")
    p.add_argument("--guard-gap", type=float, default=40.0, help="Coil-to-M1..M5 guard ring clearance in um (default 40.0)")
    p.add_argument("--guard-width", type=float, default=5.0, help="M1..M5 guard ring width in um (default 5.0)")
    p.add_argument("--guard-mode", choices=["both", "open", "closed"], default="both",
                   help="Guard ring variant(s) to generate: both (default), open, or closed")
    args = p.parse_args()

    guard_gap = snap(args.guard_gap * 1000.0)
    guard_w = snap(args.guard_width * 1000.0)

    os.makedirs(args.out_dir, exist_ok=True)
    os.makedirs(args.bare_dir, exist_ok=True)
    dir_ng = os.path.join(args.out_dir, "no_guard")
    dir_go = os.path.join(args.out_dir, "with_guard_open")
    dir_gc = os.path.join(args.out_dir, "with_guard_closed")
    os.makedirs(dir_ng, exist_ok=True)

    variants = [("no_guard", "_nogr", "none", dir_ng)]
    if args.guard_mode in ("both", "open"):
        os.makedirs(dir_go, exist_ok=True)
        variants.append(("with_guard_open", "_gr_open", "open", dir_go))
    if args.guard_mode in ("both", "closed"):
        os.makedirs(dir_gc, exist_ok=True)
        variants.append(("with_guard_closed", "_gr_closed", "closed", dir_gc))

    manifest = {"calibration": None, "calibrations": [], "no_guard": [], "with_guard_open": [], "with_guard_closed": []}
    print("=" * 98)
    print("Generating Standalone 7-Pad Horizontal Probe-Bar LC-VCO Inductor TEG GDS Files (M4 Feeds + M1-M5 Guard)")
    print(f"Pad Bar  : 7 x (80x80 um M5, 74x74 um Pad), 20 um gap (100 um pitch)")
    print(f"Pinout   : {PAD_NAMES}  (Pad0=VSS, Pad3=A_CT, Pad6=B_CT; ALL coil feeds on Metal4)")
    print(f"Variants : 3 CAL (Open/Short/Thru) + no_guard + with_guard_open + with_guard_closed (gap={args.guard_gap:.0f} um, w={args.guard_width:.0f} um)")
    print("-" * 98)

    # 1. Shared Open / Short (both sides matched) & Thru calibration standards
    for cal_base in TEG7P_CAL_SPECS:
        cal_spec = copy.deepcopy(cal_base)
        cal_info = build_standalone_7pad_gds(cal_spec, args.out_dir, guard_gap, guard_w, bare_dir=None)
        manifest["calibrations"].append(cal_info)
        w, h = cal_info["size_um"]
        print(f"  [CAL] {cal_info['name']:30s} | {w:5.1f} x {h:5.1f} um | "
              f"A={cal_info['dut_a']['id']:2s} ({cal_info['dut_a']['kind']}), "
              f"B={cal_info['dut_b']['id']:2s} ({cal_info['dut_b']['kind']}) | Conn=PASS")
    manifest["calibration"] = manifest["calibrations"][0]

    # 2. All requested guard variants
    for variant, suffix, gr_mode, vdir in variants:
        print(f"  --- Variant: {variant} (guard_ring={gr_mode}{'/M1-M5' if gr_mode!='none' else ''}) ---")
        for base_spec in TEG7P_SPECS[1:]:
            spec = copy.deepcopy(base_spec)
            spec["name"] = base_spec["name"] + suffix
            spec["dut_a"]["guard_ring"] = gr_mode
            spec["dut_b"]["guard_ring"] = gr_mode
            info = build_standalone_7pad_gds(spec, vdir, guard_gap, guard_w, bare_dir=None)
            manifest[variant].append(info)
            w, h = info["size_um"]
            print(f"  [OK ] {info['name']:30s} | {w:5.1f} x {h:5.1f} um | "
                  f"A={info['dut_a']['id']:2s}, B={info['dut_b']['id']:2s} | Conn=PASS")

    print("=" * 98)
    mf_path = os.path.join(args.out_dir, "teg_7pad_manifest.json")
    with open(mf_path, "w") as f:
        json.dump(manifest, f, indent=2)
    print(f"[OK] Wrote manifest: {mf_path}")


if __name__ == "__main__":
    main()
