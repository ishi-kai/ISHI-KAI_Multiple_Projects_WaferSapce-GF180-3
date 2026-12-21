# Put the silicon art back to its original layers (Metal3 42/0 inside the 4 art cells -> Poly2 30/0),
# add an NDMY (111/5, dummy-fill exclusion) box over each art cell, and strip the dummy fill so it can be
# regenerated with fill_all.rb.  usage: python3 art_poly_restore.py in.gds out_nofill.gds [ndmy_margin_um]
import klayout.db as db, sys
src, dst = sys.argv[1], sys.argv[2]
margin = float(sys.argv[3]) if len(sys.argv) > 3 else 0.0
L = db.Layout(); L.read(src); top = L.top_cell()
ARTS = ["MA_KYUNGTAE", "PROPPY", "NORITSUNA", "ISHI"]
m3 = L.layer(42, 0); po = L.layer(30, 0); ndmy = L.layer(111, 5)
for n in ARTS:
    c = L.cell(n)
    assert c is not None, n
    # the original art has no Metal3 drawing (only 42/5 BLK), so every 42/0 shape here came from the conversion
    assert c.child_cells() == 0, n
    moved = c.shapes(m3).size()
    c.shapes(po).insert(c.shapes(m3)); c.shapes(m3).clear()
    b = c.dbbox().enlarged(margin, margin)
    c.shapes(ndmy).insert(b)
    print(n, "moved", moved, "shapes to Poly2; NDMY", b)
# strip dummy fill (both the LibreLane set and Gemini's $1 set)
fill_names = [c.name for c in L.each_cell() if c.name.split("$")[0] in (
    "COMP_FILL", "POLY2_FILL", "METAL1_FILL", "METAL2_FILL", "METAL3_FILL", "METAL4_FILL", "METAL5_FILL",
    "COMP_fill_cell", "Poly2_fill_cell", "Metal1_fill_cell", "Metal2_fill_cell", "Metal3_fill_cell",
    "Metal4_fill_cell", "Metal5_fill_cell")]
for n in fill_names:
    c = L.cell(n)
    if c is not None: L.delete_cell(c.cell_index())
print("deleted fill cells:", sorted(fill_names))
# any leftover datatype-4 (fill) shapes at top?
for li in L.layer_indexes():
    if L.get_info(li).datatype == 4 and not top.shapes(li).is_empty(): print("leftover fill at top", L.get_info(li))
L.write(dst)
print("wrote", dst)
