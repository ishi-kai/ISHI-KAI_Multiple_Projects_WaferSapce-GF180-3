# Slot 1x0p5: replace the per-art NDMY boxes by top-level NDMY tiles that satisfy the dummy-exclude rules
#   DE.3: an NDMY polygon >= 15000 um2 must have no edge longer than 80 um  -> keep every tile < 15000 um2
#   DE.4: NDMY to NDMY space >= 20 um (also notches)                      -> tiles are rectangles >= 20.0 um apart
# Same tiles relative to the art cells as on the 0p5x1 die (ndmy_tiles.py), moved with the art:
#   ISHI at (1000.00, 1880.00); PROPPY (1376.46, 1915.00), MA_KYUNGTAE (1350.00, 1947.20), NORITSUNA (1362.03, 1979.40)
# usage: python3 ndmy_tiles_1x0p5.py in_nofill.gds out_nofill.gds
import klayout.db as db, sys
L = db.Layout(); L.read(sys.argv[1]); top = L.top_cell()
nd = L.layer(111, 5)
pos = {}
for inst in top.each_inst():
    if inst.cell.name in ("MA_KYUNGTAE", "PROPPY", "NORITSUNA", "ISHI"):
        pos[inst.cell.name] = inst.dbbox()
for n in ["MA_KYUNGTAE", "PROPPY", "NORITSUNA", "ISHI"]:
    L.cell(n).shapes(nd).clear()
assert top.shapes(nd).is_empty()
ma, pr, ishi = pos["MA_KYUNGTAE"], pos["PROPPY"], pos["ISHI"]
assert abs(ishi.left - 1000.0) < 1e-3 and abs(ishi.bottom - 1880.0) < 1e-3, ishi
assert abs(ma.left - 1350.0) < 1e-3 and abs(pr.bottom - 1915.0) < 1e-3, (ma, pr)
tiles = [
    (ma.left - 2.5, pr.bottom - 4.0, ma.left + 129.5, pr.bottom + 88.0),   # the three small arts as one tile
]
for dx1, dx2 in ((24.5, 157.5), (177.5, 310.5)):                         # ISHI, 2 x 2 tiles with 20 um gaps
    for dy1, dy2 in ((37.4, 102.4), (122.4, 187.4)):
        tiles.append((ishi.left + dx1, ishi.bottom + dy1, ishi.left + dx2, ishi.bottom + dy2))
for t in tiles:
    b = db.DBox(*t)
    assert b.area() < 15000, (t, b.area())
    top.shapes(nd).insert(b)
    print("NDMY", b, "area %.0f" % b.area())
r = db.Region(top.shapes(nd))
print("DE.4 space<20 pairs:", r.space_check(int(20 / L.dbu)).count())
L.write(sys.argv[2])
