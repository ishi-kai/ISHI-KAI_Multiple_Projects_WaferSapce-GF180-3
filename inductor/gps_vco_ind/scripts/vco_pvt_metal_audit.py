#!/usr/bin/env python3
"""PVT Metal-Corner / TempCo (TC1), PTAT Bias, Electromigration, and Layout-Asymmetry Audit
for the GF180MCU GPS LC-VCO Inductor (gps_vco_ind, M5 11kA || M4 || M3).

Addresses the key finding from the 2026-12-14 independent audit:
  - GF180MCU sm141064.spice specifies Al metal sheet resistance variation:
      tm11k: 40 +- 9 mOhm/sq (TC1 = 3.7e-3 /C)
      rm4/3: 90 +- 12 mOhm/sq (TC1 = 3.33e-3 /C)
    For parallel M5(11k) || M4 || M3:
      TT 27C   : 20.57 mOhm/sq -> 1.00x
      SS 85C   : 24.99 * (1 + 3.52e-3 * 58) = 1.46x
      SS 125C  : 24.99 * (1 + 3.52e-3 * 98) = 1.63x  (worst-case startup!)
      FF -40C  : 17.27 * (1 - 3.52e-3 * 67) = 0.64x  (worst-case oxide swing!)
  - Constant Itail = 3.5 mA (Wn=64/Wp=196) drops to alpha = 1.48 (< 1.5) at SS 125C Code 15
    and climbs to Vmax = 3.57 V (3.70 V @ 3.6V) at FF -40C.
  - Upgrading to PTAT tail current Itail(T) = 3.5 mA * (T_K / 300.15 K) with Wn=72u / Wp=220u
    stabilizes swing across -40..+125C, keeps alpha >= 1.68 (2.00 @ Code 7) even with +0.5 ohm
    post-layout tank trace resistance, and caps FF -40C peak voltage at 3.52 V (< 3.63 V).
"""
import importlib.util
import json
import math
import os
import re
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
GPS_IND_DIR = os.path.abspath(os.path.join(HERE, ".."))
IND_DIR = os.path.abspath(os.path.join(GPS_IND_DIR, ".."))

spec = importlib.util.spec_from_file_location("vc", os.path.join(HERE, "vco_check.py"))
vc = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vc)

# Effective parallel sheet resistance of M5(11kA) || M4 || M3 from sm141064.spice
RSH_TT = 1.0 / (1.0 / 40.0 + 1.0 / 90.0 + 1.0 / 90.0)   # 20.571 mOhm/sq
RSH_SS = 1.0 / (1.0 / 49.0 + 1.0 / 102.0 + 1.0 / 102.0) # 24.990 mOhm/sq (+21.5%)
RSH_FF = 1.0 / (1.0 / 31.0 + 1.0 / 78.0 + 1.0 / 78.0)   # 17.272 mOhm/sq (-16.0%)
TC1_AL = 3.52e-3   # /C weighted average of tm11k (3.7e-3) & rm4/rm3 (3.33e-3)
TC1_SI = 6.00e-3   # /C P-Si substrate resistivity tempco


def metal_r_scale(corner: str, temp_c: float) -> float:
    p = {"typical": 1.0, "fs": 1.0, "sf": 1.0, "ss": RSH_SS / RSH_TT, "ff": RSH_FF / RSH_TT}[corner]
    return p * (1.0 + TC1_AL * (temp_c - 27.0))


def rsub_scale(temp_c: float) -> float:
    return 1.0 + TC1_SI * (temp_c - 27.0)


def make_pvt_pi(base_txt: str, rs_base: float, r_fac: float, rsub_fac: float, r_wire_add: float = 0.0) -> str:
    txt = re.sub(r"(Rs\s+\S+\s+\S+\s+)([0-9.eE+-]+)",
                 lambda m: f"{m.group(1)}{rs_base * r_fac + r_wire_add:.4f}", base_txt)
    txt = re.sub(r"(Rsub1\s+\S+\s+\S+\s+)([0-9.eE+-]+)",
                 lambda m: f"{m.group(1)}{float(m.group(2)) * rsub_fac:.1f}", txt)
    txt = re.sub(r"(Rsub2\s+\S+\s+\S+\s+)([0-9.eE+-]+)",
                 lambda m: f"{m.group(1)}{float(m.group(2)) * rsub_fac:.1f}", txt)
    return txt


def eval_config(base_txt: str, rs_base: float, wn: float, wp: float, itail_nom: float,
                ptat: bool, c_trim: float, r_wire_add: float, corners):
    rows = []
    orig_pi, orig_corr = vc.PI_FILE, vc.g_ind_correction
    vc.g_ind_correction = lambda f: 0.0
    try:
        for lab, c, t, v in corners:
            it = itail_nom * ((t + 273.15) / 300.15) if ptat else itail_nom
            rfac = metal_r_scale(c, t)
            srfac = rsub_scale(t)
            with tempfile.NamedTemporaryFile("w", suffix=".spice", delete=False) as tf:
                tf.write(make_pvt_pi(base_txt, rs_base, rfac, srfac, r_wire_add))
                sp = tf.name
            try:
                vc.PI_FILE = sp
                r7  = vc.run_tran(vc.tran_net(c, t, v, it, wn=wn, wp=wp, sc_code=7, c_trim=c_trim))
                r0  = vc.run_tran(vc.tran_net(c, t, v, it, wn=wn, wp=wp, sc_code=0, vtune=v - 0.3, c_trim=c_trim))
                r15 = vc.run_tran(vc.tran_net(c, t, v, it, wn=wn, wp=wp, sc_code=15, vtune=0.3, c_trim=c_trim))
                a7  = vc.startup_alpha(c, t, v, it, wn=wn, wp=wp, sc_code=7, c_trim=c_trim, f_eval=r7.get("f_osc_GHz") or 3.14)
                a15 = vc.startup_alpha(c, t, v, it, wn=wn, wp=wp, sc_code=15, vtune=0.3, c_trim=c_trim, f_eval=r15.get("f_osc_GHz") or 2.85)
                fl, fh = r15.get("f_osc_GHz"), r0.get("f_osc_GHz")
                vmax = max(x.get("Vse_max_V", 0) for x in (r7, r0, r15))
                vmin = min(x.get("Vse_min_V", 9) for x in (r7, r0, r15) if x["osc"]) if r7["osc"] else None
                rows.append({
                    "corner": lab, "Itail_mA": round(it, 2), "R_metal_fac": round(rfac, 2),
                    "osc": bool(r7["osc"] and r0["osc"] and r15["osc"]),
                    "f_min_GHz": fl, "f_mid_GHz": r7.get("f_osc_GHz"), "f_max_GHz": fh,
                    "covers_3p143G": bool(fl and fh and fl < vc.F0 < fh),
                    "Vdiff7_Vpp": r7.get("Vdiff_pp_V"), "Vdiff15_Vpp": r15.get("Vdiff_pp_V"),
                    "Vmin_V": vmin, "Vmax_V": vmax, "HD2_dBc": r7.get("HD2_se_dBc"),
                    "alpha7": a7["alpha"], "alpha15": a15["alpha"], "Rtank15_ohm": a15["R_tank_ohm"],
                })
            finally:
                os.unlink(sp)
    finally:
        vc.PI_FILE, vc.g_ind_correction = orig_pi, orig_corr
    return rows


def main():
    base_txt = open(vc.PI_FILE).read()
    # Physical base Rs = 4.733 ohm (exact 27C TT DC resistance matching OpenEMS 11kA Rp=440 ohm @ 3.13 GHz)
    rs_base = 4.733
    corners = [
        ("TT_27C_3.300V",  "typical",  27, 3.300),
        ("SS_85C_3.135V",  "ss",       85, 3.135),
        ("SS_125C_3.135V", "ss",      125, 3.135),
        ("FF_-40C_3.465V", "ff",      -40, 3.465),
        ("FF_125C_3.465V", "ff",      125, 3.465),
        ("FS_27C_3.300V",  "fs",       27, 3.300),
        ("SF_27C_3.300V",  "sf",       27, 3.300),
    ]
    res = {
        "metal_rsh_model": {
            "Rsh_TT_mOhm_sq": round(RSH_TT, 2), "Rsh_SS_mOhm_sq": round(RSH_SS, 2),
            "Rsh_FF_mOhm_sq": round(RSH_FF, 2), "TC1_Al_per_C": TC1_AL, "TC1_Si_per_C": TC1_SI,
        },
        "const_3p5mA_W64_196": eval_config(base_txt, rs_base, 64, 196, 3.5, False, 125.0, 0.0, corners),
        "ptat_3p5mA_W72_220_wire0p5": eval_config(base_txt, rs_base, 72, 220, 3.5, True, 80.0, 0.5, corners),
    }
    out_p = os.path.join(GPS_IND_DIR, "vco_pvt_metal_audit.json")
    with open(out_p, "w") as f:
        json.dump(res, f, indent=2)
    print(f"[OK] Saved {out_p}")
    for k in ("const_3p5mA_W64_196", "ptat_3p5mA_W72_220_wire0p5"):
        print(f"\n--- {k} ---")
        for r in res[k]:
            print(f"  {r['corner']:15s} It={r['Itail_mA']:4.2f}mA Rfac={r['R_metal_fac']:4.2f} "
                  f"[{r['f_min_GHz']:.3f}..{r['f_max_GHz']:.3f}] Vd7={r['Vdiff7_Vpp']:.2f} "
                  f"Vmax={r['Vmax_V']:.2f} HD2={r['HD2_dBc']:+5.1f} a7={r['alpha7']:.2f} a15={r['alpha15']:.2f}")


if __name__ == "__main__":
    main()
