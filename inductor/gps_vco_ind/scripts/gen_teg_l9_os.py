#!/usr/bin/env python3
"""7-pad TEG with gps_vco_ind (L9) and its own Open / Short de-embedding standards on one bar.

Purpose: measure how well a GF180MCU inductor matches its design (EM) values. With only one
7-pad bar available, the centre taps are not brought out (2-port differential measurement with
CT open needs no CT pad) and the freed pads carry Open and Short standards, measured on the
same bar with the same 7-pin probe (port switching).

Pads (100 um pitch, 80 um M5, 74 um opening; same bar as teg_7pad/):
  [Pad0: VSS, Pad1: L9_P1, Pad2: L9_P2, Pad3: OPEN_P1, Pad4: OPEN_P2, Pad5: SHORT_P1, Pad6: SHORT_P2]

De-embedding requirements built in:
  * The pad + M4 feed from each pad pair up to the reference plane is the SAME shape for all three
    pairs (a pure translation by 200 um / 400 um), mirror-symmetric inside each pair, so P1/P2 match.
  * Reference plane at y = Y_REF_PLANE (+68 um above the pad centres), the same as teg_7pad/.
  * A continuous M1..M5 VSS bus at the guard-ring south bar height (y = 84..89 um) runs from the
    L9 guard to the Short, so all three structures see the same ground bar 14 um above the plane.
  * Short: P1 and P2 bridged on M4 at the reference plane and tied to the VSS bus by a 28 um wide
    Metal5 strap. Its return to Pad0 is common to both ports, so it cancels in the differential
    (P1-P2) de-embedded impedance.
  * Open: feeds end at the reference plane.
  * L9: identical coil + open M1..M5 guard as in gps_vco_ind / teg7p_pair5 (CT stub left open).
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
IND_DIR = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, IND_DIR)

import klayout.db as db
from gen_inductor import (VIA_SZ, VIA_ENC, CO_SZ, CO_COMP_ENC, PP_COMP_ENC, snap, snap_up, via_array,
                          build_symmetric, build_guard_ring_stack, mohan_inductance_nh)
from gen_teg import LAYERS, render_m5_label, make_shapes_dict
import gen_teg_7pad as t7

PAD_XS = t7.PAD_XS                       # [-300 .. +300] um
PAD_NAMES = ["VSS", "L9_P1", "L9_P2", "OPEN_P1", "OPEN_P2", "SHORT_P1", "SHORT_P2"]
PAIR_CX = {"L9": -150_000, "OPEN": +50_000, "SHORT": +250_000}   # centre between the two pads of each pair
W_PORT = 14_000                          # coil terminal width (= winding width)
FEED_W = t7.FEED_W                       # 10 um M4 feed
PORT_GAP = t7.PORT_GAP                   # 6 um between P1 and P2 at the reference plane
Y_REF = t7.Y_REF_PLANE                   # +68 um
Y_GR_BOT = t7.Y_GR_BOT                   # +84 um
GUARD_GAP, GUARD_W = 40_000, 5_000
Y_PAD_TOP = 36_000                       # into the 12 um M4 launch pad (y = 26..38 um)
Y_MID = 56_000                           # horizontal feed track (y = 51..61 um)


def add_feed(sh, pc):
    """Mirror-symmetric M4 feed from the two pads of a pair (pc -/+ 50 um) to the reference plane."""
    hw = FEED_W // 2
    g = PORT_GAP // 2
    for sgn in (-1, +1):
        x_pad = pc + sgn * 50_000
        x_port = pc + sgn * (g + W_PORT // 2)                     # pc -/+ 10 um
        sh["Metal4"] += db.Region(db.Box(x_pad - hw, Y_PAD_TOP, x_pad + hw, Y_MID + hw))
        sh["Metal4"] += db.Region(db.Box(min(x_pad, x_port) - hw, Y_MID - hw, max(x_pad, x_port) + hw, Y_MID + hw))
        sh["Metal4"] += db.Region(db.Box(x_port - W_PORT // 2, Y_MID - hw, x_port + W_PORT // 2, Y_REF + 2_000))


def add_bus_stack(sh, box, via_box):
    """M1..M5 + substrate-tap bar (like the guard ring wall); vias only inside via_box."""
    for ml in ("COMP", "Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
        sh[ml] += db.Region(box)
    sh["Pplus"] += db.Region(box.enlarged(PP_COMP_ENC))
    sh["Contact"].extend(via_array(via_box, sz=CO_SZ, pitch=1040, enc=CO_COMP_ENC))
    vb = via_array(via_box, sz=VIA_SZ, pitch=1280, enc=VIA_ENC)
    for vl in ("Via1", "Via2", "Via3", "Via4"):
        sh[vl].extend(vb)


def build(out_dir):
    sh = make_shapes_dict()
    # 1. Pad bar
    t7.add_vss_pad_80(sh, PAD_XS[0], 0)
    for px in PAD_XS[1:]:
        t7.add_signal_pad_80_m4(sh, px, 0, launch_w=12_000)
    # 2. Identical feeds for the three pairs
    for pc in PAIR_CX.values():
        add_feed(sh, pc)

    # 3. L9: coil + open M1..M5 guard (same construction as gen_teg_7pad.attach_half + --shunt m4m3)
    cx = PAIR_CX["L9"]
    w, s, d_in = 14_000, 3_000, 160_000
    y_coil_bot = Y_GR_BOT + GUARD_W + GUARD_GAP
    feed_len = y_coil_bot - Y_REF
    m5_c, m4_c, m3_c, v4_c, v3_c, _, r_outer = build_symmetric("oct", 3, w, s, d_in, feed_len, True,
                                                                PORT_GAP, feed_layer="m4", shunt="m4m3")
    t = db.Trans(cx, y_coil_bot + r_outer)
    sh["Metal5"] += m5_c.transformed(t)
    sh["Metal4"] += m4_c.transformed(t)
    sh["Metal3"] += m3_c.transformed(t)
    sh["Via4"].extend([b.transformed(t) for b in v4_c])
    sh["Via3"].extend([b.transformed(t) for b in v3_c])
    gr = build_guard_ring_stack(r_outer, feed_len, GUARD_GAP, GUARD_W, "open", "oct", True, stack="m5",
                                south_m4_cut_half=snap_up(PORT_GAP // 2 + w + 3_000), south_m5_cut_half=0,
                                north_m4_cut_half=snap_up(max(min(w, 10_000), t7.CT_W) // 2 + 3_000),
                                north_m5_cut_half=0)
    for ml in ("COMP", "Pplus", "Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
        if not gr[ml].is_empty():
            sh[ml] += gr[ml].transformed(t)
    for vl in ("Contact", "Via1", "Via2", "Via3", "Via4"):
        sh[vl].extend([b.transformed(t) for b in gr[vl]])
    r_gr = snap(r_outer + GUARD_GAP + GUARD_W)

    # 4. VSS: Pad0 trunk up into the L9 guard south bar (as in gen_teg_7pad), then a bus to the Short
    x0, thw = PAD_XS[0], 5_000
    tbox = db.Box(x0 - thw, 36_000, x0 + thw, Y_GR_BOT + GUARD_W)
    for ml in ("Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
        sh[ml] += db.Region(tbox)
    vt = via_array(db.Box(x0 - thw, 42_000, x0 + thw, Y_GR_BOT - 2_500), sz=VIA_SZ, pitch=1280, enc=VIA_ENC)
    for vl in ("Via1", "Via2", "Via3", "Via4"):
        sh[vl].extend(vt)
    cbox = db.Box(x0 - thw + 1000, 42_000, x0 + thw - 1000, Y_GR_BOT - 2_000)
    sh["COMP"] += db.Region(cbox)
    sh["Pplus"] += db.Region(cbox.enlarged(PP_COMP_ENC))
    sh["Contact"].extend(via_array(cbox, sz=CO_SZ, pitch=1040, enc=CO_COMP_ENC))
    x_gr_in, x_gr_out = cx + r_gr - GUARD_W, cx + r_gr
    x_bus_end = PAIR_CX["SHORT"] + 40_000
    add_bus_stack(sh, db.Box(x_gr_in, Y_GR_BOT, x_bus_end, Y_GR_BOT + GUARD_W),
                  db.Box(x_gr_out + 1_500, Y_GR_BOT, x_bus_end - 1_500, Y_GR_BOT + GUARD_W))

    # 5. Short: bridge P1-P2 on M4 at the plane, Via4 up to an M5 strap into the VSS bus
    pc = PAIR_CX["SHORT"]
    xh = PORT_GAP // 2 + W_PORT                                    # 17 um
    sh["Metal4"] += db.Region(db.Box(pc - xh, Y_REF - 2_000, pc + xh, Y_REF + 16_000))
    v4box = db.Box(pc - 13_000, Y_REF + 2_000, pc + 13_000, Y_REF + 14_000)
    sh["Via4"].extend(via_array(v4box, sz=VIA_SZ, pitch=800, enc=VIA_ENC))
    sh["Metal5"] += db.Region(db.Box(pc - 14_000, Y_REF, pc + 14_000, Y_GR_BOT + GUARD_W))

    # 6. Labels (M5 font has L, 9, O, P, S, H)
    for name, txt in (("L9", "L9"), ("OPEN", "OP"), ("SHORT", "SH")):
        sh["Metal5"] += render_m5_label(txt, x0=PAIR_CX[name] - 22_000, y0=-78_000, unit=4000, stroke=2600)

    # 7. Write (same finishing as gen_teg_7pad.build_standalone_7pad_gds)
    ly = db.Layout(); ly.dbu = 0.001
    name = "teg7p_L9_open_short_gr_open"
    top = ly.create_cell(name)
    li = {k: ly.layer(*v) for k, v in LAYERS.items()}
    for ml in ("COMP", "Pplus", "Metal1", "Metal2", "Metal3", "Metal4", "Metal5", "Pad"):
        if not sh[ml].is_empty():
            top.shapes(li[ml]).insert(sh[ml].merged())
    for vl in ("Contact", "Via1", "Via2", "Via3", "Via4"):
        for b in sh[vl]:
            top.shapes(li[vl]).insert(b)
    for px, pn in zip(PAD_XS, PAD_NAMES):
        top.shapes(li["Metal5_Label"]).insert(db.Text(pn, db.Trans(px, 0)))
    bb = top.bbox()
    m = t7.BLK_MARGIN
    blk = db.Box(snap(bb.left - m), snap(bb.bottom - m), snap(bb.right + m), snap(bb.top + m))
    for bl in ("Metal1_BLK", "Metal2_BLK", "Metal3_BLK", "Metal4_BLK", "Metal5_BLK", "IND_MK"):
        top.shapes(li[bl]).insert(blk)
    dx, dy = -blk.left, -blk.bottom
    for l in ly.layer_indexes():
        for s_ in list(top.shapes(l).each()):
            top.shapes(l).transform(s_, db.Trans(dx, dy))
    # MSLOT.1 self-check (no metal wider than 30 um in both directions, pads exempt on M5)
    pad_reg = db.Region(top.begin_shapes_rec(li["Pad"])).merged().sized(5000)
    h15 = 15_000
    for nm in ("Metal1", "Metal2", "Metal3", "Metal4", "Metal5"):
        reg = db.Region(top.begin_shapes_rec(li[nm])).merged()
        if nm == "Metal5":
            reg = reg - pad_reg
        big = reg.sized(0, -h15, 2).sized(-h15, 0, 2).sized(0, h15, 2).sized(h15, 0, 2)
        if big.count():
            raise RuntimeError(f"MSLOT.1 self-check failed on {nm}")
    os.makedirs(out_dir, exist_ok=True)
    gds = os.path.join(out_dir, name + ".gds")
    ly.write(gds)
    info = {
        "name": name, "gds_path": gds,
        "size_um": [round(top.bbox().width() / 1000, 2), round(top.bbox().height() / 1000, 2)],
        "pads": [{"index": i, "pin": pn, "center_um": [round((px + dx) / 1000, 2), round(dy / 1000, 2)]}
                 for i, (px, pn) in enumerate(zip(PAD_XS, PAD_NAMES))],
        "offset_um": [dx / 1000, dy / 1000],
        "ref_plane_y_um": (Y_REF + dy) / 1000,
        "pair_center_x_um": {k: (v + dx) / 1000 for k, v in PAIR_CX.items()},
        "L9": {"coil_center_um": [(cx + dx) / 1000, (y_coil_bot + r_outer + dy) / 1000],
               "outer_diam_um": 2 * r_outer / 1000, "guard": "open M1-M5, gap 40 um, w 5 um",
               "shunt": "m4m3", "center_tap": "stub only, not bonded (open)",
               "analytical_estimate": mohan_inductance_nh("oct", 3, 14.0, 3.0, 160.0)},
        "measurement": "2-port, ground = Pad0 (VSS). Ports on (L9_P1, L9_P2), (OPEN_P1, OPEN_P2), "
                       "(SHORT_P1, SHORT_P2). Open-Short de-embedding, evaluate the differential impedance.",
    }
    json.dump(info, open(os.path.join(out_dir, name + ".json"), "w"), indent=2)
    print(json.dumps({k: info[k] for k in ("name", "size_um", "ref_plane_y_um", "pair_center_x_um")}))
    return gds


if __name__ == "__main__":
    build(os.path.join(IND_DIR, "gps_vco_ind", "teg_l9_os"))
