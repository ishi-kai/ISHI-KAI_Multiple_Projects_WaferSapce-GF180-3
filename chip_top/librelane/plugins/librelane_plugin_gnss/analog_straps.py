"""odbpy: GNSS AFE analog/supply straps + Multi-Project (megabytebeat_macro, ne555_core, teg7p) straps."""
import odb
from reader import click_odb, click

MACRO = "i_chip_core.i_afe"
PWR_PAIRS = [
    ("afe_rf_pad", "VDDA", "VDDA"),
    ("afe_rf_pad", "VDDV", "VDDV"),
    ("afe_rf_pad", "VSS", "VSS"),
    ("afe_rf_pad", "RF", "RFIN"),
    ("afe_aux_pad", "VDDA", "VDDA"),
    ("afe_aux_pad", "VDDV", "VDDV"),
]
SIGS = [
    ("afe_rf_pad", "VCTRL", "VCTRL"),
    ("afe_aux_pad", "AFCOUT", "AFCOUT"),
]
OPENING_PORTS = [
    ("afe_rf_pad", "RF"),
    ("afe_rf_pad", "VCTRL"),
    ("afe_aux_pad", "REFIN"),
    ("afe_aux_pad", "AFCOUT"),
]


def boxes(inst, pin, layer):
    t = inst.getTransform()
    out = []
    for mp in inst.getMaster().findMTerm(pin).getMPins():
        for b in mp.getGeometry():
            if b.getTechLayer().getName() != layer:
                continue
            p1, p2 = odb.Point(b.xMin(), b.yMin()), odb.Point(b.xMax(), b.yMax())
            t.apply(p1); t.apply(p2)
            out.append(odb.Rect(min(p1.x(), p2.x()), min(p1.y(), p2.y()), max(p1.x(), p2.x()), max(p1.y(), p2.y())))
    return out


@click.command()
@click_odb
def main(reader):
    block = reader.block
    u = block.getDbUnitsPerMicron()

    def um(v):
        return int(round(v * u))

    m2 = reader.tech.findLayer("Metal2")
    m3 = reader.tech.findLayer("Metal3")
    m4 = reader.tech.findLayer("Metal4")
    m5 = reader.tech.findLayer("Metal5")
    via2 = reader.tech.findVia("Via2_2X2_0_60_10_60_V_H") or reader.tech.findVia("Via2_VH")
    via3 = None
    via4_2x2 = None
    for v in reader.tech.getVias():
        if via3 is None and v.getName().startswith("Via3_2X2"):
            via3 = v
        if via4_2x2 is None and v.getName().startswith("Via4_2X2"):
            via4_2x2 = v
    if via2 is None or via3 is None or via4_2x2 is None:
        raise SystemExit("[ERROR] missing tech vias: via2=%s via3=%s via4_2x2=%s" % (via2, via3, via4_2x2))

    mac = block.findInst(MACRO)
    if mac is None:
        raise SystemExit("[ERROR] %s not found" % MACRO)
    rows = list(block.getRows())
    y0 = min(r.getOrigin()[1] for r in rows)
    rh = rows[0].getSite().getHeight()

    def row_above(y):
        k = -(-(y - y0) // rh)
        return y0 + k * rh

    insts = {i.getName().replace("\\", ""): i for i in block.getInsts()}
    global PWR_PAIRS, SIGS, OPENING_PORTS
    one_block = "afe_n_pad" in insts
    if one_block:
        PWR_PAIRS = [("afe_n_pad", "VDDA", "VDDA"), ("afe_n_pad", "VDDV", "VDDV"),
                     ("afe_n_pad", "VSS", "VSS"), ("afe_n_pad", "RF", "RFIN")]
        SIGS = [("afe_n_pad", "REFIN", "REFIN"), ("afe_n_pad", "AFCOUT", "AFCOUT")]
        OPENING_PORTS = [("afe_n_pad", "RF"), ("afe_n_pad", "REFIN"), ("afe_n_pad", "AFCOUT")]
    swires = {}

    def get_swire(net):
        if not net.isSpecial():
            net.setSpecial()
        if net.getName() not in swires:
            swires[net.getName()] = odb.dbSWire_create(net, "ROUTED")
        return swires[net.getName()]

    # =========================================================================
    # PART A: GNSS AFE rev.5c (North half — UNCHANGED + sup_vdd_es/sup_dvdd_es)
    # =========================================================================

    # 1. Straight Metal2 power & RF straps (afe_n_pad -> i_afe)
    for pname, ppin, mpin in PWR_PAIRS:
        pad = insts.get(pname)
        if pad is None:
            raise SystemExit("[ERROR] pad %s not found" % pname)
        net = pad.findITerm(ppin).getNet()
        if net is None or mac.findITerm(mpin).getNet() is None or \
                net.getName() != mac.findITerm(mpin).getNet().getName():
            raise SystemExit("[ERROR] %s/%s and %s/%s are not on one net" % (pname, ppin, MACRO, mpin))
        pb = boxes(pad, ppin, "Metal2")
        ymin = min(r.yMin() for r in pb)
        pb = [r for r in pb if r.yMin() == ymin]
        mb = boxes(mac, mpin, "Metal2")
        sw = get_swire(net)
        n = 0
        for p in pb:
            for q in mb:
                x1, x2 = max(p.xMin(), q.xMin()), min(p.xMax(), q.xMax())
                if x2 - x1 < um(1.0) or q.yMax() > p.yMin():
                    continue
                yb = row_above(q.yMax())
                if yb > q.yMax() and yb - q.yMax() < x2 - x1:
                    odb.dbSBox_create(sw, m2, x1, yb, x2, p.yMax(), "STRIPE")
                    odb.dbSBox_create(sw, m2, x1, q.yMax(), x2, yb, "STRIPE")
                else:
                    odb.dbSBox_create(sw, m2, x1, q.yMax(), x2, p.yMax(), "STRIPE")
                n += 1
        print("strap %s (%s/%s): %d Metal2 boxes (pad %d pins, macro %d pins)" % (
            net.getName(), pname, ppin, n, len(pb), len(mb)))
        if n == 0:
            raise SystemExit("[ERROR] no strap for %s (%s/%s)" % (net.getName(), pname, ppin))

    # 2. Analog signal pads (REFIN, AFCOUT) -> macro pins
    for pname, ppin, mpin in SIGS:
        ap = insts.get(pname)
        if ap is None:
            raise SystemExit("[ERROR] pad %s not found" % pname)
        net = ap.findITerm(ppin).getNet()
        if net is None or mac.findITerm(mpin).getNet() is None or \
                net.getName() != mac.findITerm(mpin).getNet().getName():
            raise SystemExit("[ERROR] %s/%s and %s/%s are not on one net" % (pname, ppin, MACRO, mpin))
        pb = boxes(ap, ppin, "Metal2")
        ymin = min(r.yMin() for r in pb)
        pb = [r for r in pb if r.yMin() == ymin]
        q = boxes(mac, mpin, "Metal2")[0]
        sw = get_swire(net)
        yb = row_above(q.yMax())
        over = [p for p in pb if min(p.xMax(), q.xMax()) - max(p.xMin(), q.xMin()) > 0]
        if over:
            x1, x2 = max(over[0].xMin(), q.xMin()), min(over[0].xMax(), q.xMax())
            odb.dbSBox_create(sw, m2, x1, yb, x2, over[0].yMax(), "STRIPE")
            odb.dbSBox_create(sw, m2, x1, q.yMax(), x2, yb, "STRIPE")
            print("strap %s (%s/%s): straight" % (net.getName(), pname, ppin))
            continue
        p = min(pb, key=lambda r: abs((r.xMin() + r.xMax()) // 2 - (q.xMin() + q.xMax()) // 2))
        w = q.xMax() - q.xMin()
        yh = yb + 2 * rh
        odb.dbSBox_create(sw, m2, q.xMin(), q.yMax(), q.xMax(), yh, "STRIPE")
        odb.dbSBox_create(sw, m2, min(q.xMin(), p.xMin()), yh, max(q.xMax(), p.xMax()), yh + w, "STRIPE")
        odb.dbSBox_create(sw, m2, p.xMin(), yh + w, p.xMax(), p.yMax(), "STRIPE")
        print("strap %s (%s/%s): dogleg" % (net.getName(), pname, ppin))

    # 2b. REFIN (0p5x0p5 fallback)
    if not one_block:
        ap = insts.get("afe_aux_pad")
        rnet = ap.findITerm("REFIN").getNet()
        rpb = boxes(ap, "REFIN", "Metal2")
        rymin = min(r.yMin() for r in rpb)
        rpb = [r for r in rpb if r.yMin() == rymin]
        p = max(rpb, key=lambda r: r.xMax())
        q = boxes(mac, "REFIN", "Metal3")[0]
        sw = get_swire(rnet)
        y_j = q.yMax() + um(3.0)
        h = p.xMax() - p.xMin()
        odb.dbSBox_create(sw, m2, p.xMin(), y_j, p.xMax(), p.yMax(), "STRIPE")
        odb.dbSBox_create(sw, via2, (p.xMin() + p.xMax()) // 2, y_j + h // 2, "STRIPE")
        odb.dbSBox_create(sw, m3, p.xMin(), y_j, q.xMax(), y_j + h, "STRIPE")
        odb.dbSBox_create(sw, m3, q.xMin(), q.yMin(), q.xMax(), y_j + h, "STRIPE")

    # 2c. slot 0p5x1: VCTRL
    vp = insts.get("vctrl_pad")
    if one_block and vp is not None:
        vnet = vp.findITerm("ASIG5V").getNet()
        if vnet is None or mac.findITerm("VCTRL").getNet() is None or \
                vnet.getName() != mac.findITerm("VCTRL").getNet().getName():
            raise SystemExit("[ERROR] vctrl_pad/ASIG5V and %s/VCTRL are not on one net" % MACRO)
        vpb = boxes(vp, "ASIG5V", "Metal2")
        xin = max(r.xMax() for r in vpb)
        p = max([r for r in vpb if r.xMax() == xin], key=lambda r: r.yMax())
        q = boxes(mac, "VCTRL", "Metal2")[0]
        sw = get_swire(vnet)
        w = p.yMax() - p.yMin()
        xa = xin + um(0.5); xb = xa + w
        y_j = max(r.getOrigin()[1] for r in rows) + rh + um(1.5)
        qc = (q.xMin() + q.xMax()) // 2
        odb.dbSBox_create(sw, m2, xin - um(1.0), p.yMin(), xb, p.yMax(), "STRIPE")
        odb.dbSBox_create(sw, m2, xa, p.yMin(), xb, y_j + w, "STRIPE")
        odb.dbSBox_create(sw, via2, (xa + xb) // 2, y_j + w // 2, "STRIPE")
        odb.dbSBox_create(sw, m3, xa, y_j, qc + w // 2, y_j + w, "STRIPE")
        odb.dbSBox_create(sw, via2, qc, y_j + w // 2, "STRIPE")
        odb.dbSBox_create(sw, m2, qc - w // 2, q.yMax(), qc + w // 2, y_j + w, "STRIPE")
        print("strap %s (vctrl_pad/ASIG5V): M2->M3->M2" % vnet.getName())

    # 2d. GNSS supply fills (sup_vdd_* and sup_dvdd_*, including East #22 sup_vdd_es / sup_dvdd_es)
    gnss_m5_shapes = []
    sups = sorted(n for n in insts if n.startswith("sup_vdd_") or n.startswith("sup_dvdd_"))
    if sups:
        dnet = block.findNet("VDD")
        via4_pdn = None
        for v in block.getVias():
            if v.getName().startswith("via4_5_10000_10000_4_4"):
                via4_pdn = v
        if via4_pdn is None:
            raise SystemExit("[ERROR] no PDN Via4 4x4 master (via4_5_10000_10000_4_4_*) to reuse")
        rings = []
        for net_name in ("VDD", "VSS"):
            onet = block.findNet(net_name)
            for sw0 in onet.getSWires():
                for b in sw0.getWires():
                    if b.isVia():
                        continue
                    ln = b.getTechLayer().getName()
                    if net_name == "VDD" and ln == "Metal4" and b.getDY() > um(1000) and b.getDX() >= um(9.9):
                        rings.append(b)
                    if ln == "Metal5":
                        gnss_m5_shapes.append((net_name, b.xMin(), b.yMin(), b.xMax(), b.yMax()))
        sw = odb.dbSWire_create(dnet, "ROUTED")
        margin = um(3.0)
        for sname in sups:
            si = insts[sname]
            tpin = "DVDD" if sname.startswith("sup_dvdd_") else "VDD"
            for pn in ("VDD", "DVDD"):
                if si.findITerm(pn).getNet() is None or si.findITerm(pn).getNet().getName() != "VDD":
                    raise SystemExit("[ERROR] %s/%s is not on VDD" % (sname, pn))
            sb = boxes(si, tpin, "Metal5")
            bb = si.getBBox()
            west = bb.xMin() < block.getDieArea().xMax() // 2
            tap = max(sb, key=lambda r: r.xMax()) if west else min(sb, key=lambda r: r.xMin())
            ring = min(rings, key=lambda r: abs((r.xMin() + r.xMax()) // 2 - (tap.xMin() + tap.xMax()) // 2))
            if not (ring.yMin() < tap.yMin() and tap.yMax() < ring.yMax()):
                raise SystemExit("[ERROR] %s is outside the VDD core ring span" % sname)
            x1, x2 = (tap.xMax() - um(2.0), ring.xMax()) if west else (ring.xMin(), tap.xMin() + um(2.0))
            for nn, ox1, oy1, ox2, oy2 in gnss_m5_shapes:
                if x1 - margin < ox2 and ox1 < x2 + margin and tap.yMin() - margin < oy2 and oy1 < tap.yMax() + margin:
                    raise SystemExit("[ERROR] supply jumper %s is closer than 3 um to a %s Metal5 shape" % (sname, nn))
            odb.dbSBox_create(sw, m5, x1, tap.yMin(), x2, tap.yMax(), "STRIPE")
            odb.dbSBox_create(sw, via4_pdn, (ring.xMin() + ring.xMax()) // 2, (tap.yMin() + tap.yMax()) // 2, "STRIPE")
            print("supply fill %s: Metal5 jumper x %.2f..%.2f y %.2f..%.2f -> %s on GNSS VDD ring" % (
                sname, x1 / u, x2 / u, tap.yMin() / u, tap.yMax() / u, via4_pdn.getName()))
        for sname in sups:
            si = insts[sname]
            tpin = "DVDD" if sname.startswith("sup_dvdd_") else "VDD"
            sb = boxes(si, tpin, "Metal5")
            west = si.getBBox().xMin() < block.getDieArea().xMax() // 2
            tap = max(sb, key=lambda r: r.xMax()) if west else min(sb, key=lambda r: r.xMin())
            ring = min(rings, key=lambda r: abs((r.xMin() + r.xMax()) // 2 - (tap.xMin() + tap.xMax()) // 2))
            x1, x2 = (tap.xMax() - um(2.0), ring.xMax()) if west else (ring.xMin(), tap.xMin() + um(2.0))
            gnss_m5_shapes.append(("VDD", x1, tap.yMin(), x2, tap.yMax()))

    # 2e. GNSS test pads (tpad[0..4])
    TEST = [("tpad[0].pad", "ATI"), ("tpad[1].pad", "ATQ"), ("tpad[2].pad", "AMUX"),
            ("tpad[3].pad", "VBGT"), ("tpad[4].pad", "IBIAS")]
    if one_block and TEST[0][0] in insts:
        mb = mac.getBBox(); w = um(1.2); h = w // 2
        nside = {"W": 0, "E": 0}
        for pname, mpin in TEST:
            pad = insts[pname]; net = pad.findITerm("ASIG5V").getNet()
            if net is None or mac.findITerm(mpin).getNet() is None or net.getName() != mac.findITerm(mpin).getNet().getName():
                raise SystemExit("[ERROR] %s/ASIG5V and %s/%s net mismatch" % (pname, MACRO, mpin))
            q = boxes(mac, mpin, "Metal4")[0]
            pb = boxes(pad, "ASIG5V", "Metal2")
            west = pad.getBBox().xMin() < mb.xMin()
            side = "W" if west else "E"; k = nside[side]; nside[side] += 1
            xin = max(r.xMax() for r in pb) if west else min(r.xMin() for r in pb)
            fing = [r for r in pb if (r.xMax() if west else r.xMin()) == xin]
            yc = (pad.getBBox().yMin() + pad.getBBox().yMax()) // 2
            f = min(fing, key=lambda r: abs((r.yMin() + r.yMax()) // 2 - yc)); fy = (f.yMin() + f.yMax()) // 2
            qy = (q.yMin() + q.yMax()) // 2
            xh = (mb.xMin() - um(3.0 + 2.5 * k)) if west else (mb.xMax() + um(3.0 + 2.5 * k))
            sw = get_swire(net)
            x1, x2 = (xh - h, q.xMax()) if west else (q.xMin(), xh + h)
            odb.dbSBox_create(sw, m4, x1, qy - h, x2, qy + h, "STRIPE")
            odb.dbSBox_create(sw, via3, xh, qy, "STRIPE")
            odb.dbSBox_create(sw, m3, xh - h, qy - h, xh + h, qy + h, "STRIPE")
            odb.dbSBox_create(sw, via2, xh, qy, "STRIPE")
            ym = y0 + ((fy - y0) // rh) * rh + rh // 2
            odb.dbSBox_create(sw, m2, xh - h, min(qy, ym) - h, xh + h, max(qy, ym) + h, "STRIPE")
            odb.dbSBox_create(sw, via2, xh, ym, "STRIPE")
            xp = (xin + um(1.0)) if west else (xin - um(1.0))
            odb.dbSBox_create(sw, m2, min(xin, xp) - h, f.yMin(), max(xin, xp) + h, f.yMax(), "STRIPE")
            odb.dbSBox_create(sw, m2, xp - h, min(ym - h, f.yMin()), xp + h, max(ym + h, f.yMax()), "STRIPE")
            odb.dbSBox_create(sw, m3, min(xp, xh) - h, ym - h, max(xp, xh) + h, ym + h, "STRIPE")
            odb.dbSBox_create(sw, via2, xp, ym, "STRIPE")
            print("test strap %s (%s -> %s/%s): y=%.2f" % (net.getName(), pname, MACRO, mpin, ym / u))

    # =========================================================================
    # PART B: MULTI-PROJECT SOUTH HALF (megabytebeat_macro, ne555_core, teg7p)
    # =========================================================================
    south_boxes = []  # (net_name, layer_name, x1, y1, x2, y2) for strict overlap check

    def add_box(sw, net_name, layer, x1, y1, x2, y2):
        xa, xb = min(x1, x2), max(x1, x2)
        ya, yb = min(y1, y2), max(y1, y2)
        odb.dbSBox_create(sw, layer, xa, ya, xb, yb, "STRIPE")
        south_boxes.append((net_name, layer.getName(), xa, ya, xb, yb))

    def verify_pin_net(inst_name, pin_name, expected_net):
        ii = insts.get(inst_name)
        if ii is None:
            raise SystemExit("[ERROR] expected instance %s not found" % inst_name)
        it = ii.findITerm(pin_name)
        if it is None or it.getNet() is None or it.getNet().getName() != expected_net:
            got = None if (it is None or it.getNet() is None) else it.getNet().getName()
            raise SystemExit("[ERROR] power-domain mismatch: %s/%s is on %s (expected %s)" % (
                inst_name, pin_name, got, expected_net))

    def get_tap_box(sname):
        si = insts[sname]
        tpin = "DVDD" if "_dvdd_" in sname else "VDD"
        sb = boxes(si, tpin, "Metal5")
        west = si.getBBox().xMin() < block.getDieArea().xMax() // 2
        return max(sb, key=lambda r: r.xMax()) if west else min(sb, key=lambda r: r.xMin()), west

    def tap_side_dvss(sw_vss, pad_name, trunk_xc, y_target_um):
        dp = insts[pad_name]
        fb = boxes(dp, "DVSS", "Metal2")
        west = dp.getBBox().xMin() < block.getDieArea().xMax() // 2
        xin = max(r.xMax() for r in fb) if west else min(r.xMin() for r in fb)
        fings = [r for r in fb if (r.xMax() if west else r.xMin()) == xin]
        yt = um(y_target_um)
        f = min(fings, key=lambda r: abs((r.yMin() + r.yMax()) // 2 - yt))
        fy1, fy2 = f.yMin(), f.yMax()
        fyc = (fy1 + fy2) // 2
        x_a = min(xin - um(1.0), trunk_xc - um(3.5)) if west else min(trunk_xc - um(3.5), xin)
        x_b = max(trunk_xc + um(3.5), xin) if west else max(xin + um(1.0), trunk_xc + um(3.5))
        add_box(sw_vss, "VSS", m2, x_a, fy1, x_b, fy2)
        vx_a, vx_b = trunk_xc - um(3.5), trunk_xc + um(3.5)
        vy_a, vy_b = fyc - um(3.5), fyc + um(3.5)
        add_box(sw_vss, "VSS", m3, vx_a, vy_a, vx_b, vy_b)
        add_box(sw_vss, "VSS", m4, vx_a, vy_a, vx_b, vy_b)
        add_box(sw_vss, "VSS", m5, vx_a, min(vy_a, um(y_target_um - 4.0)), vx_b, max(vy_b, um(y_target_um + 4.0)))
        for dx in (-1.8, 0.0, 1.8):
            for dy in (-1.8, 1.8):
                odb.dbSBox_create(sw_vss, via2, trunk_xc + um(dx), fyc + um(dy), "STRIPE")
                odb.dbSBox_create(sw_vss, via3, trunk_xc + um(dx), fyc + um(dy), "STRIPE")
                odb.dbSBox_create(sw_vss, via4_2x2, trunk_xc + um(dx), fyc + um(dy), "STRIPE")
        print("  VSS side tap %s -> M5 trunk x=%.2f y=%.2f" % (pad_name, trunk_xc / u, fyc / u))
        return fyc

    mbb = insts.get("i_megabytebeat")
    n555 = insts.get("i_ne555")
    ind = insts.get("i_ind_teg")

    # Verify GNSS southmost East VSS pad (#22) stays on GNSS VDD!
    if "gnss_dvss_e_s" in insts:
        verify_pin_net("gnss_dvss_e_s", "VDD", "VDD")
        verify_pin_net("gnss_dvss_e_s", "DVDD", "VDD")

    # -------------------------------------------------------------------------
    # B1. Project 1: ttgf-megabytebeat (ishikai-run3-rc5, [520.0, 460.0])
    # -------------------------------------------------------------------------
    if mbb is not None:
        print("=== Multi-project B1: megabytebeat_macro (ishikai-run3-rc5) ===")
        verify_pin_net("i_megabytebeat", "VDD_BB", "VDD_BB")
        verify_pin_net("i_megabytebeat", "VSS", "VSS")
        for sname in ("sup_bb_vdd_sw", "sup_bb_dvdd_sw", "sup_bb_vdd_mw", "sup_bb_dvdd_mw",
                      "sup_bb_vdd_se", "sup_bb_dvdd_se", "sup_bb_vdd_me", "sup_bb_dvdd_me"):
            verify_pin_net(sname, "VDD", "VDD_BB")
            verify_pin_net(sname, "DVDD", "VDD_BB")
        verify_pin_net("bb_dvdd_pad", "DVDD", "VDD_BB")
        for pname in ("bb_dvss_s", "bb_dvss_w", "bb_clk_pad", "bb_rst_n_pad", "bb_ena_pad",
                      "bb_step_in_pad", "bb_step_mode_pad", "bb_t_reset_pad",
                      "bb_grain_up_pad", "bb_grain_down_pad",
                      "bb_adc_en_pad", "bb_needle_en_pad", "bb_track_up_pad", "bb_track_down_pad"):
            verify_pin_net(pname, "VDD", "VDD_BB")
            verify_pin_net(pname, "DVDD", "VDD_BB")
        for k in range(6):
            verify_pin_net("bb_ua[%d].pad" % k, "VDD", "VDD_BB")
            verify_pin_net("bb_ua[%d].pad" % k, "DVDD", "VDD_BB")

        vdd_bb_net = block.findNet("VDD_BB")
        vss_net = block.findNet("VSS")
        sw_bb = get_swire(vdd_bb_net)
        sw_vss = get_swire(vss_net)

        mbb_vdd_m5 = boxes(mbb, "VDD_BB", "Metal5")
        mbb_vss_m5 = boxes(mbb, "VSS", "Metal5")
        if not mbb_vdd_m5 or not mbb_vss_m5:
            raise SystemExit("[ERROR] i_megabytebeat missing VDD_BB/VSS Metal5 pins")

        # B1a. West VDD_BB M5 trunk (x=382..394) joining sup_bb_{vdd,dvdd}_{sw,mw} -> macro West VDD_BB M5 stripes
        wx1, wx2 = um(382.0), um(394.0)
        wy_min, wy_max = 10**12, -10**12
        for sname in ("sup_bb_vdd_sw", "sup_bb_dvdd_sw", "sup_bb_vdd_mw", "sup_bb_dvdd_mw"):
            tap, west = get_tap_box(sname)
            assert west
            add_box(sw_bb, "VDD_BB", m5, tap.xMax() - um(2.0), tap.yMin(), wx2, tap.yMax())
            wy_min = min(wy_min, tap.yMin())
            wy_max = max(wy_max, tap.yMax())
        add_box(sw_bb, "VDD_BB", m5, wx1, wy_min, wx2, wy_max)

        n_w_vdd = 0
        for st in mbb_vdd_m5:
            yc = (st.yMin() + st.yMax()) // 2
            if (um(555.0) <= yc <= um(760.0)) or (um(1160.0) <= yc <= um(1210.0)):
                add_box(sw_bb, "VDD_BB", m5, wx1, st.yMin(), st.xMin() + um(4.0), st.yMax())
                n_w_vdd += 1
        assert n_w_vdd >= 4, "Expected >=4 West VDD_BB stripe taps, got %d" % n_w_vdd
        print("  VDD_BB West trunk (x=382..394): %d M5 taps into i_megabytebeat" % n_w_vdd)

        # B1b. East VDD_BB jumpers: tap t1/t2 strictly inside each supply fill's own y-span (never crossing into neighbor DVSS at x>=1560!),
        #      bridge vertically strictly outside padring (x=1550..1558), then run West into macro East VDD_BB M5 stripes.
        for seg, s_vdd, s_dvdd, y_tgt in [
            ("se", "sup_bb_vdd_se", "sup_bb_dvdd_se", 568.0),
            ("me", "sup_bb_vdd_me", "sup_bb_dvdd_me", 1048.0),
        ]:
            t1, w1 = get_tap_box(s_vdd)
            t2, w2 = get_tap_box(s_dvdd)
            assert not w1 and not w2
            st = min(mbb_vdd_m5, key=lambda r: abs((r.yMin() + r.yMax()) // 2 - um(y_tgt)))
            bx1, bx2 = um(1550.0), um(1558.0)  # strictly clear of East padring x=1560 (DVSS rail at 1561.61)!
            add_box(sw_bb, "VDD_BB", m5, bx1, t1.yMin(), t1.xMin() + um(2.0), t1.yMax())
            add_box(sw_bb, "VDD_BB", m5, bx1, t2.yMin(), t2.xMin() + um(2.0), t2.yMax())
            y_lo = min(t1.yMin(), t2.yMin(), st.yMin())
            y_hi = max(t1.yMax(), t2.yMax(), st.yMax())
            add_box(sw_bb, "VDD_BB", m5, bx1, y_lo, bx2, y_hi)
            add_box(sw_bb, "VDD_BB", m5, st.xMax() - um(4.0), st.yMin(), bx2, st.yMax())
            print("  VDD_BB East %s jumper: M5 bridge x=1550..1558 y=%.2f..%.2f -> macro stripe y=%.2f..%.2f" % (
                seg, y_lo / u, y_hi / u, st.yMin() / u, st.yMax() / u))

        # B1c. West VSS feeder (x=408..418, y=870..1060): bb_dvss_w (#69) M2 under VDD_BB M5 -> Via2/3/4 -> macro West VSS M5 stripes
        vss_wx1, vss_wx2 = um(408.0), um(418.0)
        tap_side_dvss(sw_vss, "bb_dvss_w", (vss_wx1 + vss_wx2) // 2, 962.0)
        vy_lo, vy_hi = 10**12, -10**12
        n_w_vss = 0
        for st in mbb_vss_m5:
            yc = (st.yMin() + st.yMax()) // 2
            if um(865.0) <= yc <= um(1065.0):
                add_box(sw_vss, "VSS", m5, vss_wx1, st.yMin(), st.xMin() + um(4.0), st.yMax())
                vy_lo = min(vy_lo, st.yMin())
                vy_hi = max(vy_hi, st.yMax())
                n_w_vss += 1
        assert n_w_vss >= 3, "Expected >=3 West VSS stripe taps, got %d" % n_w_vss
        add_box(sw_vss, "VSS", m5, vss_wx1, vy_lo, vss_wx2, vy_hi)
        print("  VSS West feeder (x=408..418): %d M5 taps into i_megabytebeat" % n_w_vss)

        # B1d. South VSS feeder (bb_dvss_s #4, x~899): M2 finger -> Via2/3/4 at y=384.5 -> M5 North OVER bb_ua M3 into macro South VSS M5 ring
        dp_s = insts["bb_dvss_s"]
        fb_s = boxes(dp_s, "DVSS", "Metal2")
        ymax_s = max(r.yMax() for r in fb_s)
        fings_s = [r for r in fb_s if r.yMax() == ymax_s]
        xc_s = (dp_s.getBBox().xMin() + dp_s.getBBox().xMax()) // 2
        f_s = min(fings_s, key=lambda r: abs((r.xMin() + r.xMax()) // 2 - xc_s))
        fxc_s = (f_s.xMin() + f_s.xMax()) // 2
        vyc_s = ymax_s + um(7.5)  # ~383.5 um, strictly south of bb_ua M3 tracks (y>=400)
        bot_vss_ring = min(mbb_vss_m5, key=lambda r: r.yMin())
        add_box(sw_vss, "VSS", m2, fxc_s - um(3.5), ymax_s - um(1.0), fxc_s + um(3.5), vyc_s + um(3.5))
        add_box(sw_vss, "VSS", m3, fxc_s - um(3.5), vyc_s - um(3.5), fxc_s + um(3.5), vyc_s + um(3.5))
        add_box(sw_vss, "VSS", m4, fxc_s - um(3.5), vyc_s - um(3.5), fxc_s + um(3.5), vyc_s + um(3.5))
        add_box(sw_vss, "VSS", m5, fxc_s - um(4.0), vyc_s - um(3.5), fxc_s + um(4.0), bot_vss_ring.yMax())
        for dx in (-1.8, 0.0, 1.8):
            for dy in (-1.8, 1.8):
                odb.dbSBox_create(sw_vss, via2, fxc_s + um(dx), vyc_s + um(dy), "STRIPE")
                odb.dbSBox_create(sw_vss, via3, fxc_s + um(dx), vyc_s + um(dy), "STRIPE")
                odb.dbSBox_create(sw_vss, via4_2x2, fxc_s + um(dx), vyc_s + um(dy), "STRIPE")
        print("  VSS South feeder bb_dvss_s: x=%.2f via stack y=%.2f -> M5 to macro South VSS ring y=%.2f" % (
            fxc_s / u, vyc_s / u, bot_vss_ring.yMax() / u))

        # B1e. bb_ua[0..5]: South asig_5p0 -> M2 vertical -> Via2 -> M3 horizontal -> Via2 -> M2 vertical into macro ua[k] (Metal2)
        w_ua = um(2.0); h_ua = w_ua // 2
        for k in range(6):
            pname = "bb_ua[%d].pad" % k
            mpin = "ua[%d]" % k
            ap = insts[pname]
            net = ap.findITerm("ASIG5V").getNet()
            if net is None or mbb.findITerm(mpin).getNet() is None or \
                    net.getName() != mbb.findITerm(mpin).getNet().getName():
                raise SystemExit("[ERROR] %s/ASIG5V and i_megabytebeat/%s net mismatch" % (pname, mpin))
            pb = boxes(ap, "ASIG5V", "Metal2")
            ymax = max(r.yMax() for r in pb)
            fings = [r for r in pb if r.yMax() == ymax]
            xc_pad = (ap.getBBox().xMin() + ap.getBBox().xMax()) // 2
            f = min(fings, key=lambda r: abs((r.xMin() + r.xMax()) // 2 - xc_pad))
            fx = (f.xMin() + f.xMax()) // 2
            q = boxes(mbb, mpin, "Metal2")[0]
            qx = (q.xMin() + q.xMax()) // 2
            y_trk = um(400.0 + 8.0 * k)  # 400..440 um, 100% clear of bb_dvss_s stack (380..387) and macro (460)
            sw = get_swire(net)
            add_box(sw, net.getName(), m2, f.xMin(), ymax - um(1.0), f.xMax(), y_trk + h_ua)
            odb.dbSBox_create(sw, via2, fx, y_trk, "STRIPE")
            add_box(sw, net.getName(), m3, min(fx, qx) - h_ua, y_trk - h_ua, max(fx, qx) + h_ua, y_trk + h_ua)
            odb.dbSBox_create(sw, via2, qx, y_trk, "STRIPE")
            # M2 vertical up to macro Metal2 pin (1.6 um pad around via, tapering to pin width at y=456..q.yMax)
            add_box(sw, net.getName(), m2, qx - um(0.8), y_trk - h_ua, qx + um(0.8), um(456.0))
            add_box(sw, net.getName(), m2, q.xMin(), um(455.0), q.xMax(), q.yMax())
            print("  bb_ua[%d]: pad x=%.2f -> M3 y=%.2f -> macro M2 pin x=%.2f" % (k, fx / u, y_trk / u, qx / u))

    # -------------------------------------------------------------------------
    # B2. Project 2: NE555 (ne555_core at [1340.0, 1340.0], SE GND #11 on VDD_555)
    # -------------------------------------------------------------------------
    if n555 is not None:
        print("=== Multi-project B2: ne555_core (VDD_555 + SE GND #11) ===")
        verify_pin_net("i_ne555", "vdd", "VDD_555")
        verify_pin_net("i_ne555", "vss", "VSS")
        for sname in ("sup_555_vdd_se", "sup_555_dvdd_se", "sup_555_vdd_e", "sup_555_dvdd_e"):
            verify_pin_net(sname, "VDD", "VDD_555")
            verify_pin_net(sname, "DVDD", "VDD_555")
        verify_pin_net("n555_dvdd_pad", "DVDD", "VDD_555")
        verify_pin_net("n555_dvss_se", "VDD", "VDD_555")
        verify_pin_net("n555_dvss_se", "DVDD", "VDD_555")
        for k in range(6):
            verify_pin_net("n555_sig[%d].pad" % k, "VDD", "VDD_555")
            verify_pin_net("n555_sig[%d].pad" % k, "DVDD", "VDD_555")

        vdd_555_net = block.findNet("VDD_555")
        vss_net = block.findNet("VSS")
        sw_555 = get_swire(vdd_555_net)
        sw_vss = get_swire(vss_net)

        # B2a. East VDD_555 trunk (x=1532..1540): sup_555_{vdd,dvdd}_se (y=871..890) -> M5 -> M4 under sup_bb_*_me (y=1007..1073) -> M5 -> sup_555_{vdd,dvdd}_e (y=1479..1498) -> West M5 to i_ne555/vdd
        t_se1, _ = get_tap_box("sup_555_vdd_se")
        t_se2, _ = get_tap_box("sup_555_dvdd_se")
        t_e1, _ = get_tap_box("sup_555_vdd_e")
        t_e2, _ = get_tap_box("sup_555_dvdd_e")
        x555_1, x555_2 = um(1532.0), um(1540.0)
        x555_c = (x555_1 + x555_2) // 2
        y_se_lo, y_se_hi = min(t_se1.yMin(), t_se2.yMin()), max(t_se1.yMax(), t_se2.yMax())
        y_e_lo, y_e_hi = min(t_e1.yMin(), t_e2.yMin()), max(t_e1.yMax(), t_e2.yMax())
        # Tap SE supply fills (#11 segment) individually (strictly inside each cell's y-span!) into East VDD_555 trunk
        add_box(sw_555, "VDD_555", m5, x555_1, t_se1.yMin(), t_se1.xMin() + um(2.0), t_se1.yMax())
        add_box(sw_555, "VDD_555", m5, x555_1, t_se2.yMin(), t_se2.xMin() + um(2.0), t_se2.yMax())
        add_box(sw_555, "VDD_555", m5, x555_1, y_se_lo, x555_2, um(1016.0))
        # Step down to Metal4 (y=1007..1073) to pass cleanly UNDER sup_bb_{vdd,dvdd}_me M5 (y=1033..1052)
        add_box(sw_555, "VDD_555", m4, x555_1, um(1007.0), x555_2, um(1073.0))
        for vy_u in (1010.0, 1013.5, 1066.5, 1070.0):
            for vx_d in (-1.8, 1.8):
                odb.dbSBox_create(sw_555, via4_2x2, x555_c + um(vx_d), um(vy_u), "STRIPE")
        # Resume M5 North to sup_555_{vdd,dvdd}_e (tapped individually)
        add_box(sw_555, "VDD_555", m5, x555_1, um(1064.0), x555_2, y_e_hi)
        add_box(sw_555, "VDD_555", m5, x555_1, t_e1.yMin(), t_e1.xMin() + um(2.0), t_e1.yMax())
        add_box(sw_555, "VDD_555", m5, x555_1, t_e2.yMin(), t_e2.xMin() + um(2.0), t_e2.yMax())

        # Feed i_ne555/vdd (x=1340..1341, y=1522.8..1523.8) from y_e_lo..y_e_hi via West M5 -> via stack at x=1336.5 -> M2 East
        q_vdd = boxes(n555, "vdd", "Metal2")[0]
        qv_y = (q_vdd.yMin() + q_vdd.yMax()) // 2
        vx_555 = q_vdd.xMin() - um(3.5)  # 1336.5 um, cleanly west of i_ne555
        add_box(sw_555, "VDD_555", m5, vx_555 - um(2.0), y_e_lo, x555_2, y_e_hi)
        add_box(sw_555, "VDD_555", m5, vx_555 - um(2.0), min(y_e_lo, qv_y - um(2.0)), vx_555 + um(2.0), max(y_e_hi, qv_y + um(2.0)))
        odb.dbSBox_create(sw_555, via4_2x2, vx_555, qv_y, "STRIPE")
        add_box(sw_555, "VDD_555", m4, vx_555 - um(1.2), qv_y - um(1.2), vx_555 + um(1.2), qv_y + um(1.2))
        odb.dbSBox_create(sw_555, via3, vx_555, qv_y, "STRIPE")
        add_box(sw_555, "VDD_555", m3, vx_555 - um(1.2), qv_y - um(1.2), vx_555 + um(1.2), qv_y + um(1.2))
        odb.dbSBox_create(sw_555, via2, vx_555, qv_y, "STRIPE")
        add_box(sw_555, "VDD_555", m2, vx_555 - um(0.6), q_vdd.yMin(), q_vdd.xMax(), q_vdd.yMax())
        print("  VDD_555: SE(#11 y=%.1f..%.1f) -> M4 bridge -> E(#15 y=%.1f..%.1f) -> i_ne555/vdd (%.2f, %.2f)" % (
            y_se_lo / u, y_se_hi / u, y_e_lo / u, y_e_hi / u, vx_555 / u, qv_y / u))

        # B2b. East VSS trunk (x=1510..1518): n555_dvss_se (#11) M2 under VDD_555 M5 -> Via2/3/4 -> M5 -> M4 under sup_bb_*_me -> M5 -> M3 North under VDD_555 M5 -> i_ne555/vss
        evss_1, evss_2 = um(1510.0), um(1518.0)
        evss_c = (evss_1 + evss_2) // 2
        fyc_se = tap_side_dvss(sw_vss, "n555_dvss_se", evss_c, 813.0)
        add_box(sw_vss, "VSS", m5, evss_1, min(fyc_se - um(3.5), um(809.0)), evss_2, um(1016.0))
        # Step down to Metal4 (y=1007..1073) to pass cleanly UNDER sup_bb_{vdd,dvdd}_me M5
        add_box(sw_vss, "VSS", m4, evss_1, um(1007.0), evss_2, um(1073.0))
        for vy_u in (1010.0, 1013.5, 1066.5, 1070.0):
            for vx_d in (-1.8, 1.8):
                odb.dbSBox_create(sw_vss, via4_2x2, evss_c + um(vx_d), um(vy_u), "STRIPE")
        # Resume M5 North to y=1322 (20 um south of i_ne555) -> West to qsx -> Via4/3 -> M3 North under VDD_555 M5 -> Via2 -> i_ne555/vss
        q_vss = boxes(n555, "vss", "Metal2")[0]
        qsx = (q_vss.xMin() + q_vss.xMax()) // 2
        qsy = (q_vss.yMin() + q_vss.yMax()) // 2
        y_turn = um(1322.0)
        add_box(sw_vss, "VSS", m5, evss_1, um(1064.0), evss_2, y_turn + um(3.0))
        add_box(sw_vss, "VSS", m5, qsx - um(2.0), y_turn - um(3.0), evss_2, y_turn + um(3.0))
        odb.dbSBox_create(sw_vss, via4_2x2, qsx, y_turn, "STRIPE")
        add_box(sw_vss, "VSS", m4, qsx - um(1.5), y_turn - um(1.5), qsx + um(1.5), y_turn + um(1.5))
        odb.dbSBox_create(sw_vss, via3, qsx, y_turn, "STRIPE")
        add_box(sw_vss, "VSS", m3, qsx - um(0.8), y_turn - um(1.2), qsx + um(0.8), qsy + um(0.8))
        odb.dbSBox_create(sw_vss, via2, qsx, qsy, "STRIPE")
        print("  VSS (ne555): n555_dvss_se(#11) -> M4 bridge -> M5 y=%.1f -> M3 north -> i_ne555/vss (%.2f, %.2f)" % (
            y_turn / u, qsx / u, qsy / u))

        # B2c. 6 NE555 signals: planar non-crossing Metal3 L-shapes (rightmost pin -> lowest pad #16)
        n555_map = [
            ("n555_sig[0].pad", "reset"),
            ("n555_sig[1].pad", "out"),
            ("n555_sig[2].pad", "trig"),
            ("n555_sig[3].pad", "disch"),
            ("n555_sig[4].pad", "thresh"),
            ("n555_sig[5].pad", "ctrl"),
        ]
        w_555 = um(1.6); h_555 = w_555 // 2
        for pname, mpin in n555_map:
            ap = insts[pname]
            net = ap.findITerm("ASIG5V").getNet()
            if net is None or n555.findITerm(mpin).getNet() is None or \
                    net.getName() != n555.findITerm(mpin).getNet().getName():
                raise SystemExit("[ERROR] %s/ASIG5V and i_ne555/%s net mismatch" % (pname, mpin))
            q = boxes(n555, mpin, "Metal2")[0]
            qx, qy = (q.xMin() + q.xMax()) // 2, (q.yMin() + q.yMax()) // 2
            pb = boxes(ap, "ASIG5V", "Metal2")
            xin = min(r.xMin() for r in pb)
            fings = [r for r in pb if r.xMin() == xin]
            yc = (ap.getBBox().yMin() + ap.getBBox().yMax()) // 2
            f = min(fings, key=lambda r: abs((r.yMin() + r.yMax()) // 2 - yc))
            fy = (f.yMin() + f.yMax()) // 2
            xp = xin - um(2.0)
            sw = get_swire(net)
            odb.dbSBox_create(sw, via2, qx, qy, "STRIPE")
            add_box(sw, net.getName(), m3, qx - h_555, qy - h_555, qx + h_555, fy + h_555)
            add_box(sw, net.getName(), m3, qx - h_555, fy - h_555, xp + h_555, fy + h_555)
            odb.dbSBox_create(sw, via2, xp, fy, "STRIPE")
            add_box(sw, net.getName(), m2, xp - h_555, f.yMin(), xin + um(1.0), f.yMax())
            print("  n555 %s (%s): macro (%.2f, %.2f) -> M3 L -> pad y=%.2f" % (
                mpin, pname, qx / u, qy / u, fy / u))

    # -------------------------------------------------------------------------
    # B3. Project 3: Inductor TEG teg7p_L9_open_short_gr_open (R270 at [450, 1650])
    #     3 pure planar Metal5 straps -> West pad_noEMC #59 (VSS), #60 (L9_P1), #61 (L9_P2)
    # -------------------------------------------------------------------------
    if ind is not None:
        print("=== Multi-project B3: teg7p_L9_open_short_gr_open (3x pad_noEMC, planar Metal5) ===")
        # (pad_name, macro_pin, pad_y1_um, pad_y2_um, vert_x1_um, vert_x2_um)
        ind_plan = [
            ("ind_vss_pad", "VSS",   2452.0, 2458.0, 424.0, 432.0),  # 6.15 um south of GNSS lowest M5 (2464.15)
            ("ind_p1_pad",  "L9_P1", 2326.0, 2340.0, 404.0, 416.0),  # 38.7 um north of L9 text
            ("ind_p2_pad",  "L9_P2", 2174.0, 2188.0, 382.0, 396.0),  # 24.7 um south of L9 text
        ]
        for pname, mpin, py1_u, py2_u, vx1_u, vx2_u in ind_plan:
            ap = insts[pname]
            net = ap.findITerm("ASIG5V").getNet()
            if net is None or ind.findITerm(mpin).getNet() is None or \
                    net.getName() != ind.findITerm(mpin).getNet().getName():
                raise SystemExit("[ERROR] %s/ASIG5V and i_ind_teg/%s net mismatch" % (pname, mpin))
            q = boxes(ind, mpin, "Metal5")[0]
            pb = boxes(ap, "ASIG5V", "Metal5")
            p_core = max(pb, key=lambda r: r.xMax())
            sw = get_swire(net)
            py1, py2 = um(py1_u), um(py2_u)
            vx1, vx2 = um(vx1_u), um(vx2_u)
            assert p_core.yMin() <= py1 and py2 <= p_core.yMax(), \
                "%s y=%.1f..%.1f outside pad M5 %.1f..%.1f" % (pname, py1_u, py2_u, p_core.yMin() / u, p_core.yMax() / u)
            # Horizontal from pad_noEMC core M5 -> vertical jog -> horizontal into teg7p M5 rim (stopping 0.3 um outside L37/0)
            qx_end = q.xMax() - um(0.3)
            add_box(sw, net.getName(), m5, p_core.xMin() + um(2.0), py1, vx2, py2)
            add_box(sw, net.getName(), m5, vx1, min(py1, q.yMin()), vx2, max(py2, q.yMax()))
            add_box(sw, net.getName(), m5, vx1, q.yMin(), qx_end, q.yMax())
            OPENING_PORTS.append((pname, "ASIG5V"))
            print("  ind %s (%s): planar M5 pad y=%.1f..%.1f -> vert x=%.1f..%.1f -> macro (%.1f..%.1f, %.1f..%.1f)" % (
                mpin, pname, py1_u, py2_u, vx1_u, vx2_u, q.xMin() / u, qx_end / u, q.yMin() / u, q.yMax() / u))

    # 3. Top-level BTerm ports on custom pad blocks (RF, REFIN, AFCOUT, ind_vss_PAD, ind_p1_PAD, ind_p2_PAD)
    for pname, ppin in OPENING_PORTS:
        pad = insts.get(pname)
        if pad is None:
            continue
        net = pad.findITerm(ppin).getNet()
        for bt in net.getBTerms():
            if bt.getBPins():
                continue
            opening = max(boxes(pad, ppin, "Metal5"), key=lambda r: r.dx() * r.dy())
            bp = odb.dbBPin_create(bt)
            odb.dbBox_create(bp, m5, opening.xMin(), opening.yMin(), opening.xMax(), opening.yMax())
            bp.setPlacementStatus("FIRM")
            print("port %s placed on %s/%s pad opening %s" % (bt.getName(), pname, ppin, opening))

    # 4. Self-check: ZERO same-layer overlaps among south-half straps AND >= 1.6 um clearance from GNSS M5!
    overlaps = 0
    for i in range(len(south_boxes)):
        n1, l1, x1a, y1a, x1b, y1b = south_boxes[i]
        for j in range(i + 1, len(south_boxes)):
            n2, l2, x2a, y2a, x2b, y2b = south_boxes[j]
            if n1 == n2 or l1 != l2:
                continue
            if x1a < x2b and x2a < x1b and y1a < y2b and y2a < y1b:
                print("[ERROR] SAME-LAYER OVERLAP %s: %s (%.2f,%.2f..%.2f,%.2f) vs %s (%.2f,%.2f..%.2f,%.2f)" % (
                    l1, n1, x1a / u, y1a / u, x1b / u, y1b / u, n2, x2a / u, y2a / u, x2b / u, y2b / u))
                overlaps += 1
        if l1 == "Metal5":
            m5_clr = um(1.6)
            for gn, gx1, gy1, gx2, gy2 in gnss_m5_shapes:
                if gn == n1:
                    continue
                if x1a - m5_clr < gx2 and gx1 < x1b + m5_clr and y1a - m5_clr < gy2 and gy1 < y1b + m5_clr:
                    print("[ERROR] M5 CLEARANCE < 1.6 um: %s (%.2f,%.2f..%.2f,%.2f) vs GNSS %s (%.2f,%.2f..%.2f,%.2f)" % (
                        n1, x1a / u, y1a / u, x1b / u, y1b / u, gn, gx1 / u, gy1 / u, gx2 / u, gy2 / u))
                    overlaps += 1
    if overlaps:
        raise SystemExit("[ERROR] %d same-layer overlaps/M5 clearance violations detected!" % overlaps)
    print("self-check: 0 same-layer overlaps across %d south-half strap boxes (and >=1.6 um clear of all %d GNSS M5 shapes)" % (
        len(south_boxes), len(gnss_m5_shapes)))


if __name__ == "__main__":
    main()
