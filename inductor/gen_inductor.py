#!/usr/bin/env python3
"""Parametric GF180MCU Planar Spiral Inductor Generator (LC-VCO & LNA ready).

Features:
  - Metal5 (30kA 3.0 um thick top metal, or 9kA/11kA compatible) spiral winding
  - Metal4 underpass + full-width Via4 arrays (V4.1/V4.2b/MT30.5 compliant)
  - Shapes: Octagonal (--shape oct) & Square (--shape sq), exact 5 nm grid / 45 deg
  - Topologies: Symmetric Differential (--topology sym, optional --center-tap)
                & Single-Ended (--topology single)
  - KLayout DRC (5LM + 30K & gf180mcuD) and MSLOT.1 (<= 30 um unslotted) compliant
  - P-substrate guard ring (COMP + Pplus + Contact + Metal1): open-loop default
    to suppress induced eddy currents (--guard-ring open|closed|none)
  - Full dummy-metal keepout layers Metal1_BLK .. Metal5_BLK + IND_MK marker
  - Outputs: <name>.gds + <name>.json (exact port/stackup metadata for OpenEMS)
"""
import argparse
import json
import math
import os
import sys

import klayout.db as db

# GF180MCU GDS Layer/Datatype map (verified from gf180mcuD/libs.tech/klayout/tech/gf180mcu.lyp)
LAYERS = {
    "COMP":        (22, 0),
    "Pplus":       (31, 0),
    "Contact":     (33, 0),
    "Metal1":      (34, 0),
    "Metal1_Label": (34, 10),
    "Via1":        (35, 0),
    "Metal2":      (36, 0),
    "Via2":        (38, 0),
    "Metal3":      (42, 0),
    "Via3":        (40, 0),
    "Metal4":      (46, 0),
    "Metal4_Label": (46, 10),
    "Via4":        (41, 0),
    "Metal5":      (81, 0),
    "Metal5_Label": (81, 10),
    "Metal1_BLK":  (34, 5),
    "Metal2_BLK":  (36, 5),
    "Metal3_BLK":  (42, 5),
    "Metal4_BLK":  (46, 5),
    "Metal5_BLK":  (81, 5),
    "IND_MK":      (151, 5),
}

# GF180MCU design rules (in nm, dbu = 1 nm, grid = 5 nm)
GRID = 5
M5_MIN_W = 2200        # MT30.1b (>= 2.2 um for >1000 um edge, also >= 1.8 um MT30.1a)
M5_MIN_S = 2000        # >= 1.8 um MT30.2/3/4 with margin
M5_MAX_W_UNSLOTTED = 28000  # < 30.0 um MSLOT.1 (margin for corners/jog junctions)
VIA_SZ = 260           # V4.1 / V3.1 exact 0.26 um
VIA_PITCH = 640        # 0.26 + 0.38 >= 0.36 um (V4.2b for >= 4x4 arrays)
VIA_ENC = 400          # >= 0.12 um (MT30.5) and >= 0.25 um (MT30.6)
CO_SZ = 220            # CO.1 exact 0.22 um
CO_PITCH = 520         # 0.22 + 0.30 >= 0.28 um (CO.2b for >= 4x4 arrays)
CO_COMP_ENC = 200      # >= 0.07 um (CO.4)
CO_M1_ENC = 200        # >= 0.06 um (CO.6a)
PP_COMP_ENC = 200      # >= 0.16 um (PP.5dii)

SQRT2 = math.sqrt(2.0)


def snap(val_nm: float) -> int:
    return int(round(val_nm / GRID)) * GRID


def snap_up(val_nm: float) -> int:
    return int(math.ceil(val_nm / GRID)) * GRID


def snap_dn(val_nm: float) -> int:
    return int(math.floor(val_nm / GRID)) * GRID


def oct_half_flat(r: int, mode: str = "round") -> int:
    """Half-length of cardinal flat edge for regular octagon of apothem r.
    Every vertex (+-a, +-r), (+-r, +-a) is on 5 nm grid AND every diagonal has exact |dx| == |dy|."""
    val = r * (SQRT2 - 1.0)
    if mode == "up":
        return snap_up(val)
    if mode == "down":
        return snap_dn(val)
    return snap(val)


def ring_poly(r_in: int, r_out: int, shape: str) -> db.Region:
    """Closed regular octagon or square ring of inner apothem r_in and outer apothem r_out."""
    if shape == "sq":
        outer = db.Polygon(db.Box(-r_out, -r_out, r_out, r_out))
        inner = db.Polygon(db.Box(-r_in, -r_in, r_in, r_in))
        return db.Region(outer) - db.Region(inner)
    ao = oct_half_flat(r_out, "up")
    ai = oct_half_flat(r_in, "down")
    pts_o = [
        db.Point(ao, -r_out), db.Point(r_out, -ao),
        db.Point(r_out, ao),  db.Point(ao, r_out),
        db.Point(-ao, r_out), db.Point(-r_out, ao),
        db.Point(-r_out, -ao), db.Point(-ao, -r_out),
    ]
    pts_i = [
        db.Point(ai, -r_in), db.Point(r_in, -ai),
        db.Point(r_in, ai),  db.Point(ai, r_in),
        db.Point(-ai, r_in), db.Point(-r_in, ai),
        db.Point(-r_in, -ai), db.Point(-ai, -r_in),
    ]
    return db.Region(db.Polygon(pts_o)) - db.Region(db.Polygon(pts_i))


def thick_45_jog(x1: int, y1: int, x2: int, y2: int, w: int) -> db.Polygon:
    """Exact 5nm-grid, exact-45-degree chamfered transition bar connecting horizontal trace
    at (x1, y1) to horizontal trace at (x2, y2), where |x2 - x1| == |y2 - y1|.
    Width perpendicular to both horizontal ends and the 45-deg segment is >= w."""
    dx = x2 - x1
    dy = y2 - y1
    assert abs(dx) == abs(dy) and dx != 0, f"Expected exact 45-deg jog, got dx={dx}, dy={dy}"
    hw = w // 2
    # Offset along horizontal so 45-deg perpendicular width is >= w: d = ceil(hw * (sqrt(2) - 1))
    d = snap_up(hw * (SQRT2 - 1.0))
    # Build polygon by normalizing x1 < x2
    if x1 > x2:
        x1, y1, x2, y2 = x2, y2, x1, y1
    if y2 < y1:
        # Descending left-to-right: top-left (x1, y1+hw) -> (x1+d, y1+hw) -> (x2+d, y2+hw)? Wait:
        # Exact mitered vertices of a horizontal -> -45deg -> horizontal polyline of width w:
        # Top edge: (x1 - ext, y1+hw) -> (x1 + d, y1+hw) -> (x2 + d, y2+hw) -> (x2 + ext, y2+hw)
        # Bot edge: (x2 + ext, y2-hw) -> (x2 - d, y2-hw) -> (x1 - d, y1-hw) -> (x1 - ext, y1-hw)
        # Verify diagonal dx == dy: (x2+d)-(x1+d) = x2-x1 = -(y2-y1) -> EXACT 45 deg!
        # Verify perp width between top line (x+y = x1+d+y1+hw) and bot line (x+y = x1-d+y1-hw):
        # delta(x+y) = 2*(d+hw) = w*sqrt(2) -> perp = w! EXACT!
        ext = snap(d + 500)
        pts = [
            db.Point(x1 - ext, y1 + hw),
            db.Point(x1 + d,   y1 + hw),
            db.Point(x2 + d,   y2 + hw),
            db.Point(x2 + ext, y2 + hw),
            db.Point(x2 + ext, y2 - hw),
            db.Point(x2 - d,   y2 - hw),
            db.Point(x1 - d,   y1 - hw),
            db.Point(x1 - ext, y1 - hw),
        ]
    else:
        # Ascending left-to-right (y2 > y1):
        # Top edge: (x1-ext, y1+hw) -> (x1-d, y1+hw) -> (x2-d, y2+hw) -> (x2+ext, y2+hw)
        # Bot edge: (x2+ext, y2-hw) -> (x2+d, y2-hw) -> (x1+d, y1-hw) -> (x1-ext, y1-hw)
        ext = snap(d + 500)
        pts = [
            db.Point(x1 - ext, y1 + hw),
            db.Point(x1 - d,   y1 + hw),
            db.Point(x2 - d,   y2 + hw),
            db.Point(x2 + ext, y2 + hw),
            db.Point(x2 + ext, y2 - hw),
            db.Point(x2 + d,   y2 - hw),
            db.Point(x1 + d,   y1 - hw),
            db.Point(x1 - ext, y1 - hw),
        ]
    return db.Polygon(pts)


def via_array(box: db.Box, sz: int = VIA_SZ, pitch: int = VIA_PITCH, enc: int = VIA_ENC) -> list:
    """Fill a bounding box with a centered DRC-clean via/contact array."""
    x1, y1, x2, y2 = box.left + enc, box.bottom + enc, box.right - enc, box.top - enc
    if x2 - x1 < sz or y2 - y1 < sz:
        return []
    nx = 1 + (x2 - x1 - sz) // pitch
    ny = 1 + (y2 - y1 - sz) // pitch
    span_x = (nx - 1) * pitch + sz
    span_y = (ny - 1) * pitch + sz
    ox = snap((box.left + box.right - span_x) / 2.0)
    oy = snap((box.bottom + box.top - span_y) / 2.0)
    vias = []
    for ix in range(nx):
        vx = ox + ix * pitch
        for iy in range(ny):
            vy = oy + iy * pitch
            vias.append(db.Box(vx, vy, vx + sz, vy + sz))
    return vias


def mohan_inductance_nh(shape: str, n: float, w_um: float, s_um: float, d_in_um: float) -> dict:
    """Mohan et al. (IEEE JSSC 1999) modified Wheeler & current-sheet analytical estimate."""
    d_out_um = d_in_um + 2.0 * n * w_um + 2.0 * max(0.0, n - 1.0) * s_um
    d_avg = 0.5 * (d_in_um + d_out_um)
    rho = (d_out_um - d_in_um) / (d_out_um + d_in_um)
    if shape == "oct":
        c1, c2, c3, c4 = 1.07, 2.29, 0.0, 0.19
        perim_factor = 8.0 * (SQRT2 - 1.0)  # 3.3137 * d_avg
    else:
        c1, c2, c3, c4 = 1.27, 2.07, 0.18, 0.13
        perim_factor = 4.0
    mu0 = 4.0 * math.pi * 1e-7
    L_h = 0.5 * mu0 * (n ** 2) * (d_avg * 1e-6) * c1 * (math.log(c2 / max(rho, 1e-3)) + c3 * rho + c4 * (rho ** 2))
    total_len_um = n * perim_factor * d_avg
    # Sheet resistance estimates: 30kA (3.0 um) ~ 11 mOhm/sq, 9kA (1.0 um) ~ 40 mOhm/sq
    r_dc_30k = 0.011 * (total_len_um / w_um)
    r_dc_9k = 0.040 * (total_len_um / w_um)
    return {
        "L_mohan_nH": round(L_h * 1e9, 3),
        "d_in_um": round(d_in_um, 2),
        "d_out_um": round(d_out_um, 2),
        "d_avg_um": round(d_avg, 2),
        "fill_ratio": round(rho, 3),
        "total_len_um": round(total_len_um, 1),
        "Rdc_est_30k_ohm": round(r_dc_30k, 3),
        "Rdc_est_9k_ohm": round(r_dc_9k, 3),
    }


def build_symmetric(shape: str, turns: int, w: int, s: int, d_in: int, feed_len: int,
                    center_tap: bool, port_gap: int, feed_layer: str = "m5", shunt: str = "none"):
    """Build symmetric differential planar spiral (Danesh/Long interleaved crossovers).
    feed_layer='m5' keeps P1/P2/CT exiting on Metal5; feed_layer='m4' transitions P1/P2/CT
    onto Metal4 right outside the coil so feeds pass cleanly under an M5 guard ring."""
    assert turns >= 2, "Symmetric differential topology requires turns >= 2"
    pitch = w + s
    hw = w // 2
    d_miter = snap_up(hw * (SQRT2 - 1.0))

    # Crossover geometry along x = 0:
    # 45-deg jog spans x in [-hx, +hx] where hx = pitch/2 (so dx = dy = pitch!)
    # Make sure pitch is an even multiple of GRID so hx = pitch // 2 is on GRID.
    assert pitch % (2 * GRID) == 0, "W + S must be a multiple of 0.01 um"
    hx = pitch // 2
    # Exact clearance so stopped Metal5 end at +-x_m5_gap clears the 45-deg Metal5 jog by >= S + 0.4 um
    # At y = rc(k) - hw, diagonal edge is at x = -hx + d_miter + hw? Wait:
    # In thick_45_jog descending (-hx, y_hi) -> (+hx, y_lo):
    # Top edge goes through (-hx + d_miter, y_hi + hw) to (+hx + d_miter, y_lo + hw)
    # Closest point on stopped right-side Metal5 of y_hi is (+x_gap, y_hi - hw).
    # Distance to top diagonal edge x + y = (-hx + d_miter) + (y_hi + hw):
    #   (x_gap + (y_hi - hw) - (-hx + d_miter + y_hi + hw)) / sqrt(2)
    #   = (x_gap + hx - d_miter - 2*hw) / sqrt(2) >= S + 500 nm
    x_m5_gap = snap_up(d_miter + 2 * hw - hx + SQRT2 * (s + 500))
    x_m5_gap = max(x_m5_gap, snap_up(hx + d_miter + s + 500))
    via_pad_len = max(w, 4000)  # at least 4 um long for generous Via4 array
    x_via_out = x_m5_gap + via_pad_len

    # Verify flat edge of innermost turn is wide enough to host the crossover + Via4 pads
    r_in_0 = d_in // 2
    flat_0 = r_in_0 if shape == "sq" else oct_half_flat(r_in_0, "down")
    if x_via_out + 1000 > flat_0:
        min_din = int(math.ceil(2.0 * (x_via_out + 1000) / (1.0 if shape == "sq" else (SQRT2 - 1.0)) / 1000.0))
        raise ValueError(
            f"Inner diameter d_in={d_in/1000:.1f} um is too small for {shape} symmetric crossover "
            f"(need flat_0 >= {(x_via_out+1000)/1000:.1f} um -> d_in >= {min_din} um)."
        )

    m5 = db.Region()
    m4 = db.Region()
    m3 = db.Region()
    v4_boxes = []
    v3_boxes = []
    rings = db.Region()      # winding only (for the optional lower-metal shunt)
    flat_boxes = []          # axis-aligned flat sections of every turn (via sites of the shunt)

    # 1. Build each turn ring and carve north/south crossover openings
    r_outer_max = r_in_0 + (turns - 1) * pitch + w
    for k in range(turns):
        ri = r_in_0 + k * pitch
        ro = ri + w
        ring = ring_poly(ri, ro, shape)
        # Carve north and south windows where crossovers or ports occur
        # Port opening on outermost turn (k == turns - 1) at South
        if k == turns - 1:
            g_p = port_gap // 2
            ring -= db.Region(db.Box(-g_p, -ro - 1000, g_p, -ri + 1000))
        # Crossover windows between turn k and turn k-1:
        # step idx = (turns - 1) - k: even -> North, odd -> South
        # Turn k participates in:
        #   - step idx_in  = (turns - 1) - k       (if k > 0): connects k -> k-1
        #   - step idx_out = (turns - 1) - (k + 1) (if k < turns - 1): connects k+1 -> k
        cut_north = False
        cut_south = False
        if k > 0:
            if ((turns - 1) - k) % 2 == 0:
                cut_north = True
            else:
                cut_south = True
        if k < turns - 1:
            if ((turns - 1) - (k + 1)) % 2 == 0:
                cut_north = True
            else:
                cut_south = True

        # Carve the central region [-x_m5_gap, +x_m5_gap] wherever a crossover exists
        if cut_north:
            ring -= db.Region(db.Box(-x_m5_gap, ri - 1000, x_m5_gap, ro + 1000))
        if cut_south:
            ring -= db.Region(db.Box(-x_m5_gap, -ro - 1000, x_m5_gap, -ri + 1000))
        m5 += ring
        rings += ring
        a_f = ri if shape == "sq" else oct_half_flat(ri, "down")
        flat_boxes += [db.Box(-a_f, ri, a_f, ro), db.Box(-a_f, -ro, a_f, -ri),
                       db.Box(ri, -a_f, ro, a_f), db.Box(-ro, -a_f, -ri, a_f)]

    # 2. Insert alternating North/South symmetric crossovers (Metal5 overpass + Metal4 underpass + Via4 arrays)
    north_has_m4 = False
    south_has_m4 = False
    for step in range(turns - 1):
        k_out = turns - 1 - step
        k_in = k_out - 1
        rc_out = r_in_0 + k_out * pitch + hw
        rc_in = r_in_0 + k_in * pitch + hw
        is_north = (step % 2 == 0)
        sgn = 1 if is_north else -1
        y_out = sgn * rc_out
        y_in = sgn * rc_in
        if is_north:
            north_has_m4 = True
        else:
            south_has_m4 = True

        # Keep the Metal5 overpass on the same side (Left k_out -> Right k_in) at every crossover.
        # The crossovers already alternate North/South, so each half of the winding enters them from
        # alternating sides; a constant assignment therefore gives the Metal4 underpasses to the P1 and P2
        # halves in turn (exact electrical balance). Alternating left_over as well (the 2026-11-29 code)
        # cancelled out and put every Metal4 underpass in the P2 half (see VERIFY_20261212.md, section 3).
        left_over = True
        if left_over:
            # Metal5 overpass: Left(k_out) -> Right(k_in)
            m5 += db.Region(thick_45_jog(-hx, y_out, hx, y_in, w))
            m5 += db.Region(db.Box(-x_m5_gap - 500, y_out - hw, -hx, y_out + hw))
            m5 += db.Region(db.Box(hx, y_in - hw, x_m5_gap + 500, y_in + hw))
            # Metal4 underpass: Right(k_out) -> Left(k_in)
            m4 += db.Region(thick_45_jog(hx, y_out, -hx, y_in, w))
            m4 += db.Region(db.Box(hx, y_out - hw, x_via_out, y_out + hw))
            m4 += db.Region(db.Box(-x_via_out, y_in - hw, -hx, y_in + hw))
            pad_r = db.Box(x_m5_gap, y_out - hw, x_via_out, y_out + hw)
            pad_l = db.Box(-x_via_out, y_in - hw, -x_m5_gap, y_in + hw)
            v4_boxes += via_array(pad_r) + via_array(pad_l)
        else:
            # Metal5 overpass: Right(k_out) -> Left(k_in)
            m5 += db.Region(thick_45_jog(hx, y_out, -hx, y_in, w))
            m5 += db.Region(db.Box(hx, y_out - hw, x_m5_gap + 500, y_out + hw))
            m5 += db.Region(db.Box(-x_m5_gap - 500, y_in - hw, -hx, y_in + hw))
            # Metal4 underpass: Left(k_out) -> Right(k_in)
            m4 += db.Region(thick_45_jog(-hx, y_out, hx, y_in, w))
            m4 += db.Region(db.Box(-x_via_out, y_out - hw, -hx, y_out + hw))
            m4 += db.Region(db.Box(hx, y_in - hw, x_via_out, y_in + hw))
            pad_l = db.Box(-x_via_out, y_out - hw, -x_m5_gap, y_out + hw)
            pad_r = db.Box(x_m5_gap, y_in - hw, x_via_out, y_in + hw)
            v4_boxes += via_array(pad_l) + via_array(pad_r)

    # 3. Port feed lines P1 (left) and P2 (right) exiting South on Metal5 or Metal4
    g_p = port_gap // 2
    y_port_end = -r_outer_max - feed_len
    if feed_layer == "m4":
        # Short Metal5 transition pad directly outside outer turn -> full-width Via4 -> Metal4 feed South
        pad_len = max(w, 8000)
        y_via_bot = -r_outer_max - pad_len
        p1_m5 = db.Box(-g_p - w, y_via_bot, -g_p, -r_outer_max + w)
        p2_m5 = db.Box(g_p, y_via_bot, g_p + w, -r_outer_max + w)
        m5 += db.Region(p1_m5) + db.Region(p2_m5)
        v4_p1 = db.Box(-g_p - w, y_via_bot, -g_p, -r_outer_max - 500)
        v4_p2 = db.Box(g_p, y_via_bot, g_p + w, -r_outer_max - 500)
        v4_boxes += via_array(v4_p1) + via_array(v4_p2)
        p1_m4 = db.Box(-g_p - w, y_port_end, -g_p, -r_outer_max - 500)
        p2_m4 = db.Box(g_p, y_port_end, g_p + w, -r_outer_max - 500)
        m4 += db.Region(p1_m4) + db.Region(p2_m4)
        ports = {
            "P1": {"layer": "Metal4", "box": [p1_m4.left, y_port_end, p1_m4.right, y_port_end + 2000]},
            "P2": {"layer": "Metal4", "box": [p2_m4.left, y_port_end, p2_m4.right, y_port_end + 2000]},
        }
    else:
        p1_box = db.Box(-g_p - w, y_port_end, -g_p, -r_outer_max + w)
        p2_box = db.Box(g_p, y_port_end, g_p + w, -r_outer_max + w)
        m5 += db.Region(p1_box) + db.Region(p2_box)
        ports = {
            "P1": {"layer": "Metal5", "box": [p1_box.left, y_port_end, p1_box.right, y_port_end + 2000]},
            "P2": {"layer": "Metal5", "box": [p2_box.left, y_port_end, p2_box.right, y_port_end + 2000]},
        }

    # 4. Optional Center Tap (CT) at x = 0 on the innermost solid closure bar, exiting North
    if center_tap:
        # Innermost closure is North if turns is odd, South if turns is even
        ct_on_north = (turns % 2 == 1)
        rc0 = r_in_0 + hw
        y_ct_start = rc0 if ct_on_north else -rc0
        w_ct = min(w, 10000)
        hw_ct = w_ct // 2
        y_ct_end = r_outer_max + feed_len
        ct_pad = db.Box(-hw_ct, y_ct_start - hw, hw_ct, y_ct_start + hw)
        # Drop to Metal4 (and Metal3 if crossing any Metal4 underpasses on North)
        v4_boxes += via_array(ct_pad)
        m4 += db.Region(ct_pad)
        if north_has_m4 or not ct_on_north:
            # Use Metal3 bridge to pass cleanly under ALL Metal4 crossovers, then rise to M4 (and M5 if feed_layer=='m5')
            v3_boxes += via_array(ct_pad)
            y_v3_top = r_outer_max + s + 1000 + max(w_ct, 8000)
            y_m3_top = min(y_ct_end, y_v3_top) if feed_layer == "m4" else y_ct_end
            m3 += db.Region(db.Box(-hw_ct, min(y_ct_start - hw, y_m3_top), hw_ct, y_m3_top))
            v3_pad = db.Box(-hw_ct, r_outer_max + s + 1000, hw_ct, y_m3_top)
            v3_boxes += via_array(v3_pad)
            outer_m4 = db.Box(-hw_ct, r_outer_max + s + 1000, hw_ct, y_ct_end)
            m4 += db.Region(outer_m4)
            if feed_layer == "m4":
                ports["CT"] = {"layer": "Metal4", "box": [-hw_ct, y_ct_end - 2000, hw_ct, y_ct_end]}
            else:
                v4_boxes += via_array(outer_m4)
                m5 += db.Region(outer_m4)
                ports["CT"] = {"layer": "Metal5", "box": [-hw_ct, y_ct_end - 2000, hw_ct, y_ct_end]}
        else:
            m4 += db.Region(db.Box(-hw_ct, y_ct_start - hw, hw_ct, y_ct_end))
            ports["CT"] = {"layer": "Metal4", "box": [-hw_ct, y_ct_end - 2000, hw_ct, y_ct_end]}

    # 5. Optional shunt of the winding with Metal4 (and Metal3) for the thin 11kA top metal.
    # The lower layers copy the Metal5 rings everywhere except a vertical strip around x = 0,
    # where the crossovers, the Metal4/Metal3 underpasses, the feeds and the CT bridge live.
    # Via4 (and Via3) arrays tie the layers together on the axis-aligned flats of every turn.
    if shunt != "none":
        xs = x_via_out + 2000
        big = r_outer_max + 2 * feed_len + 100000
        strip = db.Region(db.Box(-xs, -big, xs, big))
        sh = (rings - strip).merged()
        sh = sh - m4.sized(2000)
        # drop slivers narrower than 2 um (Metal4/Metal3 width rules, clean merges)
        sh = sh.sized(-1000).sized(1000).merged() & rings
        m4 += sh
        layers_v = [v4_boxes]
        if shunt == "m4m3":
            sh3 = (sh - m3.sized(2000)).sized(-1000).sized(1000).merged() & sh
            m3 += sh3
            layers_v.append(v3_boxes)
        else:
            sh3 = None
        for fb in flat_boxes:
            site = (db.Region(fb) & sh).merged()
            if sh3 is not None:
                site = site & sh3
            for poly in site.each():
                bb = poly.bbox()
                if db.Region(poly).area() != bb.area():
                    continue   # only fill clean rectangles
                arr = via_array(bb)
                for vl in layers_v:
                    vl += arr

    return m5.merged(), m4.merged(), m3.merged(), v4_boxes, v3_boxes, ports, r_outer_max


def build_single_ended(shape: str, turns: int, w: int, s: int, d_in: int, feed_len: int, port_gap: int):
    """Build true Archimedean single-ended planar spiral (octagonal or square) on Metal5
    with straight Metal4 underpass return to South port P2.
    Every turn steps inward cleanly along the South-East edge with exact spacing == s
    everywhere (zero parallel 45-deg jog overlaps, zero acute angles, exact 5 nm grid)."""
    assert turns >= 1, "Single-ended topology requires turns >= 1"
    pitch = w + s
    r_in_0 = d_in // 2
    r_outer_max = r_in_0 + (turns - 1) * pitch + w

    def ri(k: int) -> int:
        return r_in_0 + k * pitch

    def ro(k: int) -> int:
        return ri(k) + w

    def ao(k: int) -> int:
        return ro(k) if shape == "sq" else oct_half_flat(ro(k), "up")

    # Symmetric South port placement: P1 on West [-g_p - w, -g_p], P2 on East [+g_p, +g_p + w]
    g_p = port_gap // 2
    x_p1_right = -g_p
    x_p1_left = x_p1_right - w
    x_p2_left = g_p
    x_p2_right = x_p2_left + w

    # Validate minimum inner diameter so innermost SE transition & Via4 pad fit cleanly
    flat_0 = r_in_0 if shape == "sq" else oct_half_flat(r_in_0, "down")
    if turns == 1:
        if x_p2_right + 1000 > flat_0 or abs(x_p1_left) + 1000 > flat_0:
            need = max(x_p2_right, abs(x_p1_left)) + 1000
            min_din = int(math.ceil(2.0 * need / (1.0 if shape == "sq" else (SQRT2 - 1.0)) / 1000.0))
            raise ValueError(f"Inner diameter d_in={d_in/1000:.1f} um too small for 1-turn single spiral (need >= {min_din} um).")
    else:
        if shape == "oct" and (ao(0) + pitch + w > ro(0) - 500):
            min_din = int(math.ceil(2.0 * ((pitch + w + 500) / (2.0 - SQRT2) - w) / 1000.0))
            raise ValueError(f"Inner diameter d_in={d_in/1000:.1f} um too small for oct single spiral (need >= {min_din} um).")
        if ri(0) - pitch < w + s:
            min_din = int(math.ceil(2.0 * (2 * pitch) / 1000.0))
            raise ValueError(f"Inner diameter d_in={d_in/1000:.1f} um too small for inner Via4 pad (need >= {min_din} um).")
        if x_p2_right + 500 > ao(0) + pitch:
            raise ValueError(f"Inner diameter d_in={d_in/1000:.1f} um too small for P2 underpass pad.")

    m5 = db.Region()
    m4 = db.Region()
    m3 = db.Region()
    v4_boxes = []

    def se_bridge(k: int, x_left: int) -> db.Polygon:
        """Exact 45-deg (oct) or 90-deg (sq) horizontal bridge from turn k's SE leg
        into turn (k-1)'s South horizontal track y in [-ro(k-1), -ri(k-1)]."""
        y_bot = -ro(k - 1)
        y_top = -ri(k - 1)
        if shape == "sq":
            return db.Polygon(db.Box(x_left, y_bot, ro(k), y_top))
        x_bot = ao(k) + pitch
        x_top = ao(k) + pitch + w
        return db.Polygon([
            db.Point(x_left, y_bot),
            db.Point(x_bot, y_bot),
            db.Point(x_top, y_top),
            db.Point(x_left, y_top),
        ])

    if turns == 1:
        ring = ring_poly(ri(0), ro(0), shape)
        ring -= db.Region(db.Box(x_p1_right, -ro(0) - 1000, x_p2_left, -ri(0) + 1000))
        m5 += ring
        in_pad = db.Box(x_p2_left, -ro(0), x_p2_right, -ri(0))
    else:
        for k in range(turns - 1, -1, -1):
            ring = ring_poly(ri(k), ro(k), shape)
            if k == turns - 1:
                ring -= db.Region(db.Box(x_p1_right, -ro(k) - 1000, ro(k) + 1000, -ro(k - 1)))
            else:
                ring -= db.Region(db.Box(0, -ri(k), ro(k) + 1000, -ro(k - 1)))
            m5 += ring
            x_left = x_p2_left if k == 0 else 0
            m5 += db.Region(se_bridge(k, x_left))
        in_pad = db.Box(x_p2_left, -ro(-1), x_p2_right, -ri(-1))

    # P1 feed straight South on Metal5
    y_port_end = -r_outer_max - feed_len
    p1_box = db.Box(x_p1_left, y_port_end, x_p1_right, -r_outer_max + w)
    m5 += db.Region(p1_box)

    # P2 underpass: Via4 array at innermost end -> Metal4 straight South -> Via4 up to Metal5 outside
    v4_boxes += via_array(in_pad)
    y_p2_m5_top = -r_outer_max - s - 1000
    pad_len = max(w, 6000)
    if y_p2_m5_top - y_port_end >= pad_len + 4000:
        # Rise cleanly via Via4 right outside coil, leaving South port tip pure Metal5 (no M4 under port!)
        y_m4_end = y_p2_m5_top - pad_len
        m4_bar = db.Box(x_p2_left, y_m4_end, x_p2_right, in_pad.top)
        m4 += db.Region(m4_bar)
        out_pad = db.Box(x_p2_left, y_port_end, x_p2_right, y_p2_m5_top)
        m5 += db.Region(out_pad)
        v4_boxes += via_array(db.Box(x_p2_left, y_m4_end, x_p2_right, y_p2_m5_top))
        p2_layer = "Metal5"
    else:
        m4_bar = db.Box(x_p2_left, y_port_end, x_p2_right, in_pad.top)
        m4 += db.Region(m4_bar)
        p2_layer = "Metal4"

    ports = {
        "P1": {"layer": "Metal5", "box": [p1_box.left, y_port_end, p1_box.right, y_port_end + 2000]},
        "P2": {"layer": p2_layer, "box": [x_p2_left, y_port_end, x_p2_right, y_port_end + 2000]},
    }
    return m5.merged(), m4.merged(), m3, v4_boxes, [], ports, r_outer_max

def build_guard_ring_stack(r_outer_max: int, feed_len: int, guard_gap: int, guard_w: int,
                           mode: str, shape: str, has_ct: bool,
                           stack: str = "m5", south_m4_cut_half: int = 0,
                           south_m5_cut_half: int = 0, north_m4_cut_half: int = 0,
                           north_m5_cut_half: int = 0) -> dict:
    """Build P-substrate guard ring up to Metal5 (stack='m5': COMP+Pplus+CO+M1+V1+M2+V2+M3+V3+M4+V4+M5)
    or Metal1 only (stack='m1').
    mode='closed' forms a complete 360-deg closed ring on COMP/M1/M2/M3/M5, carving ONLY the
    Metal4/Via3/Via4 crossing windows where South P1/P2 (south_m4_cut_half) or North CT
    (north_m4_cut_half) pass through on Metal4.
    mode='open' leaves a full-stack slit on North across all metal layers."""
    empty = {
        "COMP": db.Region(), "Pplus": db.Region(), "Contact": [],
        "Metal1": db.Region(), "Via1": [], "Metal2": db.Region(), "Via2": [],
        "Metal3": db.Region(), "Via3": [], "Metal4": db.Region(), "Via4": [],
        "Metal5": db.Region(), "gnd_port": None,
    }
    if mode == "none":
        return empty

    ri = snap(r_outer_max + guard_gap)
    ro = snap(ri + guard_w)
    base_ring = db.Region(db.Box(-ro, -ro, ro, ro)) - db.Region(db.Box(-ri, -ri, ri, ri))
    gap_half = 10_000 if has_ct else 6_000
    if mode == "open":
        base_ring -= db.Region(db.Box(-gap_half, ri - 1000, gap_half, ro + 1000))

    comp = base_ring.dup()
    pplus = comp.sized(PP_COMP_ENC)
    m1 = base_ring.dup()

    # Rectangular bars for clean, DRC-compliant contact/via arrays
    base_bars = [
        db.Box(-ro, -ro, -ri, ro),          # West
        db.Box(ri, -ro, ro, ro),            # East
        db.Box(-ri, -ro, ri, -ri),          # South (full)
    ]
    if mode == "open":
        base_bars.append(db.Box(-ri, ri, -gap_half, ro))
        base_bars.append(db.Box(gap_half, ri, ri, ro))
    else:
        base_bars.append(db.Box(-ri, ri, ri, ro))

    co_pitch = 1040 if stack == "m5" else CO_PITCH
    co_boxes = []
    for b in base_bars:
        co_boxes += via_array(b, sz=CO_SZ, pitch=co_pitch, enc=CO_COMP_ENC)

    res = dict(empty)
    res["COMP"] = comp.merged()
    res["Pplus"] = pplus.merged()
    res["Contact"] = co_boxes
    res["Metal1"] = m1.merged()
    res["gnd_port"] = {"layer": "Metal1", "box": [-guard_w, -ro, guard_w, -ri]}

    if stack != "m5":
        return res

    # Full M1 -> M2 -> M3 -> M4 -> M5 vertical Faraday guard wall
    via_pitch_gr = 1280  # >= 360 nm spacing (V*.2b compliant), dense & fast DRC
    m2 = base_ring.dup()
    m3 = base_ring.dup()
    m4 = base_ring.dup()
    m5 = base_ring.dup()

    v1_boxes, v2_boxes = [], []
    for b in base_bars:
        vb = via_array(b, sz=VIA_SZ, pitch=via_pitch_gr, enc=VIA_ENC)
        v1_boxes += vb
        v2_boxes += vb

    # Helper to split South & North bars around centered feed-crossing windows.
    # Corner inset >= 2.2 um keeps every Via4 cluster strictly rectangular (> 2.0 um gap) for MT30.8!
    def split_bars(south_cut_h: int, north_cut_h: int, corner_inset: int = 0):
        bars = [
            db.Box(-ro, -ro, -ri, ro),
            db.Box(ri, -ro, ro, ro),
        ]
        x_lo = -ri + corner_inset
        x_hi = ri - corner_inset
        # North bar
        n_cut = max(gap_half if mode == "open" else 0, north_cut_h)
        if n_cut > 0:
            if x_lo < -n_cut:
                bars.append(db.Box(x_lo, ri, -n_cut, ro))
            if n_cut < x_hi:
                bars.append(db.Box(n_cut, ri, x_hi, ro))
        else:
            if x_lo < x_hi:
                bars.append(db.Box(x_lo, ri, x_hi, ro))
        # South bar
        if south_cut_h > 0:
            if x_lo < -south_cut_h:
                bars.append(db.Box(x_lo, -ro, -south_cut_h, -ri))
            if south_cut_h < x_hi:
                bars.append(db.Box(south_cut_h, -ro, x_hi, -ri))
        else:
            if x_lo < x_hi:
                bars.append(db.Box(x_lo, -ro, x_hi, -ri))
        return bars

    if south_m4_cut_half > 0:
        m4 -= db.Region(db.Box(-south_m4_cut_half, -ro - 1000, south_m4_cut_half, -ri + 1000))
    if south_m5_cut_half > 0:
        m5 -= db.Region(db.Box(-south_m5_cut_half, -ro - 1000, south_m5_cut_half, -ri + 1000))
    if north_m4_cut_half > 0:
        m4 -= db.Region(db.Box(-north_m4_cut_half, ri - 1000, north_m4_cut_half, ro + 1000))
    if north_m5_cut_half > 0:
        m5 -= db.Region(db.Box(-north_m5_cut_half, ri - 1000, north_m5_cut_half, ro + 1000))

    v3_bars = split_bars(south_m4_cut_half, north_m4_cut_half, corner_inset=0)
    # Via4 requires >= 2.2 um corner inset so 1.0 um over-under in MT30.8 never merges corners into L-shapes
    v4_bars = split_bars(
        max(south_m4_cut_half, south_m5_cut_half),
        max(north_m4_cut_half, north_m5_cut_half),
        corner_inset=2200,
    )
    v3_boxes, v4_boxes = [], []
    for b in v3_bars:
        v3_boxes += via_array(b, sz=VIA_SZ, pitch=via_pitch_gr, enc=VIA_ENC)
    for b in v4_bars:
        v4_boxes += via_array(b, sz=VIA_SZ, pitch=via_pitch_gr, enc=VIA_ENC)

    res["Metal2"] = m2.merged()
    res["Metal3"] = m3.merged()
    res["Metal4"] = m4.merged()
    res["Metal5"] = m5.merged()
    res["Via1"] = v1_boxes
    res["Via2"] = v2_boxes
    res["Via3"] = v3_boxes
    res["Via4"] = v4_boxes
    return res


def build_guard_ring(r_outer_max: int, feed_len: int, guard_gap: int, guard_w: int,
                     mode: str, shape: str, has_ct: bool):
    """Legacy M1-only wrapper retained for backward compatibility with gen_teg.py."""
    gr = build_guard_ring_stack(r_outer_max, feed_len, guard_gap, guard_w,
                                mode, shape, has_ct, stack="m1")
    return gr["COMP"], gr["Pplus"], gr["Contact"], gr["Metal1"], gr["gnd_port"]


def generate_inductor(args):
    w = snap(args.width * 1000.0)
    s = snap(args.space * 1000.0)
    d_in = snap(args.inner_diam * 1000.0)
    feed_len = snap(args.feed_len * 1000.0)
    guard_gap = snap(args.guard_gap * 1000.0)
    guard_w = snap(args.guard_width * 1000.0)
    blk_margin = snap(args.blk_margin * 1000.0)
    port_gap = snap(max(args.space, args.port_gap) * 1000.0)

    # Enforce GF180MCU 30kA + MSLOT.1 rules up front
    if w < M5_MIN_W:
        raise ValueError(f"Width {args.width} um < GF180MCU 30K minimum {M5_MIN_W/1000:.2f} um (MT30.1b)")
    if w > M5_MAX_W_UNSLOTTED:
        raise ValueError(f"Width {args.width} um > unslotted MSLOT.1 safe limit {M5_MAX_W_UNSLOTTED/1000:.1f} um (< 30 um)")
    if s < M5_MIN_S:
        raise ValueError(f"Space {args.space} um < GF180MCU 30K minimum {M5_MIN_S/1000:.2f} um (MT30.2/3/4)")
    # Ensure W + S is an even multiple of 5 nm (0.01 um) so hx = (W+S)/2 is on 5 nm grid
    if (w + s) % (2 * GRID) != 0:
        s += GRID
        print(f"[INFO] Adjusted spacing to {s/1000:.3f} um for exact 5 nm crossover grid")

    guard_stack = getattr(args, "guard_stack", "m5")
    feed_layer = getattr(args, "feed_layer", "m4" if (args.topology == "sym" and guard_stack == "m5") else "m5")

    if args.topology == "sym":
        m5, m4, m3, v4, v3, ports, r_outer = build_symmetric(
            args.shape, args.turns, w, s, d_in, feed_len, args.center_tap, port_gap, feed_layer=feed_layer, shunt=args.shunt
        )
    else:
        if args.center_tap:
            print("[WARN] --center-tap ignored for single-ended topology")
        m5, m4, m3, v4, v3, ports, r_outer = build_single_ended(
            args.shape, args.turns, w, s, d_in, feed_len, port_gap
        )

    # Ensure feed lines extend past the guard ring so ports are cleanly outside
    if args.guard_ring != "none":
        min_feed = guard_gap + guard_w + 5000
        if feed_len < min_feed:
            feed_len = snap_up(min_feed)
            print(f"[INFO] Extended feed_len to {feed_len/1000:.1f} um to clear guard ring")
            if args.topology == "sym":
                m5, m4, m3, v4, v3, ports, r_outer = build_symmetric(
                    args.shape, args.turns, w, s, d_in, feed_len, args.center_tap, port_gap, feed_layer=feed_layer, shunt=args.shunt
                )
            else:
                m5, m4, m3, v4, v3, ports, r_outer = build_single_ended(
                    args.shape, args.turns, w, s, d_in, feed_len, port_gap
                )

    g_p = port_gap // 2
    feed_cut_half = snap_up(g_p + w + 3000)
    south_m4_cut = feed_cut_half if (feed_layer == "m4" or ports["P2"]["layer"] == "Metal4") else 0
    south_m5_cut = feed_cut_half if (feed_layer == "m5" and ports["P1"]["layer"] == "Metal5") else 0
    has_ct_actual = bool(args.center_tap and args.topology == "sym")
    ct_cut_half = snap_up(min(w, 10000) // 2 + 3000) if has_ct_actual else 0
    north_m4_cut = ct_cut_half if (has_ct_actual and ports.get("CT", {}).get("layer") == "Metal4") else 0
    north_m5_cut = ct_cut_half if (has_ct_actual and ports.get("CT", {}).get("layer") == "Metal5") else 0
    gr = build_guard_ring_stack(
        r_outer, feed_len, guard_gap, guard_w, args.guard_ring, args.shape, args.center_tap,
        stack=guard_stack, south_m4_cut_half=south_m4_cut, south_m5_cut_half=south_m5_cut,
        north_m4_cut_half=north_m4_cut, north_m5_cut_half=north_m5_cut,
    )
    if gr["gnd_port"]:
        ports["GND"] = gr["gnd_port"]

    # Merge guard ring metals & vias into layout regions
    m5_all = (m5 + gr["Metal5"]).merged()
    m4_all = (m4 + gr["Metal4"]).merged()
    m3_all = (m3 + gr["Metal3"]).merged()
    m2_all = gr["Metal2"]
    m1_all = gr["Metal1"]
    v4_all = v4 + gr["Via4"]
    v3_all = v3 + gr["Via3"]
    v2_all = gr["Via2"]
    v1_all = gr["Via1"]
    co_all = gr["Contact"]

    # Build Layout
    ly = db.Layout()
    ly.dbu = 0.001  # 1 nm
    cell_name = args.name or f"ind_{args.shape}_{args.topology}_{args.turns}t_w{int(args.width)}_s{int(args.space)}_d{int(args.inner_diam)}"
    top = ly.create_cell(cell_name)
    li = {k: ly.layer(*v) for k, v in LAYERS.items()}

    top.shapes(li["Metal5"]).insert(m5_all)
    top.shapes(li["Metal4"]).insert(m4_all)
    if not m3_all.is_empty():
        top.shapes(li["Metal3"]).insert(m3_all)
    if not m2_all.is_empty():
        top.shapes(li["Metal2"]).insert(m2_all)
    for b in v4_all:
        top.shapes(li["Via4"]).insert(b)
    for b in v3_all:
        top.shapes(li["Via3"]).insert(b)
    for b in v2_all:
        top.shapes(li["Via2"]).insert(b)
    for b in v1_all:
        top.shapes(li["Via1"]).insert(b)
    if not gr["COMP"].is_empty():
        top.shapes(li["COMP"]).insert(gr["COMP"])
        top.shapes(li["Pplus"]).insert(gr["Pplus"])
        top.shapes(li["Metal1"]).insert(m1_all)
        for b in co_all:
            top.shapes(li["Contact"]).insert(b)

    # Dummy-metal blocking layers (Metal1_BLK .. Metal5_BLK) + optional IND_MK
    # Cover full inductor + guard ring + blk_margin halo
    bb = top.bbox()
    blk_box = db.Box(snap(bb.left - blk_margin), snap(bb.bottom - blk_margin),
                     snap(bb.right + blk_margin), snap(bb.top + blk_margin))
    for ml in ("Metal1_BLK", "Metal2_BLK", "Metal3_BLK", "Metal4_BLK", "Metal5_BLK"):
        top.shapes(li[ml]).insert(blk_box)
    if args.ind_mk:
        # Cover full inductor + guard-ring gap + feeds (blk_box) so Dummy COMP / Dummy Poly2
        # cannot intrude into the 40 um coil-to-guard magnetic field zone or under M4 feedlines.
        top.shapes(li["IND_MK"]).insert(blk_box)

    # Pin text labels
    lbl_map = {"Metal5": "Metal5_Label", "Metal4": "Metal4_Label", "Metal1": "Metal1_Label"}
    for pname, pinfo in ports.items():
        bx = pinfo["box"]
        cx, cy = snap((bx[0] + bx[2]) / 2.0), snap((bx[1] + bx[3]) / 2.0)
        top.shapes(li[lbl_map[pinfo["layer"]]]).insert(db.Text(pname, db.Trans(cx, cy)))

    # Built-in MSLOT.1 self-check on Metal5 & Metal4
    h15 = 15000
    for nm, reg in (("Metal5", m5_all), ("Metal4", m4_all)):
        big = reg.sized(0, -h15, 2).sized(-h15, 0, 2).sized(0, h15, 2).sized(h15, 0, 2)
        if big.count() > 0:
            raise RuntimeError(f"MSLOT.1 self-check FAILED on {nm}: {big.count()} regions > 30 um")

    os.makedirs(args.out_dir, exist_ok=True)
    gds_path = os.path.join(args.out_dir, f"{cell_name}.gds")
    json_path = os.path.join(args.out_dir, f"{cell_name}.json")
    ly.write(gds_path)

    est = mohan_inductance_nh(args.shape, args.turns, w / 1000.0, s / 1000.0, d_in / 1000.0)
    bb_final = top.bbox()
    meta = {
        "cell_name": cell_name,
        "gds_path": os.path.abspath(gds_path),
        "shape": args.shape,
        "topology": args.topology,
        "turns": args.turns,
        "width_um": w / 1000.0,
        "space_um": s / 1000.0,
        "inner_diam_um": d_in / 1000.0,
        "outer_diam_um": 2.0 * r_outer / 1000.0,
        "feed_len_um": feed_len / 1000.0,
        "feed_layer": feed_layer,
        "center_tap": bool(args.center_tap and args.topology == "sym"),
        "guard_ring": args.guard_ring,
        "guard_stack": guard_stack,
        "shunt": getattr(args, "shunt", "none") if args.topology == "sym" else "none",
        "guard_gap_um": guard_gap / 1000.0,
        "guard_width_um": guard_w / 1000.0,
        "blk_margin_um": blk_margin / 1000.0,
        "via4_count": len(v4_all),
        "via3_count": len(v3_all),
        "via2_count": len(v2_all),
        "via1_count": len(v1_all),
        "contact_count": len(co_all),
        "bbox_um": [bb_final.left / 1000.0, bb_final.bottom / 1000.0,
                    bb_final.right / 1000.0, bb_final.top / 1000.0],
        "ports_um": {k: {"layer": v["layer"], "box": [c / 1000.0 for c in v["box"]]} for k, v in ports.items()},
        "analytical_estimate": est,
    }
    with open(json_path, "w") as f:
        json.dump(meta, f, indent=2)

    print(f"[OK] Generated {gds_path}")
    print(f"     Cell       : {cell_name} ({args.shape}, {args.topology}, N={args.turns}, CT={meta['center_tap']}, feed={feed_layer})")
    print(f"     Geometry   : W={w/1000:.2f} um, S={s/1000:.2f} um, Din={d_in/1000:.1f} um, Dout={2*r_outer/1000:.1f} um")
    print(f"     Total BBox : {(bb_final.right-bb_final.left)/1000:.1f} x {(bb_final.top-bb_final.bottom)/1000:.1f} um (incl. BLK)")
    print(f"     Vias/Guard : Via4={len(v4_all)}, Via3={len(v3_all)}, Via2={len(v2_all)}, Via1={len(v1_all)}, Contact={len(co_all)} (guard={args.guard_ring}/{guard_stack}, gap={guard_gap/1000:.0f} um)")
    print(f"     Mohan Est. : L ≈ {est['L_mohan_nH']:.3f} nH | Rdc(30kA) ≈ {est['Rdc_est_30k_ohm']:.2f} ohm | Rdc(9kA) ≈ {est['Rdc_est_9k_ohm']:.2f} ohm")
    return gds_path, json_path


def main():
    p = argparse.ArgumentParser(description="GF180MCU Parametric Spiral Inductor Generator (Metal5 3um + Metal4 underpass)")
    p.add_argument("--shape", choices=["oct", "sq"], default="oct", help="Coil shape: oct (octagonal) or sq (square)")
    p.add_argument("--topology", choices=["sym", "single"], default="sym", help="sym (symmetric diff) or single (single-ended)")
    p.add_argument("--turns", type=int, default=3, help="Number of turns (int >= 2 for sym, >= 1 for single)")
    p.add_argument("--width", type=float, default=10.0, help="Metal5/Metal4 trace width in um (2.2 .. 28.0)")
    p.add_argument("--space", type=float, default=3.0, help="Turn-to-turn spacing in um (>= 2.0)")
    p.add_argument("--inner-diam", type=float, default=100.0, help="Inner flat-to-flat diameter in um")
    p.add_argument("--feed-len", type=float, default=55.0, help="Port feed extension length beyond outer coil in um")
    p.add_argument("--feed-layer", choices=["m4", "m5"], default="m4", help="Exit port feed layer (default: m4 to pass under M5 guard ring)")
    p.add_argument("--port-gap", type=float, default=6.0, help="Gap between P1 and P2 feed lines in um (sym)")
    p.add_argument("--shunt", choices=["none", "m4", "m4m3"], default="none",
                   help="sym only: shunt the winding with Metal4 (m4) or Metal4+Metal3 (m4m3) under Metal5, "
                        "joined by Via4/Via3 arrays on the flats (lowers R for the 11kA 1.0 um Metal5)")
    p.add_argument("--center-tap", action="store_true", help="Add symmetric center tap (CT) on North side (sym only)")
    p.add_argument("--guard-ring", choices=["open", "closed", "none"], default="open", help="P-sub guard ring mode (default: open, LC-VCO recommended)")
    p.add_argument("--guard-stack", choices=["m5", "m1"], default="m5", help="Guard ring vertical metal stack (default: m5 full M1-M5 wall)")
    p.add_argument("--guard-gap", type=float, default=40.0, help="Clearance from outer coil to M1-M5 guard ring in um (default: 40.0)")
    p.add_argument("--guard-width", type=float, default=5.0, help="Guard ring width in um (default: 5.0)")
    p.add_argument("--blk-margin", type=float, default=10.0, help="Metal1_BLK..Metal5_BLK outer margin in um")
    p.add_argument("--no-ind-mk", dest="ind_mk", action="store_false", help="Omit IND_MK (151/5) marker layer")
    p.add_argument("--name", type=str, default="", help="Override cell & output filename")
    p.add_argument("--out-dir", type=str, default=os.path.join(os.path.dirname(os.path.abspath(__file__)), "out"), help="Output directory")
    args = p.parse_args()
    generate_inductor(args)


if __name__ == "__main__":
    main()
