"""odbpy, slot 1x0p5: chip-level straps of the multi-project die (called from analog_straps.py when afe_w_pad exists).

Floorplan (slots/slot_1x0p5.yaml, macros/macros_gnss_r5_1x0p5.yaml):
  * GNSS analog macro (view with the FW rotation built in, placed N) at [469.4, 754.3]; RF edge faces the west block
    afe_w_pad (W3..W10).  GNSS core ring around the core area (VSS outside, VDD inside).
  * megabytebeat at [2625, 500] (N); inductor TEG at [2757.5, 1563.7] (FS, pins up); NE555 at [1640, 1880] (N);
    silicon art in the north band.

Parts:
  A0  remove the PDN core-ring -> pad straps that cross the east column (ring east side -> E1)
  A1  GNSS block straps: VDDA / VDDV / VSS / RF straight Metal2; REFIN / AFCOUT straight; VCTRL Metal2-Metal3-Metal2 jog
  A2  GNSS test pads (ATI, ATQ south; AMUX, VBGT, IBIAS north): Metal4 stub, Metal2 vertical, Metal3 horizontal, Metal2
  A3  GNSS supply fills g1..g5 -> GNSS VDD core ring (Metal5 jumpers + Via4 / Via3 stacks)
  B0  megabytebeat VDD_BB: E3 pad + supply fills b1..b5 -> east Metal5 trunk / north Metal4 trunk / macro VDD_BB grid
      megabytebeat VSS: S19 pad -> Metal5 feeder into the macro's south VSS ring
  B1  megabytebeat ua[5:0]: south pads -> Metal2 / Metal3 / Metal2
  B2  NE555: VDD_555 pad N7 + fills c1 -> Metal3 bar -> vdd; vss -> GNSS VSS ring (Metal3); 6 signals as Metal3 L-shapes
  B3  inductor TEG: planar Metal5 straps to N19 (VSS), N21 (L9_P1), N22 (L9_P2)
  C   BTerm pins on the custom pad openings; self-check against every existing special-wire shape of another net
"""
import odb

MACRO = "i_chip_core.i_afe"


def run(reader, insts, boxes):
    block = reader.block
    tech = reader.tech
    u = block.getDbUnitsPerMicron()

    def um(v):
        return int(round(v * u))

    def fu(v):
        return v / u

    L = {n: tech.findLayer(n) for n in ("Metal2", "Metal3", "Metal4", "Metal5")}
    m2, m3, m4, m5 = L["Metal2"], L["Metal3"], L["Metal4"], L["Metal5"]
    via2 = tech.findVia("Via2_2X2_0_60_10_60_V_H") or tech.findVia("Via2_VH")
    via3 = via4 = None
    for v in tech.getVias():
        if via3 is None and v.getName().startswith("Via3_2X2"):
            via3 = v
        if via4 is None and v.getName().startswith("Via4_2X2"):
            via4 = v
    if via2 is None or via3 is None or via4 is None:
        raise SystemExit("[ERROR] missing tech vias: via2=%s via3=%s via4=%s" % (via2, via3, via4))
    VIA = {("Metal2", "Metal3"): via2, ("Metal3", "Metal4"): via3, ("Metal4", "Metal5"): via4}
    ORDER = ["Metal2", "Metal3", "Metal4", "Metal5"]

    die = block.getDieArea()
    mac = insts[MACRO]
    mb = mac.getBBox()

    # ---------------------------------------------------------------- existing special shapes (for the self-check)
    existing = []  # (net, layer, x1, y1, x2, y2)
    for net in block.getNets():
        if not net.isSpecial():
            continue
        for sw in net.getSWires():
            for b in sw.getWires():
                if b.isVia():
                    continue
                existing.append((net.getName(), b.getTechLayer().getName(), b.xMin(), b.yMin(), b.xMax(), b.yMax()))

    swires = {}
    added = []  # (net, layer, x1, y1, x2, y2)

    def sw_of(netname):
        net = block.findNet(netname)
        if net is None:
            raise SystemExit("[ERROR] net %s not found" % netname)
        if not net.isSpecial():
            net.setSpecial()
        if netname not in swires:
            swires[netname] = odb.dbSWire_create(net, "ROUTED")
        return swires[netname]

    G = um(0.005)  # manufacturing grid

    def g(v):
        return int(round(v / G)) * G

    def box(netname, layer, x1, y1, x2, y2):
        xa, xb, ya, yb = g(min(x1, x2)), g(max(x1, x2)), g(min(y1, y2)), g(max(y1, y2))
        odb.dbSBox_create(sw_of(netname), layer, xa, ya, xb, yb, "STRIPE")
        added.append((netname, layer.getName(), xa, ya, xb, yb))

    def via(netname, lo, hi, x, y, nx=1, ny=1, pitch=1.8):
        """Via (array) from layer lo to layer hi at (x, y), with the intermediate metal pads."""
        i0, i1 = ORDER.index(lo), ORDER.index(hi)
        assert i0 < i1
        offs = [(um((i - (nx - 1) / 2.0) * pitch), um((j - (ny - 1) / 2.0) * pitch)) for i in range(nx) for j in range(ny)]
        hx, hy = um(0.9 + (nx - 1) * pitch / 2.0), um(0.9 + (ny - 1) * pitch / 2.0)
        # centre on the 5 nm grid such that every via shape edge is on the grid too
        x, y = g(x), g(y)
        for k in range(i0, i1):
            vb = VIA[(ORDER[k], ORDER[k + 1])].getBoxes()
            if any((x + b.xMin()) % G or (x + b.xMax()) % G for b in vb):
                x += G // 2
            if any((y + b.yMin()) % G or (y + b.yMax()) % G for b in vb):
                y += G // 2
            break
        for k in range(i0, i1):
            v = VIA[(ORDER[k], ORDER[k + 1])]
            for dx, dy in offs:
                odb.dbSBox_create(sw_of(netname), v, x + dx, y + dy, "STRIPE")
            if k > i0:  # intermediate layers get a pad covering the array
                box(netname, L[ORDER[k]], x - hx, y - hy, x + hx, y + hy)

    def net_of(inst, pin):
        it = inst.findITerm(pin)
        if it is None or it.getNet() is None:
            raise SystemExit("[ERROR] %s/%s has no net" % (inst.getName(), pin))
        return it.getNet().getName()

    def same_net(i1, p1, i2, p2):
        n1, n2 = net_of(i1, p1), net_of(i2, p2)
        if n1 != n2:
            raise SystemExit("[ERROR] %s/%s (%s) and %s/%s (%s) are not on one net" % (
                i1.getName(), p1, n1, i2.getName(), p2, n2))
        return n1

    def side_of(inst):
        b = inst.getBBox()
        if b.xMax() < um(400):
            return "W"
        if b.xMin() > die.xMax() - um(400):
            return "E"
        if b.yMax() < um(400):
            return "S"
        return "N"

    def core_boxes(inst, pin, layer):
        """Pin boxes of a pad cell at its core-facing edge."""
        bs = boxes(inst, pin, layer)
        if not bs:
            raise SystemExit("[ERROR] %s/%s has no %s shape" % (inst.getName(), pin, layer))
        s = side_of(inst)
        if s == "W":
            e = max(r.xMax() for r in bs); return [r for r in bs if r.xMax() == e], s
        if s == "E":
            e = min(r.xMin() for r in bs); return [r for r in bs if r.xMin() == e], s
        if s == "S":
            e = max(r.yMax() for r in bs); return [r for r in bs if r.yMax() == e], s
        e = min(r.yMin() for r in bs); return [r for r in bs if r.yMin() == e], s

    def nearest(bs, xc=None, yc=None):
        if xc is not None:
            return min(bs, key=lambda r: abs((r.xMin() + r.xMax()) // 2 - xc))
        return min(bs, key=lambda r: abs((r.yMin() + r.yMax()) // 2 - yc))

    # rings (VDD inside, VSS outside)
    ring = {}
    for netname in ("VDD", "VSS"):
        hs, vs = [], []
        for sw in block.findNet(netname).getSWires():
            for b in sw.getWires():
                if b.isVia() or b.getWireShapeType() != "RING":
                    continue
                if b.getTechLayer().getName() == "Metal3" and b.getDX() > um(1000):
                    hs.append(b)
                if b.getTechLayer().getName() == "Metal4" and b.getDY() > um(1000):
                    vs.append(b)
        if len(hs) != 2 or len(vs) != 2:
            raise SystemExit("[ERROR] %s core ring: %d horizontal, %d vertical" % (netname, len(hs), len(vs)))
        ring[netname] = {"S": min(hs, key=lambda b: b.yMin()), "N": max(hs, key=lambda b: b.yMin()),
                         "W": min(vs, key=lambda b: b.xMin()), "E": max(vs, key=lambda b: b.xMin())}
        print("ring %s: S y %.2f..%.2f  N y %.2f..%.2f  W x %.2f..%.2f  E x %.2f..%.2f" % (
            netname, fu(ring[netname]["S"].yMin()), fu(ring[netname]["S"].yMax()), fu(ring[netname]["N"].yMin()),
            fu(ring[netname]["N"].yMax()), fu(ring[netname]["W"].xMin()), fu(ring[netname]["W"].xMax()),
            fu(ring[netname]["E"].xMin()), fu(ring[netname]["E"].xMax())))
    rv = ring["VDD"]

    mbb = insts["i_megabytebeat"]
    mbbb = mbb.getBBox()

    # =================================================================== A0
    removed = 0
    for sw in block.findNet("VSS").getSWires():
        for b in list(sw.getWires()):
            if b.isVia() or b.getTechLayer().getName() != "Metal2":
                continue
            if b.xMin() >= ring["VSS"]["E"].xMin() - um(1.0) and b.xMax() > mbbb.xMin():
                print("A0: removing PDN VSS strap Metal2 x %.2f..%.2f y %.2f..%.2f" % (
                    fu(b.xMin()), fu(b.xMax()), fu(b.yMin()), fu(b.yMax())))
                odb.dbSBox_destroy(b)
                removed += 1
    existing = [e for e in existing if not (e[0] == "VSS" and e[1] == "Metal2" and e[2] >= ring["VSS"]["E"].xMin() - um(1.0)
                                            and e[4] > mbbb.xMin())]
    print("A0: %d straps removed" % removed)

    # =================================================================== A1
    afe = insts["afe_w_pad"]
    for ppin, mpin in (("VDDA", "VDDA"), ("VDDV", "VDDV"), ("VSS", "VSS"), ("RF", "RFIN"), ("REFIN", "REFIN"),
                       ("AFCOUT", "AFCOUT")):
        net = same_net(afe, ppin, mac, mpin)
        pb, s = core_boxes(afe, ppin, "Metal2")
        assert s == "W"
        qb = [q for q in boxes(mac, mpin, "Metal2") if q.xMin() == mb.xMin()]
        n = 0
        for p in pb:
            for q in qb:
                y1, y2 = max(p.yMin(), q.yMin()), min(p.yMax(), q.yMax())
                if y2 - y1 < um(1.0):
                    continue
                box(net, m2, max(p.xMin(), p.xMax() - um(2.0)), y1, q.xMax(), y2)
                n += 1
        print("A1 %s (afe_w_pad/%s -> %s): %d Metal2 straps" % (net, ppin, mpin, n))
        if n == 0:
            raise SystemExit("[ERROR] A1: no strap for %s" % ppin)
    # VCTRL (pad W7) -> macro VCTRL (y ~841): Metal2 stub, Metal3 vertical at x = 398, Metal2 into the pin
    net = same_net(afe, "VCTRL", mac, "VCTRL")
    pb, _ = core_boxes(afe, "VCTRL", "Metal2")
    q = boxes(mac, "VCTRL", "Metal2")[0]
    qy = (q.yMin() + q.yMax()) // 2
    p = nearest(pb, yc=qy)
    py = (p.yMin() + p.yMax()) // 2
    xv, w = um(398.0), um(2.0)
    box(net, m2, max(p.xMin(), p.xMax() - um(2.0)), py - w // 2, xv + w, py + w // 2)
    via(net, "Metal2", "Metal3", xv + w // 2, py)
    box(net, m3, xv, min(py, qy) - w // 2, xv + w, max(py, qy) + w // 2)
    via(net, "Metal2", "Metal3", xv + w // 2, qy)
    box(net, m2, xv, qy - w // 2, q.xMax(), qy + w // 2)
    print("A1 %s (afe_w_pad/VCTRL y=%.2f -> Metal3 x=%.1f -> macro VCTRL y=%.2f)" % (net, fu(py), fu(xv), fu(qy)))

    # =================================================================== A2
    w, h = um(1.2), um(0.6)
    # (pad, macro pin, y of the Metal3 run to the pad, x of the Metal2 vertical if it must leave the pin column)
    # IBIAS: the pin column (x 993.5) is under the N5 ground straps (x 962..997), so it moves to x 955 just above the macro.
    for pname, mpin, y_h, xalt in (("tpad[1].pad", "ATQ", 380.0, None), ("tpad[0].pad", "ATI", 380.0, None),
                                   ("tpad[3].pad", "VBGT", 1870.0, None), ("tpad[4].pad", "IBIAS", 1876.0, 955.0),
                                   ("tpad[2].pad", "AMUX", 1870.0, None)):
        pad = insts[pname]
        net = same_net(pad, "ASIG5V", mac, mpin)
        q = boxes(mac, mpin, "Metal4")[0]
        qx = (q.xMin() + q.xMax()) // 2
        south = q.yMax() <= mb.yMin() + um(1.5)
        ye = q.yMin() - um(7.0) if south else q.yMax() + um(7.0)
        yh = um(y_h)
        pb, s = core_boxes(pad, "ASIG5V", "Metal2")
        assert s == ("S" if south else "N"), (pname, s)
        f = nearest(pb, xc=(pad.getBBox().xMin() + pad.getBBox().xMax()) // 2)
        fx = (f.xMin() + f.xMax()) // 2
        fy = f.yMax() - um(1.0) if south else f.yMin() + um(1.0)
        box(net, m4, q.xMin(), q.yMin(), q.xMax(), q.yMax())
        if south:
            box(net, m4, qx - h, ye - h, qx + h, q.yMin())
        else:
            box(net, m4, qx - h, q.yMax(), qx + h, ye + h)
        # with a jog (xalt) the pin column only needs Metal4 -> Metal3; the Metal2 run starts at xalt
        via(net, "Metal3" if xalt is not None else "Metal2", "Metal4", qx, ye)
        if xalt is not None:
            xa = um(xalt)
            box(net, m3, min(qx, xa) - h, ye - h, max(qx, xa) + h, ye + h)
            via(net, "Metal2", "Metal3", xa, ye)
            qx = xa
        box(net, m2, qx - h, min(ye, yh) - h, qx + h, max(ye, yh) + h)
        via(net, "Metal2", "Metal3", qx, yh)
        box(net, m3, min(qx, fx) - h, yh - h, max(qx, fx) + h, yh + h)
        via(net, "Metal2", "Metal3", fx, yh)
        box(net, m2, fx - h, min(yh, fy) - h, fx + h, max(yh, fy) + h)
        print("A2 %s (%s -> macro %s): Metal3 at y=%.1f, pad finger x=%.2f" % (net, pname, mpin, y_h, fu(fx)))

    # =================================================================== A3
    def fill_tap(sname):
        si = insts[sname]
        tpin = "DVDD" if "dvdd" in sname else "VDD"
        bs, s = core_boxes(si, tpin, "Metal5")
        return max(bs, key=lambda r: r.dx() * r.dy()), s

    vdd_m4 = [e for e in existing if e[0] == "VDD" and e[1] == "Metal4" and e[5] - e[3] > um(20.0) and e[4] - e[2] < um(6.0)]
    for k in range(1, 6):
        for sname in ("sup_vdd_g%d" % k, "sup_dvdd_g%d" % k):
            for pn in ("VDD", "DVDD"):
                if net_of(insts[sname], pn) != "VDD":
                    raise SystemExit("[ERROR] %s/%s is not on VDD" % (sname, pn))
            t, s = fill_tap(sname)
            if s in ("S", "N"):
                # Metal5 jumper to the ring, then across to the nearest core-grid VDD Metal4 stripe, which the PDN has
                # already tied to the VDD ring; Via4 onto that stripe (a Via3 stack here would sit next to VSS stripes)
                rb = rv[s]
                yc = (rb.yMin() + rb.yMax()) // 2
                xc = (t.xMin() + t.xMax()) // 2
                st = min(vdd_m4, key=lambda e: abs((e[2] + e[4]) // 2 - xc) if (e[3] < rb.yMin() < e[5] or
                                                                                 e[3] < rb.yMax() < e[5]) else 10**12)
                sx = (st[2] + st[4]) // 2
                x1, x2 = t.xMin() + um(0.5), t.xMax() - um(0.5)
                if s == "S":
                    box("VDD", m5, x1, t.yMax() - um(2.0), x2, yc + um(3.5))
                else:
                    box("VDD", m5, x1, yc - um(3.5), x2, t.yMin() + um(2.0))
                box("VDD", m5, min(x1, sx - um(2.0)), yc - um(3.5), max(x2, sx + um(2.0)), yc + um(3.5))
                via("VDD", "Metal4", "Metal5", sx, yc, nx=1, ny=3)
            else:  # west
                rb = rv["W"]
                xc = (rb.xMin() + rb.xMax()) // 2
                yc = (t.yMin() + t.yMax()) // 2
                y1, y2 = t.yMin() + um(0.5), t.yMax() - um(0.5)
                box("VDD", m5, t.xMax() - um(2.0), y1, xc + um(4.0), y2)
                via("VDD", "Metal4", "Metal5", xc, yc, nx=4, ny=3)
            print("A3 %s (%s row) -> GNSS VDD ring" % (sname, s))

    # =================================================================== B0 megabytebeat supply
    for sname in ["sup_bb_vdd_b%d" % k for k in range(1, 6)] + ["sup_bb_dvdd_b%d" % k for k in range(1, 6)]:
        for pn in ("VDD", "DVDD"):
            if net_of(insts[sname], pn) != "VDD_BB":
                raise SystemExit("[ERROR] %s/%s is not on VDD_BB" % (sname, pn))
    for pname in ("bb_dvdd_pad", "bb_dvss_s", "bb_dvss_e1", "bb_dvss_e11", "bb_dvss_n23"):
        for pn in ("DVDD", "VDD"):
            if insts[pname].findITerm(pn) is None:
                continue
            if net_of(insts[pname], pn) != "VDD_BB":
                raise SystemExit("[ERROR] %s/%s is not on VDD_BB" % (pname, pn))
    if net_of(mbb, "VDD_BB") != "VDD_BB" or net_of(mbb, "VSS") != "VSS":
        raise SystemExit("[ERROR] megabytebeat supply pins")

    TX1, TX2 = um(3526.0), um(3546.0)          # east VDD_BB trunk (Metal5)
    TY1, TY2 = um(2142.0), um(2152.0)          # north VDD_BB trunk (Metal4; above TEG L9_P1/L9_P2 horizontal jogs)
    mbb_m5 = [r for r in boxes(mbb, "VDD_BB", "Metal5") if r.dx() > um(800)]
    box("VDD_BB", m5, TX1, mbbb.yMin() + um(5.0), TX2, TY2)
    nt = 0
    for st in mbb_m5:
        box("VDD_BB", m5, st.xMax() - um(4.0), st.yMin(), TX1 + um(1.0), st.yMax())
        nt += 1
    print("B0 VDD_BB east trunk x %.1f..%.1f: %d Metal5 taps into the megabytebeat grid" % (fu(TX1), fu(TX2), nt))
    # E3 (bb_dvdd_pad) DVDD fingers -> trunk
    fb, s = core_boxes(insts["bb_dvdd_pad"], "DVDD", "Metal2")
    assert s == "E"
    for f in fb:
        fyc = (f.yMin() + f.yMax()) // 2
        hy = min(f.dy() // 2, um(4.0))
        box("VDD_BB", m2, TX1 + um(2.0), fyc - hy, min(f.xMax(), f.xMin() + um(2.0)), fyc + hy)
        if f.dy() >= um(4.0):
            via("VDD_BB", "Metal2", "Metal5", (TX1 + TX2) // 2, fyc, nx=4, ny=2)
    print("B0 VDD_BB: E3 pad %d DVDD fingers -> trunk" % len(fb))
    # north trunk (Metal4) and its join to the east trunk
    box("VDD_BB", m4, um(2470.0), TY1, TX2, TY2)
    via("VDD_BB", "Metal4", "Metal5", (TX1 + TX2) // 2, (TY1 + TY2) // 2, nx=4, ny=3)
    # supply fills
    mbb_m4 = [r for r in boxes(mbb, "VDD_BB", "Metal4") if r.dy() > um(700) and r.dx() < um(6.0)]
    for k in range(1, 6):
        for sname in ("sup_bb_vdd_b%d" % k, "sup_bb_dvdd_b%d" % k):
            t, s = fill_tap(sname)
            xc = (t.xMin() + t.xMax()) // 2
            if s == "E":
                box("VDD_BB", m5, TX1 + um(1.0), t.yMin() + um(0.5), t.xMin() + um(2.0), t.yMax() - um(0.5))
            elif s == "N":
                box("VDD_BB", m5, t.xMin() + um(0.5), TY1 - um(0.0), t.xMax() - um(0.5), t.yMin() + um(2.0))
                via("VDD_BB", "Metal4", "Metal5", xc, (TY1 + TY2) // 2, nx=3, ny=3)
            else:  # south: up to y 490..498, across to the nearest macro VDD_BB Metal4 stripe, down to it on Metal4
                st = min(mbb_m4, key=lambda r: abs((r.xMin() + r.xMax()) // 2 - xc))
                sx = (st.xMin() + st.xMax()) // 2
                yj1, yj2 = mbbb.yMin() - um(10.0), mbbb.yMin() - um(2.0)
                box("VDD_BB", m5, t.xMin() + um(0.5), t.yMax() - um(2.0), t.xMax() - um(0.5), yj2)
                box("VDD_BB", m5, min(xc, sx) - um(2.0), yj1, max(xc, sx) + um(2.0), yj2)
                via("VDD_BB", "Metal4", "Metal5", sx, (yj1 + yj2) // 2, nx=1, ny=3)
                box("VDD_BB", m4, st.xMin(), yj1, st.xMax(), st.yMin() + um(3.0))
            print("B0 %s (%s row) -> VDD_BB" % (sname, s))
    # VSS: S19 (bb_dvss_s) -> Metal5 feeder into the macro's south VSS ring
    dp = insts["bb_dvss_s"]
    fb, s = core_boxes(dp, "DVSS", "Metal2")
    assert s == "S"
    f = nearest(fb, xc=(dp.getBBox().xMin() + dp.getBBox().xMax()) // 2)
    fx = (f.xMin() + f.xMax()) // 2
    vy = f.yMax() + um(7.5)
    ring_s = min([r for r in boxes(mbb, "VSS", "Metal5") if r.dx() > um(800)], key=lambda r: r.yMin())
    box("VSS", m2, fx - um(3.5), f.yMax() - um(1.0), fx + um(3.5), vy + um(3.5))
    via("VSS", "Metal2", "Metal5", fx, vy, nx=3, ny=2)
    box("VSS", m5, fx - um(4.0), vy - um(3.5), fx + um(4.0), ring_s.yMax())
    print("B0 VSS: bb_dvss_s finger x=%.2f -> Metal5 into the macro south VSS ring y=%.2f" % (fu(fx), fu(ring_s.yMax())))

    # =================================================================== B1 ua[5:0]
    wu, hu = um(2.0), um(1.0)
    for k in range(6):
        pname, mpin = "bb_ua[%d].pad" % k, "ua[%d]" % k
        ap = insts[pname]
        net = same_net(ap, "ASIG5V", mbb, mpin)
        pb, s = core_boxes(ap, "ASIG5V", "Metal2")
        f = nearest(pb, xc=(ap.getBBox().xMin() + ap.getBBox().xMax()) // 2)
        fx = (f.xMin() + f.xMax()) // 2
        q = boxes(mbb, mpin, "Metal2")[0]
        qx = (q.xMin() + q.xMax()) // 2
        # tracks above the GNSS ring zone; ua[5] starts inside the GNSS ring's x range, so it runs below the ring
        yt = um(380.0) if k == 5 else um(445.0 + 8.0 * k)
        box(net, m2, f.xMin(), f.yMax() - um(1.0), f.xMax(), yt + hu)
        if abs(fx - qx) < um(4.0):
            # pad and pin nearly in line (ua[0]): stay on Metal2 (two via arrays this close would merge)
            box(net, m2, min(fx, qx) - hu, yt - hu, max(fx, qx) + hu, yt + hu)
        else:
            via(net, "Metal2", "Metal3", fx, yt)
            box(net, m3, min(fx, qx) - hu, yt - hu, max(fx, qx) + hu, yt + hu)
            via(net, "Metal2", "Metal3", qx, yt)
        box(net, m2, qx - um(0.8), yt - hu, qx + um(0.8), q.yMin() - um(4.0))
        box(net, m2, q.xMin(), q.yMin() - um(5.0), q.xMax(), q.yMax())
        print("B1 %s: pad x=%.2f -> Metal3 y=%.1f -> macro pin x=%.2f" % (mpin, fu(fx), fu(yt), fu(qx)))

    # =================================================================== B2 NE555
    n555 = insts["i_ne555"]
    if net_of(n555, "vdd") != "VDD_555" or net_of(n555, "vss") != "VSS":
        raise SystemExit("[ERROR] NE555 supply pins")
    for sname in ("sup_555_vdd_c1", "sup_555_dvdd_c1"):
        for pn in ("VDD", "DVDD"):
            if net_of(insts[sname], pn) != "VDD_555":
                raise SystemExit("[ERROR] %s/%s is not on VDD_555" % (sname, pn))
    YB = um(2110.0)                                   # VDD_555 Metal3 bar (above the art and the NE555 pins)
    qv = boxes(n555, "vdd", "Metal2")[0]
    qvx, qvy = (qv.xMin() + qv.xMax()) // 2, (qv.yMin() + qv.yMax()) // 2
    fb, s = core_boxes(insts["n555_dvdd_pad"], "DVDD", "Metal2")
    assert s == "N"
    xs = []
    for f in fb:
        fxc = (f.xMin() + f.xMax()) // 2
        hx = min(f.dx() // 2, um(4.0))
        box("VDD_555", m2, fxc - hx, YB - um(1.5), fxc + hx, min(f.yMax(), f.yMin() + um(2.0)))
        via("VDD_555", "Metal2", "Metal3", fxc, YB, nx=2, ny=1)
        xs.append(fxc)
    taps = [fill_tap(sn)[0] for sn in ("sup_555_vdd_c1", "sup_555_dvdd_c1")]
    for t in taps:
        xc = (t.xMin() + t.xMax()) // 2
        box("VDD_555", m5, t.xMin() + um(0.5), YB - um(3.0), t.xMax() - um(0.5), t.yMin() + um(2.0))
        via("VDD_555", "Metal3", "Metal5", xc, YB, nx=3, ny=1)
        xs.append(xc)
    box("VDD_555", m3, min(xs) - um(4.0), YB - um(1.5), qvx + um(1.5), YB + um(1.5))
    box("VDD_555", m3, qvx - um(1.5), qvy - um(0.5), qvx + um(1.5), YB + um(1.5))
    via("VDD_555", "Metal2", "Metal3", qvx, qvy)
    print("B2 VDD_555: pad N7 (%d fingers) + fills c1 -> Metal3 bar y=%.1f -> vdd (%.2f, %.2f)" % (
        len(fb), fu(YB), fu(qvx), fu(qvy)))
    # vss -> GNSS VSS ring (north side, Metal3)
    qs = boxes(n555, "vss", "Metal2")[0]
    qsx, qsy = (qs.xMin() + qs.xMax()) // 2, (qs.yMin() + qs.yMax()) // 2
    via("VSS", "Metal2", "Metal3", qsx, qsy)
    rvs = ring["VSS"]["N"]
    box("VSS", m3, qsx - um(0.8), (rvs.yMin() + rvs.yMax()) // 2, qsx + um(0.8), qsy + um(0.8))
    print("B2 VSS: vss (%.2f, %.2f) -> Metal3 down to the GNSS VSS ring" % (fu(qsx), fu(qsy)))
    # signals: Metal3 up to a level, Metal3 across, Metal2 up to the pad
    levels = {"disch": 2134.0, "thresh": 2126.0, "ctrl": 2118.0, "trig": 2134.0, "out": 2126.0, "reset": 2118.0}
    for k, mpin in enumerate(("reset", "out", "trig", "disch", "thresh", "ctrl")):
        pname = "n555_sig[%d].pad" % k
        ap = insts[pname]
        net = same_net(ap, "ASIG5V", n555, mpin)
        q = boxes(n555, mpin, "Metal2")[0]
        qx, qy = (q.xMin() + q.xMax()) // 2, (q.yMin() + q.yMax()) // 2
        pb, s = core_boxes(ap, "ASIG5V", "Metal2")
        f = nearest(pb, xc=(ap.getBBox().xMin() + ap.getBBox().xMax()) // 2)
        fx = (f.xMin() + f.xMax()) // 2
        yl = um(levels[mpin])
        hh = um(0.8)
        via(net, "Metal2", "Metal3", qx, qy)
        box(net, m3, qx - hh, qy - hh, qx + hh, yl + hh)
        box(net, m3, min(qx, fx) - hh, yl - hh, max(qx, fx) + hh, yl + hh)
        via(net, "Metal2", "Metal3", fx, yl)
        box(net, m2, fx - hh, yl - hh, fx + hh, f.yMin() + um(1.0))
        print("B2 %s (%s): pin x=%.2f -> Metal3 y=%.1f -> pad x=%.2f" % (mpin, pname, fu(qx), levels[mpin], fu(fx)))

    # =================================================================== B3 inductor TEG
    ind = insts["i_ind_teg"]
    ib = ind.getBBox()
    # (pad, pin, y of the horizontal jog (bottom edge, um) or None for straight)
    # Keep both horizontal jogs (2108..2122 and 2126..2140) strictly below the VDD_BB Metal4 trunk (2142..2152)
    # so L9_P1 and L9_P2 have identical ~140 um2 (~4.9 fF) perpendicular crossings only.
    for pname, mpin, yj in (("ind_vss_pad", "VSS", None), ("ind_p2_pad", "L9_P2", 2108.0), ("ind_p1_pad", "L9_P1", 2126.0)):
        ap = insts[pname]
        net = same_net(ap, "ASIG5V", ind, mpin)
        q = boxes(ind, mpin, "Metal5")[0]
        pb, s = core_boxes(ap, "ASIG5V", "Metal5")
        assert s == "N"
        p = max(pb, key=lambda r: r.dx())
        pxc = (p.xMin() + p.xMax()) // 2
        qw = q.dx()
        if yj is None:
            box(net, m5, q.xMin(), q.yMin(), q.xMax(), p.yMin() + um(2.0))
        else:
            y1, y2 = um(yj), um(yj) + qw
            box(net, m5, q.xMin(), q.yMin(), q.xMax(), y2)
            box(net, m5, q.xMin(), y1, pxc + qw // 2, y2)
            box(net, m5, pxc - qw // 2, y1, pxc + qw // 2, p.yMin() + um(2.0))
        print("B3 %s (%s): TEG pin x=%.1f..%.1f -> pad x=%.1f%s" % (
            mpin, pname, fu(q.xMin()), fu(q.xMax()), fu(pxc), "" if yj is None else " (jog y=%.1f)" % yj))

    # =================================================================== C ports + self-check
    for pname, ppin in (("afe_w_pad", "RF"), ("afe_w_pad", "REFIN"), ("afe_w_pad", "AFCOUT"), ("afe_w_pad", "VCTRL"),
                        ("ind_vss_pad", "ASIG5V"), ("ind_p1_pad", "ASIG5V"), ("ind_p2_pad", "ASIG5V")):
        pad = insts[pname]
        net = pad.findITerm(ppin).getNet()
        for bt in net.getBTerms():
            if bt.getBPins():
                continue
            opening = max(boxes(pad, ppin, "Metal5"), key=lambda r: r.dx() * r.dy())
            bp = odb.dbBPin_create(bt)
            odb.dbBox_create(bp, m5, opening.xMin(), opening.yMin(), opening.xMax(), opening.yMax())
            bp.setPlacementStatus("FIRM")
            print("C port %s on %s/%s" % (bt.getName(), pname, ppin))

    bad = 0
    allb = existing + added
    na = len(existing)
    for i in range(na, len(allb)):
        n1, l1, a1, b1, c1, d1 = allb[i]
        for j in range(len(allb)):
            if j == i or (j >= na and j < i):
                continue
            n2, l2, a2, b2, c2, d2 = allb[j]
            if n1 == n2 or l1 != l2:
                continue
            sp = um(1.0)
            if a1 - sp < c2 and a2 < c1 + sp and b1 - sp < d2 and b2 < d1 + sp:
                print("[ERROR] %s: %s (%.2f,%.2f..%.2f,%.2f) within 1 um of %s (%.2f,%.2f..%.2f,%.2f)" % (
                    l1, n1, fu(a1), fu(b1), fu(c1), fu(d1), n2, fu(a2), fu(b2), fu(c2), fu(d2)))
                bad += 1
    if bad:
        raise SystemExit("[ERROR] self-check: %d shapes closer than 1 um to another net" % bad)
    print("self-check: %d new strap boxes, none within 1 um of another net's special wire (%d existing shapes)" % (
        len(added), na))
