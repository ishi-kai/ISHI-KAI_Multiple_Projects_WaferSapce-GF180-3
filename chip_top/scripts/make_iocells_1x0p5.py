"""Slot 1x0p5: GNSS AFE west analog pad block gf180mcu_gnss_io__afe_w (8 pads on the 141 um west pitch).

The GNSS analog macro is rotated (FW) on the 1x0p5 die, so its RF edge faces west.  The block sits on west pad positions
#3..#10 (chip y = 734.5 .. 1796.5 um, pad centres 772 + 141 k).  West pads are placed with m45 (local x -> chip y), so the
block order below is south -> north:

    REFIN(VDDV) | AFCOUT(VDDV) | VDDV | VSS(VDDV) | VCTRL(VDDV) | break | VDDA | RF(VDDA) | VSS(VDDA)

The COB board has no supply rail on west #3..#10 (its west supply positions are #1 / #2 and #11 / #12), so unlike the
0p5x1 block (afe_n) there is no cut-off COB pad inside; that position carries VCTRL instead.

Only this cell is (re)built; the other cells of ip/gf180mcu_gnss_io are left as they are.  The combined SPICE / Verilog
blackbox files get an afe_w entry appended (replaced if present).
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import make_iocells_r5 as m  # noqa: E402  (shares build_block / fill helpers, OUT = this chip's ip/gf180mcu_gnss_io)

_V, _A, _BRK, _fill = m._V, m._A, m._BRK, m._fill


def main():
    gap_v = _fill(_V, 6, 0, 6)                                                       # 66 um on VDDV
    gap_a = _fill(_A, 6, 0, 6)                                                       # 66 um on VDDA
    gap_va = _fill(_V, 2, 1, 1) + [("fill10_noVDD", 10.0, _BRK)] + _fill(_A, 3, 0, 0)  # 66 um VDDV | break | VDDA
    for g in (gap_v, gap_a, gap_va):
        assert abs(sum(w for _, w, _ in g) - 66.0) < 1e-9
    block = (
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_V, ASIG5V="REFIN"))] + gap_v +
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_V, ASIG5V="AFCOUT"))] + gap_v +
        [("gf180mcu_fd_io__dvdd", 75.0, _V)] + gap_v +
        [("gf180mcu_fd_io__dvss", 75.0, _V)] + gap_v +
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_V, ASIG5V="VCTRL"))] + gap_va +
        [("gf180mcu_fd_io__dvdd", 75.0, _A)] + gap_a +
        [("gf180mcu_fd_io__asig_5p0", 75.0, dict(_A, ASIG5V="RF"))] + gap_a +
        [("gf180mcu_fd_io__dvss", 75.0, _A)]
    )
    width = sum(w for _, w, _ in block)
    assert abs(width - 1062.0) < 1e-9, width
    sp, vh = m.build_block(
        "gf180mcu_gnss_io__afe_w",
        block,
        {"RF": "SIGNAL", "REFIN": "SIGNAL", "AFCOUT": "SIGNAL", "VCTRL": "SIGNAL",
         "VDDA": "POWER", "VDDV": "POWER", "VSS": "GROUND"},
        [("REFIN", (37.5, 32.0)), ("AFCOUT", (141.0 + 37.5, 32.0)), ("VDDV", (282.0 + 37.5, 32.0)),
         ("VCTRL", (564.0 + 37.5, 32.0)), ("VDDA", (705.0 + 37.5, 32.0)), ("RF", (846.0 + 37.5, 32.0))],
    )

    sp_path = os.path.join(m.OUT, "spice/gf180mcu_gnss_io.spice")
    t = open(sp_path).read()
    t = re.sub(r"\.SUBCKT gf180mcu_gnss_io__afe_w .*?\.ENDS\n", "", t, flags=re.S)
    open(sp_path, "w").write(t.rstrip("\n") + "\n\n" + sp)
    vh_path = os.path.join(m.OUT, "vh/gf180mcu_gnss_io.v")
    t = open(vh_path).read()
    t = re.sub(r"\(\* blackbox \*\)\nmodule gf180mcu_gnss_io__afe_w .*?endmodule\n", "", t, flags=re.S)
    open(vh_path, "w").write(t + vh)
    print("Updated", sp_path, vh_path)


if __name__ == "__main__":
    main()
