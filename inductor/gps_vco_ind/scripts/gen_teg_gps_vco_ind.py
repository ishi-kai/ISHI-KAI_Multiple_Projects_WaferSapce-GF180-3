#!/usr/bin/env python3
"""New 7-pad TEG for gps_vco_ind (does not modify the existing teg_7pad/ files).

The existing 7-pad TEGs use all 7 pads (VSS + 2 DUTs x P1/P2/CT), so there is
no free pad for another coil. This script builds a new bar of the same pad
layout with:
  DUT A = L9 : gps_vco_ind (oct 3T W14 S3 D160, M4+M3 shunt under the M5 winding)
  DUT B = L3 : the same coil without the shunt (identical to L3 in teg7p_pair2)
so that the shunt effect can be measured side by side on one probe bar.
The shared Open/Short/Thru calibration GDSs in teg_7pad/ use the same pad bar.

Output: gps_vco_ind/teg/{no_guard,with_guard_open,with_guard_closed}/teg7p_pair5_L9_L3*.gds
"""
import copy
import functools
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
IND_DIR = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, IND_DIR)

import gen_inductor
import gen_teg_7pad as t7
from gen_inductor import snap

_orig_build_symmetric = gen_inductor.build_symmetric
_shunt_for_next = {"v": "none"}


def _build_symmetric_with_shunt(*a, **kw):
    kw.setdefault("shunt", _shunt_for_next["v"])
    return _orig_build_symmetric(*a, **kw)


# attach_half() calls the module-level name, so patch it only inside gen_teg_7pad
t7.build_symmetric = _build_symmetric_with_shunt
_orig_attach_half = t7.attach_half


def _attach_half(sh, dut_spec, side, *a, **kw):
    _shunt_for_next["v"] = dut_spec.get("shunt", "none")
    try:
        ret = _orig_attach_half(sh, dut_spec, side, *a, **kw)
    finally:
        _shunt_for_next["v"] = "none"
    if ret[1] is not None:
        ret[1]["shunt"] = dut_spec.get("shunt", "none")
    return ret


t7.attach_half = _attach_half

COIL = dict(kind="dut", shape="oct", turns=3, width=14.0, space=3.0, inner_diam=160.0, center_tap=True)
SPEC = {
    "name": "teg7p_pair5_L9_L3",
    "desc": "gps_vco_ind (L9, M4+M3 shunt) vs the same coil without shunt (L3)",
    "dut_a": dict(COIL, id="L9", shunt="m4m3", bare_name="gps_vco_ind",
                  desc="gps_vco_ind: oct 3T W14 S3 D160 + CT, M5 winding shunted by M4+M3"),
    "dut_b": dict(COIL, id="L3", shunt="none", bare_name="bare_dut3_oct_3t_w14_d160",
                  desc="Reference: same coil, M5 only (= L3 of teg7p_pair2)"),
}


def main():
    out_root = os.path.join(IND_DIR, "gps_vco_ind", "teg")
    guard_gap, guard_w = snap(40_000), snap(5_000)
    manifest = {}
    for variant, suffix, gr in [("no_guard", "_nogr", "none"),
                                ("with_guard_open", "_gr_open", "open"),
                                ("with_guard_closed", "_gr_closed", "closed")]:
        d = os.path.join(out_root, variant)
        os.makedirs(d, exist_ok=True)
        spec = copy.deepcopy(SPEC)
        spec["name"] += suffix
        spec["dut_a"]["guard_ring"] = gr
        spec["dut_b"]["guard_ring"] = gr
        info = t7.build_standalone_7pad_gds(spec, d, guard_gap, guard_w, bare_dir=None)
        manifest[variant] = info
        print(f"{info['name']:32s} {info['size_um'][0]:.1f} x {info['size_um'][1]:.1f} um  conn={'PASS' if info['connectivity']['ok'] else 'FAIL'}")
    with open(os.path.join(out_root, "teg_gps_vco_ind_manifest.json"), "w") as f:
        json.dump(manifest, f, indent=2)


if __name__ == "__main__":
    main()
