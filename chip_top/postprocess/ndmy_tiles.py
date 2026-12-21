# Replace the per-art NDMY boxes by top-level NDMY tiles that satisfy the dummy-exclude rules:
#   DE.3: an NDMY polygon >= 15000 um2 must have no edge longer than 80 um  -> keep every tile < 15000 um2
#   DE.4: NDMY to NDMY space >= 20 um (also notches)                      -> tiles are rectangles 20.0 um apart
# The 20.0 um gaps between tiles stay empty (Poly2 underneath, no dummy COMP), which is exactly the
# DCF.1a limit: (empty).sized(-10).sized(10) removes a 20 um wide strip.
# usage: python3 ndmy_tiles.py in_nofill.gds out_nofill.gds
import klayout.db as db, sys
L = db.Layout(); L.read(sys.argv[1]); top = L.top_cell()
nd = L.layer(111, 5)
for n in ["MA_KYUNGTAE", "PROPPY", "NORITSUNA", "ISHI"]:
    L.cell(n).shapes(nd).clear()
assert top.shapes(nd).is_empty()
tiles = [
    (902.0, 1276.0, 1034.0, 1368.0),     # the three small arts (PROPPY / MA_KYUNGTAE / NORITSUNA) as one tile
    (826.0, 1421.0, 959.0, 1486.0),      # ISHI, 2 x 2 tiles with 20 um gaps
    (979.0, 1421.0, 1112.0, 1486.0),
    (826.0, 1506.0, 959.0, 1571.0),
    (979.0, 1506.0, 1112.0, 1571.0),
]
for t in tiles:
    b = db.DBox(*t)
    assert b.area() < 15000, (t, b.area())
    top.shapes(nd).insert(b)
    print("NDMY", b, "area %.0f" % b.area())
# check spacing between tiles
r = db.Region(top.shapes(nd))
print("DE.4 space<20 pairs:", r.space_check(int(20 / L.dbu)).count())
L.write(sys.argv[2])
