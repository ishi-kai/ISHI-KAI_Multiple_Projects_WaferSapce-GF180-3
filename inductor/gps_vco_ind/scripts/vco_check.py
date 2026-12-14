#!/usr/bin/env python3
"""Circuit-level check of the GPS LC-VCO inductor (gps_vco_ind) with GF180MCU 3.3 V models.

Complementary cross-coupled LC-VCO (the topology recommended in VERIFY_20261213_GEMINI.md for a 3.3 V
supply), 4-bit MIM switched-capacitor bank + cap_nmos_03v3_b varactor, ÷2 load 80 fF differential.
The inductor is the pi model that sim_openems.py fits to the 11kA 2-port EM result of gps_vco_ind.

Checks (CMOS textbook items):
  1. I-limited / V-limited bias sweep (TT)                       -> choose Itail
  2. start-up margin alpha = G_active / G_tank at every PVT corner (textbook alpha >= 3, never < 1.5)
  3. oscillation, tuning range and coverage of 3.142656 GHz at every PVT corner
     (supply 3.135 .. 3.465 V as in the chip README, -40 .. 125 C)
  4. peak voltage < 3.63 V (3.3 V oxide) and minimum voltage > -0.3 V (no junction forward bias)
  5. adjacent coarse-band overlap >= 20 % of a band
  6. supply pushing with 1 nH + 0.1 ohm + 20 pF supply
  7. Leeson phase-noise estimate at 1 MHz offset (VCO and LO = VCO/2)

The small helpers (mos_geom, run_tran_and_analyze) come from vco_sim/02_lcvco_verify.py.
"""
import importlib.util
import json
import math
import os
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ProcessPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
IND_DIR = os.path.abspath(os.path.join(HERE, "..", ".."))
spec = importlib.util.spec_from_file_location("g02", os.path.join(IND_DIR, "vco_sim", "02_lcvco_verify.py"))
g02 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g02)
mos_geom, run_tran = g02.mos_geom, g02.run_tran_and_analyze
PDK = g02.PDK_DIR

F0 = 3.142656  # GHz = 2 x 1571.328 MHz (VCO 48 x 16.368 MHz x 4 ... LO after ÷2)
PI_FILE = os.environ.get("PI_FILE", os.path.join(IND_DIR, "gps_vco_ind", "em", "gps_vco_ind_11k_2port_pi.spice"))
WN, WP = float(os.environ.get("WN", "64")), float(os.environ.get("WP", "196"))  # 64/196 um: alpha >= 2 at every corner (alpha_sweep.py)
C_LOAD_SE = 160.0  # fF per side (÷2 input + wiring, 80 fF differential)


S2P_FILE = os.environ.get("S2P_FILE", os.path.join(IND_DIR, "gps_vco_ind", "em", "gps_vco_ind_11k_2port.s2p"))


def g_ind_correction(f_ghz):
    """Re(Y_diff) of the EM .s2p minus Re(Y_diff) of the pi model at f_ghz [S].
    The pi model has a frequency-independent Rs fitted at 3.128 GHz, so it is optimistic away from it
    (Rp +9 % at 2.8 GHz). Adding this to G_tank makes alpha follow the EM loss instead."""
    import numpy as np
    import skrf as rf
    n = rf.Network(S2P_FILE)
    Y = n.y
    yd = (Y[:, 0, 0] + Y[:, 1, 1] - Y[:, 0, 1] - Y[:, 1, 0]) / 4
    g_em = float(np.interp(f_ghz * 1e9, n.f, yd.real))
    pi = pi_info()
    w = 2 * math.pi * f_ghz * 1e9
    y_ser = 1 / (pi["Rs"] + 1j * w * pi["Ls_nH"] * 1e-9) + 1j * w * pi["Cp_fF"] * 1e-15
    txt = open(PI_FILE).read()
    gv = lambda k: float(re.search(k + r"\s+\S+\s+\S+\s+([0-9.eE+-]+)", txt).group(1))
    cox, rsub, csub = gv("Cox1") * 1e-15, gv("Rsub1"), gv("Csub1") * 1e-15
    y_sh = 1 / (1 / (1j * w * cox) + 1 / (1 / rsub + 1j * w * csub))
    g_pi = (y_ser + y_sh / 2).real
    return g_em - g_pi


def pi_info(path=PI_FILE):
    txt = open(path).read()
    sub = re.search(r"\.subckt\s+(\S+)", txt).group(1)
    d = g02.parse_pi_spice(path)
    d["subckt"] = sub
    return d


def tank_lines(vdd, sc_code, vtune, c_trim):
    lines = [f"Vtune vt 0 DC {vtune:.3f}"]
    for i in range(16):
        lines.append(f"XVARP{i} vp vt cap_nmos_03v3_b c_length=0.5u c_width=5.0u")
        lines.append(f"XVARN{i} vn vt cap_nmos_03v3_b c_length=0.5u c_width=5.0u")
    for bit in range(4):
        mult = 1 << bit
        on = bool((sc_code >> bit) & 1)
        w_sw = 20.0 * mult
        nf_sw = max(4, int(round(w_sw / 5.0)))
        lines.append(f"Vsw{bit} ctrl{bit} 0 DC {vdd if on else 0.0:.3f}")
        lines.append(f"Vsd{bit} sdb{bit} 0 DC {0.0 if on else vdd:.3f}")
        for u in range(mult):
            lines.append(f"XCP{bit}_{u} vp scp{bit} cap_mim_2f0_m4m5_noshield c_length=5.0u c_width=5.0u")
            lines.append(f"XCN{bit}_{u} vn scn{bit} cap_mim_2f0_m4m5_noshield c_length=5.0u c_width=5.0u")
        lines.append(f"XMSW{bit} scp{bit} ctrl{bit} scn{bit} 0 nfet_03v3 {mos_geom(w_sw, nf_sw)} L=0.28u")
        lines.append(f"Rbp{bit} scp{bit} sdb{bit} 100k")
        lines.append(f"Rbn{bit} scn{bit} sdb{bit} 100k")
    if c_trim > 0:
        lines.append(f"Ctrim vp vn {c_trim:.2f}f")
    lines.append(f"Cloadp vp 0 {C_LOAD_SE:.1f}f")
    lines.append(f"Cloadn vn 0 {C_LOAD_SE:.1f}f")
    return "\n".join(lines)


def header(corner, temp):
    pc = corner if corner in ("typical", "ss", "ff") else "typical"
    return f""".include {PDK}/design.ngspice
.lib {PDK}/sm141064.ngspice {corner}
.lib {PDK}/sm141064.ngspice mimcap_{pc}
.lib {PDK}/sm141064.ngspice moscap_{pc}
.include {PI_FILE}
.temp {temp}"""


def core_lines(vdd, itail, wn, wp, pkg=False, kick=True):
    pi = pi_info()
    nf_n = max(4, int(round(wn / 4.5)) // 2 * 2)
    nf_p = max(8, int(round(wp / 5.0)) // 2 * 2)
    rg_n = max(0.5, 10.0 * (wn / nf_n) / (12.0 * 0.28 * nf_n))
    rg_p = max(0.5, 10.0 * (wp / nf_p) / (12.0 * 0.28 * nf_p))
    pwr = (f"Vdd_ext vdd_ext 0 DC {vdd}\nLpkg vdd_ext vdd_r 1n\nRpkg vdd_r vdd 0.1\nCdecap vdd 0 20p"
           if pkg else f"Vdd_ext vdd 0 DC {vdd}")
    s = f"""{pwr}
Iref vdd vb_tail DC {itail/10.0:.4f}m
XMref  vb_tail vb_tail 0 0 nfet_03v3 {mos_geom(12.0, 2)} L=0.80u
XMtail ntail   vb_tail 0 0 nfet_03v3 {mos_geom(120.0, 20)} L=0.80u
XLIND vp vn 0 {pi['subckt']}
Rgn1 vn gn1 {rg_n:.2f}
Rgn2 vp gn2 {rg_n:.2f}
XMN1 vp gn1 ntail 0 nfet_03v3 {mos_geom(wn, nf_n)} L=0.28u
XMN2 vn gn2 ntail 0 nfet_03v3 {mos_geom(wn, nf_n)} L=0.28u
Rgp1 vn gp1 {rg_p:.2f}
Rgp2 vp gp2 {rg_p:.2f}
XMP1 vp gp1 vdd vdd pfet_03v3 {mos_geom(wp, nf_p)} L=0.28u
XMP2 vn gp2 vdd vdd pfet_03v3 {mos_geom(wp, nf_p)} L=0.28u"""
    if kick:
        s += "\nIkick vp vn PULSE(0 100u 0.2n 10p 10p 100p 100n)"
    return s


def tran_net(corner="typical", temp=27.0, vdd=3.3, itail=3.5, wn=WN, wp=WP, sc_code=7, vtune=None,
             c_trim=0.0, pkg=False, t_stop=19.0):
    vtune = vdd / 2 if vtune is None else vtune
    return f"""* gps_vco_ind complementary LC-VCO {corner} {temp}C {vdd}V
{header(corner, temp)}
{core_lines(vdd, itail, wn, wp, pkg)}
{tank_lines(vdd, sc_code, vtune, c_trim)}
.control
set noaskquit
set num_threads=1
set wr_singlescale
set wr_vecnames
tran 12p {t_stop}n 0 12p uic
meas tran idd_ss AVG i(Vdd_ext) FROM=11n TO={t_stop}n
let idd_avg = -idd_ss * 1e3
echo "IDD_MA $&idd_avg"
wrdata __DAT_PATH__ v(vp) v(vn)
.endc
.end
"""


def run_sp(net):
    with tempfile.NamedTemporaryFile("w", suffix=".sp", delete=False) as f:
        f.write(net)
        p = f.name
    try:
        env = dict(os.environ, OMP_NUM_THREADS="1")
        return subprocess.run(["ngspice", "-b", p], capture_output=True, text=True, env=env).stdout
    finally:
        os.unlink(p)


def startup_alpha(corner="typical", temp=27.0, vdd=3.3, itail=3.5, wn=WN, wp=WP, sc_code=7, vtune=None, c_trim=0.0, f_eval=None):
    """alpha = G_active / G_tank at the DC operating point (small signal, differential).
    G_active = (gm_n + gm_p)/2 - (gds_n + gds_p)/2 of the two cross-coupled pairs.
    G_tank   = Re(Y_diff) of the passive tank (inductor pi model + SC bank + varactor + loads)
               at the oscillation frequency f_eval [GHz] (the passive tank alone resonates higher because the
               transistor capacitances are not in it), biased at the operating-point common-mode voltage."""
    vtune = vdd / 2 if vtune is None else vtune
    op = run_sp(f"""* op
{header(corner, temp)}
{core_lines(vdd, itail, wn, wp, kick=False)}
{tank_lines(vdd, sc_code, vtune, c_trim)}
.control
set noaskquit
op
echo "OPV $&v(vp) $&v(ntail)"
echo "OPN $&@m.xmn1.m0[gm] $&@m.xmn1.m0[gds] $&@m.xmn1.m0[id]"
echo "OPP $&@m.xmp1.m0[gm] $&@m.xmp1.m0[gds] $&@m.xmp1.m0[id]"
.endc
.end
""")
    try:
        vcm = float(re.search(r"OPV\s+(\S+)", op).group(1))
        gmn, gdsn, idn = [float(x) for x in re.search(r"OPN\s+(\S+)\s+(\S+)\s+(\S+)", op).groups()]
        gmp, gdsp, idp = [float(x) for x in re.search(r"OPP\s+(\S+)\s+(\S+)\s+(\S+)", op).groups()]
    except AttributeError:
        return None
    g_act = (gmn + gmp) / 2.0 - (gdsn + gdsp) / 2.0
    ac = run_sp(f"""* passive tank
{header(corner, temp)}
Vdd_ext vdd 0 DC {vdd}
Vcm cm 0 DC {vcm:.4f}
Rcp vp cm 1G
Rcn vn cm 1G
XLIND vp vn 0 {pi_info()['subckt']}
{tank_lines(vdd, sc_code, vtune, c_trim)}
Iac vn vp DC 0 AC 1
.control
set noaskquit
ac lin 801 2.0g 4.5g
let z = v(vp) - v(vn)
let y = 1 / z
let b = imag(y)
let gr = real(y)
meas ac f_res WHEN b=0 CROSS=1
meas ac g_res FIND gr AT=__FEVAL__
echo "TANK $&f_res $&g_res"
.endc
.end
""".replace("__FEVAL__", f"{f_eval}e9" if f_eval else "f_res"))
    m = re.search(r"TANK\s+(\S+)\s+(\S+)", ac)
    if not m:
        return None
    f_res, g_tank = float(m.group(1)), float(m.group(2))
    if f_eval:
        g_tank += g_ind_correction(f_eval)
    return {"Vcm_V": round(vcm, 3), "gm_n_mS": round(gmn * 1e3, 2), "gm_p_mS": round(gmp * 1e3, 2),
            "G_active_mS": round(g_act * 1e3, 3), "f_res_tank_GHz": round(f_res / 1e9, 4),
            "R_tank_ohm": round(1.0 / g_tank, 1), "alpha": round(g_act / g_tank, 2)}


def _tran(kw):
    r = run_tran(tran_net(**kw))
    return r


def par(jobs, n=6):
    with ProcessPoolExecutor(n) as ex:
        return list(ex.map(_tran, jobs))


def main():
    out = {"pi_model": pi_info(), "f0_GHz": F0}
    pi = out["pi_model"]
    L = pi["Ls_nH"] * 1e-9
    w0 = 2 * math.pi * F0 * 1e9
    print(f"pi model: Ls={pi['Ls_nH']} nH  Rs={pi['Rs']} ohm  -> Q(Ls,Rs)={w0*L/pi['Rs']:.2f}")

    # --- calibrate the fixed trim capacitor so that code 7 / Vtune = VDD/2 sits at F0 (TT 27C 3.3V, 3.5 mA)
    c_trim = 200.0
    for _ in range(3):
        r = run_tran(tran_net(itail=3.5, c_trim=c_trim))
        c_now = 1 / ((2 * math.pi * r["f_osc_GHz"] * 1e9) ** 2 * L) * 1e15
        c_tgt = 1 / (w0 ** 2 * L) * 1e15
        c_trim = max(0.0, c_trim + (c_now - c_tgt) * -1.0)
    r = run_tran(tran_net(itail=3.5, c_trim=c_trim))
    out["C_trim_fF"] = round(c_trim, 1)
    print(f"C_trim = {c_trim:.1f} fF  -> f(code7, TT) = {r['f_osc_GHz']} GHz")

    # --- 1. bias sweep (TT)
    its = [1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 5.0]
    res = par([dict(itail=i, c_trim=c_trim) for i in its])
    out["bias_sweep_TT"] = []
    print("\n1. bias sweep TT 27C 3.3V (code 7)")
    for i, r in zip(its, res):
        r["Itail_mA"] = i
        out["bias_sweep_TT"].append(r)
        if r["osc"]:
            print(f"  Itail {i:3.1f} mA: Idd {r['Idd_mA']:.2f} mA  f {r['f_osc_GHz']:.4f}  Vdiff {r['Vdiff_pp_V']:.2f} Vpp  "
                  f"Vse [{r['Vse_min_V']:.2f},{r['Vse_max_V']:.2f}]  HD2 {r['HD2_se_dBc']:+.1f} dBc")
        else:
            print(f"  Itail {i:3.1f} mA: no oscillation")

    itail = float(os.environ.get("ITAIL", "3.5"))
    out["Itail_design_mA"] = itail
    out["Wn_um"], out["Wp_um"] = WN, WP

    # --- 2./3./4. PVT corners
    corners = [("TT_27C_3.300V", "typical", 27, 3.3), ("SS_125C_3.135V", "ss", 125, 3.135),
               ("SS_85C_3.135V", "ss", 85, 3.135), ("SS_-40C_3.135V", "ss", -40, 3.135),
               ("FF_-40C_3.465V", "ff", -40, 3.465), ("FF_125C_3.465V", "ff", 125, 3.465),
               ("FS_27C_3.300V", "fs", 27, 3.3), ("SF_27C_3.300V", "sf", 27, 3.3),
               ("TT_-40C_3.300V", "typical", -40, 3.3), ("TT_125C_3.300V", "typical", 125, 3.3)]
    jobs = []
    for _, c, t, v in corners:
        base = dict(corner=c, temp=t, vdd=v, itail=itail, c_trim=c_trim)
        jobs += [dict(base, sc_code=7), dict(base, sc_code=0, vtune=v - 0.3), dict(base, sc_code=15, vtune=0.3)]
    res = par(jobs)
    out["pvt"] = []
    print(f"\n2-4. PVT corners, Itail = {itail} mA")
    for k, (lab, c, t, v) in enumerate(corners):
        mid, hi, lo = res[3 * k], res[3 * k + 1], res[3 * k + 2]
        a_mid = startup_alpha(c, t, v, itail, sc_code=7, c_trim=c_trim, f_eval=mid.get("f_osc_GHz") or F0)
        a_lo = startup_alpha(c, t, v, itail, sc_code=15, vtune=0.3, c_trim=c_trim, f_eval=lo.get("f_osc_GHz") or F0)
        fl, fh = lo.get("f_osc_GHz"), hi.get("f_osc_GHz")
        cover = bool(mid["osc"] and fl and fh and fl < F0 < fh)
        vmax = max(x.get("Vse_max_V", 0) for x in (mid, hi, lo))
        vmin = min(x.get("Vse_min_V", 9) for x in (mid, hi, lo) if x["osc"]) if mid["osc"] else None
        row = dict(corner=lab, osc_mid=mid["osc"], f_mid_GHz=mid.get("f_osc_GHz"), f_min_GHz=fl, f_max_GHz=fh,
                   covers_f0=cover, margin_low_pct=round((F0 - fl) / F0 * 100, 1) if fl else None,
                   margin_high_pct=round((fh - F0) / F0 * 100, 1) if fh else None,
                   Vdiff_pp_mid=mid.get("Vdiff_pp_V"), Vmax_V=vmax, Vmin_V=vmin, HD2_mid_dBc=mid.get("HD2_se_dBc"),
                   Idd_mA=mid.get("Idd_mA"), alpha_code7=a_mid and a_mid["alpha"], alpha_code15=a_lo and a_lo["alpha"],
                   R_tank_code7_ohm=a_mid and a_mid["R_tank_ohm"], R_tank_code15_ohm=a_lo and a_lo["R_tank_ohm"])
        out["pvt"].append(row)
        print(f"  {lab:15s} osc={mid['osc']!s:5s} range [{fl}, {fh}] GHz cover={cover!s:5s} "
              f"(-{row['margin_low_pct']}%/+{row['margin_high_pct']}%)  Vdiff {row['Vdiff_pp_mid']} Vpp  "
              f"V [{vmin}, {vmax}]  HD2 {row['HD2_mid_dBc']}  alpha {row['alpha_code7']}/{row['alpha_code15']}  "
              f"Rtank {row['R_tank_code7_ohm']}/{row['R_tank_code15_ohm']}")

    # --- 5. coarse-band overlap (TT)
    codes = list(range(16))
    jobs = []
    for cd in codes:
        jobs += [dict(itail=itail, c_trim=c_trim, sc_code=cd, vtune=0.3), dict(itail=itail, c_trim=c_trim, sc_code=cd, vtune=3.0)]
    res = par(jobs)
    bands = []
    for k, cd in enumerate(codes):
        a, b = res[2 * k].get("f_osc_GHz"), res[2 * k + 1].get("f_osc_GHz")
        bands.append({"code": cd, "f_lo_GHz": min(a, b) if a and b else None, "f_hi_GHz": max(a, b) if a and b else None})
    ovl = []
    for k in range(15):
        b0, b1 = bands[k], bands[k + 1]   # code k is higher in frequency than code k+1
        if None in (b0["f_lo_GHz"], b1["f_hi_GHz"]):
            ovl.append(None); continue
        ov = (b1["f_hi_GHz"] - b0["f_lo_GHz"]) / (b0["f_hi_GHz"] - b0["f_lo_GHz"]) * 100
        ovl.append(round(ov, 1))
    out["bands_TT"] = bands
    out["overlap_pct_TT"] = ovl
    print("\n5. coarse bands TT (code: f_lo..f_hi GHz), overlap with the next code [% of band]")
    for k, b in enumerate(bands):
        print(f"  code {b['code']:2d}: {b['f_lo_GHz']} .. {b['f_hi_GHz']}" + (f"   overlap {ovl[k]}%" if k < 15 else ""))

    # --- 6. supply pushing with package
    res = par([dict(itail=itail, c_trim=c_trim, vdd=v, pkg=True) for v in (3.135, 3.3, 3.465)], n=3)
    kpush = (res[2]["f_osc_GHz"] - res[0]["f_osc_GHz"]) * 1000 / (3.465 - 3.135)
    out["K_push_MHz_per_V"] = round(kpush, 1)
    print(f"\n6. supply pushing (1 nH + 0.1 ohm + 20 pF): {kpush:+.1f} MHz/V")

    # --- 7. Leeson phase noise estimate (TT, code 7)
    tt = out["pvt"][0]
    a = startup_alpha(itail=itail, c_trim=c_trim, f_eval=tt["f_mid_GHz"])
    r_tank = a["R_tank_ohm"]
    v_amp = tt["Vdiff_pp_mid"] / 2.0
    p_sig = v_amp ** 2 / (2 * r_tank)
    q_tank = r_tank / (w0 * L)
    kT = 1.380649e-23 * 300
    pn = {}
    for F in (2.0, 4.0):
        Lpn = 10 * math.log10(2 * F * kT / p_sig * (F0 * 1e9 / (2 * q_tank * 1e6)) ** 2)
        pn[f"F={F:.0f}"] = {"VCO_dBcHz_1MHz": round(Lpn, 1), "LO_div2_dBcHz_1MHz": round(Lpn - 6.02, 1)}
    out["phase_noise_leeson"] = {"R_tank_ohm": r_tank, "Q_tank": round(q_tank, 2), "V_amp_diff_V": round(v_amp, 3),
                                 "P_sig_mW": round(p_sig * 1e3, 3), **pn}
    print(f"\n7. Leeson (TT, code 7): R_tank {r_tank} ohm, Q_tank {q_tank:.2f}, Vamp {v_amp:.2f} V -> {pn}")

    p = os.path.join(IND_DIR, "gps_vco_ind", "vco_check_results.json")
    json.dump(out, open(p, "w"), indent=1)
    print(f"\n[OK] {p}")


if __name__ == "__main__":
    main()
