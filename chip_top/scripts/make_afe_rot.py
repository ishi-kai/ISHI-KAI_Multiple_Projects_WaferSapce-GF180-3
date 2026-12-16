"""Slot 1x0p5: rotated view of the GNSS analog macro gnss_afe_analog_r5 (rev.5c, unchanged inside).

OpenROAD's initialize_floorplan checks every macro master in its unrotated size against the core area (IFP-0002), and
the macro (1013.9 x 2098.7 um) is taller than the 1x0p5 core.  This script makes a view with the rotation built in, so
the macro is placed with orientation N:

  * GDS:  the original top cell is renamed gnss_afe_analog_r5_fw; a new top cell gnss_afe_analog_r5 holds it with the
          DEF "FW" transform (x, y) -> (H - y, W - x)  (KLayout m135 + displacement (H, W)).
          Size on the die: 2098.7 x 1013.9 um; the RF edge (macro north) faces west.
  * LEF:  every pin / obstruction rectangle transformed the same way; SIZE H BY W.
  * The wrapper also gets the PR boundary rectangle (layer 0/0, H x W) that Magic needs.
  * SPICE: the subcircuit is unchanged (LVS keeps the macro as a black box with the same pins).

Inputs: ip/gnss_afe_analog_r5_0p5x1/{gds,lef,spice}; output: ip/gnss_afe_analog_r5_1x0p5/{gds,lef,spice}.
"""
import os
import re
import shutil

import klayout.db as db

CHIP = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(CHIP, "ip", "gnss_afe_analog_r5_0p5x1")
DST = os.path.join(CHIP, "ip", "gnss_afe_analog_r5_1x0p5")
NAME = "gnss_afe_analog_r5"


def main():
    for d in ("gds", "lef", "spice"):
        os.makedirs(os.path.join(DST, d), exist_ok=True)

    # ---- LEF
    t = open(os.path.join(SRC, "lef", NAME + ".lef")).read()
    W, H = map(float, re.search(r"SIZE (\S+) BY (\S+) ;", t).groups())

    def rect(m):
        x1, y1, x2, y2 = (float(v) for v in m.group(2).split())
        nx1, ny1, nx2, ny2 = H - y2, W - x2, H - y1, W - x1
        return "%sRECT %.3f %.3f %.3f %.3f ;" % (m.group(1), nx1, ny1, nx2, ny2)

    assert "POLYGON" not in t, "polygons not handled"
    t2 = re.sub(r"(\s)RECT ([-\d. ]+?) ;", rect, t)
    t2 = re.sub(r"SIZE (\S+) BY (\S+) ;", "SIZE %.3f BY %.3f ;" % (H, W), t2)
    open(os.path.join(DST, "lef", NAME + ".lef"), "w").write(t2)

    # ---- GDS
    ly = db.Layout()
    ly.read(os.path.join(SRC, "gds", NAME + ".gds"))
    top = ly.top_cell()
    assert top.name == NAME, top.name
    top.name = NAME + "_fw"
    wrap = ly.create_cell(NAME)
    wrap.insert(db.DCellInstArray(top.cell_index(), db.DCplxTrans(1.0, 0.0, False, 0.0, 0.0) *
                                  db.DCplxTrans(db.DTrans(db.DTrans.M135, db.DVector(H, W)))))
    # PR boundary (layer 0/0) on the wrapper itself: Magic's stream-out reads the macro outline from it
    wrap.shapes(ly.layer(0, 0)).insert(db.DBox(0, 0, H, W))
    bb = wrap.dbbox()
    assert abs(bb.left) < 1e-6 and abs(bb.bottom) < 1e-6 and abs(bb.right - H) < 1e-3 and abs(bb.top - W) < 1e-3, bb
    ly.write(os.path.join(DST, "gds", NAME + ".gds"))

    # ---- SPICE (unchanged)
    shutil.copy(os.path.join(SRC, "spice", NAME + ".spice"), os.path.join(DST, "spice", NAME + ".spice"))
    print("rotated view written to", DST, "size %.1f x %.1f" % (H, W), "bbox", bb)


if __name__ == "__main__":
    main()
