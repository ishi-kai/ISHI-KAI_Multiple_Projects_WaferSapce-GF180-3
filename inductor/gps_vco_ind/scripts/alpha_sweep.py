"""Start-up margin alpha and tuning range vs device size / tail current; gps_vco_ind vs the TEG L3 coil.
Run once per inductor with PI_FILE / S2P_FILE set (defaults: gps_vco_ind)."""
import sys, os, json, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import vco_check as v
F0 = v.F0
L = v.pi_info()["Ls_nH"] * 1e-9
rows = []
for wn, wp, it in [(48, 148, 3.5), (48, 148, 4.0), (64, 196, 3.5), (64, 196, 4.0), (80, 245, 4.0)]:
    # trim so that code 7 is at F0 at TT
    ct = 200.0
    for _ in range(3):
        r = v.run_tran(v.tran_net(itail=it, wn=wn, wp=wp, c_trim=ct))
        if not r["osc"]:
            break
        ct = max(0.0, ct + 1 / ((2 * math.pi * F0 * 1e9) ** 2 * L) * 1e15 - 1 / ((2 * math.pi * r["f_osc_GHz"] * 1e9) ** 2 * L) * 1e15)
    jobs = [dict(corner="ss", temp=125, vdd=3.135, itail=it, wn=wn, wp=wp, c_trim=ct, sc_code=15, vtune=0.3),
            dict(corner="ff", temp=-40, vdd=3.465, itail=it, wn=wn, wp=wp, c_trim=ct, sc_code=15, vtune=0.3),
            dict(corner="ff", temp=-40, vdd=3.465, itail=it, wn=wn, wp=wp, c_trim=ct, sc_code=0, vtune=3.165),
            dict(itail=it, wn=wn, wp=wp, c_trim=ct)]
    ss, fflo, ffhi, tt = v.par(jobs, n=4)
    a_ss = v.startup_alpha("ss", 125, 3.135, it, wn, wp, sc_code=15, vtune=0.3, c_trim=ct, f_eval=ss.get("f_osc_GHz") or 2.83)
    a_tt = v.startup_alpha(itail=it, wn=wn, wp=wp, c_trim=ct, f_eval=tt.get("f_osc_GHz") or F0)
    row = dict(Wn=wn, Wp=wp, Itail=it, C_trim=round(ct, 1), alpha_TT_code7=a_tt["alpha"], alpha_SS125_code15=a_ss["alpha"],
               ff_m40_fmin=fflo.get("f_osc_GHz"), ff_m40_fmax=ffhi.get("f_osc_GHz"), ff_Vmax=max(fflo.get("Vse_max_V", 0), ffhi.get("Vse_max_V", 0)),
               tt_Vdiff=tt.get("Vdiff_pp_V"), tt_Idd=tt.get("Idd_mA"), tt_HD2=tt.get("HD2_se_dBc"))
    row["ff_low_margin_pct"] = round((F0 - row["ff_m40_fmin"]) / F0 * 100, 1) if row["ff_m40_fmin"] else None
    rows.append(row)
    print(row, flush=True)
tag = os.environ.get("TAG", "gps_vco_ind")
json.dump(rows, open(os.path.join(v.IND_DIR, "gps_vco_ind", f"alpha_sweep_{tag}.json"), "w"), indent=1)
