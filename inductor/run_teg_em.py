#!/usr/bin/env python3
"""Batch OpenEMS 3D FDTD runner & verifier for all 7 LC-VCO Inductor TEG DUTs.

Uses --mesh-cell 2.0 um (< S/sqrt(2) = 2.12 um for S=3.0 um) to prevent FDTD Cartesian
diagonal staircase turn-to-turn shorting, and verifies extracted L_diff against Mohan's
analytical estimate for every DUT.
"""
import argparse
import glob
import json
import os
import subprocess
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))


def main():
    p = argparse.ArgumentParser(description="Run OpenEMS 3D EM simulations for all TEG DUTs")
    p.add_argument("--teg-dir", default=os.path.join(SCRIPT_DIR, "teg"))
    p.add_argument("--metal-options", default="11k,30k", help="Comma-separated: 11k,30k")
    p.add_argument("--mode", choices=["2port", "diff"], default="2port")
    p.add_argument("--mesh-cell", type=float, default=2.0, help="XY core mesh cell in um (<= 2.0 for S=3 um)")
    p.add_argument("--nr-ts", type=int, default=130000, help="Max FDTD timesteps (default 130000)")
    p.add_argument("--f-stop", type=float, default=20.0, help="Stop frequency in GHz")
    p.add_argument("--f-target", type=float, default=3.143, help="Target LC-VCO frequency in GHz")
    p.add_argument("--skip-existing", action="store_true", help="Skip DUTs whose valid EM JSON already exists")
    args = p.parse_args()

    bare_dir = os.path.join(args.teg_dir, "bare")
    jsons = sorted(p for p in glob.glob(os.path.join(bare_dir, "bare_dut*.json")) if not p.endswith("_em.json"))
    if not jsons:
        raise FileNotFoundError(f"No bare_dut*.json found in {bare_dir}. Run gen_teg.py first.")

    env = os.environ.copy()
    env["PATH"] = os.path.expanduser("~/tools/openEMS/bin") + ":" + env.get("PATH", "")
    env["LD_LIBRARY_PATH"] = os.path.expanduser("~/tools/openEMS/lib") + ":" + env.get("LD_LIBRARY_PATH", "")
    py = sys.executable

    summary_rows = []
    for mopt in [x.strip() for x in args.metal_options.split(",") if x.strip()]:
        for jp in jsons:
            meta = json.load(open(jp))
            l_mohan = meta["analytical_estimate"]["L_mohan_nH"]
            base = os.path.splitext(jp)[0]
            em_json = f"{base}_{mopt}_{args.mode}_em.json"

            need_run = True
            if args.skip_existing and os.path.exists(em_json):
                try:
                    prev = json.load(open(em_json))
                    l_prev = prev["summary"]["at_1p575GHz"]["L_diff_nH"]
                    if 0.70 * l_mohan <= l_prev <= 1.30 * l_mohan:
                        need_run = False
                        print(f"[SKIP] {os.path.basename(em_json)} already valid (L={l_prev:.3f} vs Mohan {l_mohan:.3f} nH)")
                except Exception:
                    pass

            if need_run:
                cmd = [
                    py, os.path.join(SCRIPT_DIR, "sim_openems.py"), jp,
                    "--mode", args.mode,
                    "--metal-option", mopt,
                    "--mesh-cell", str(args.mesh_cell),
                    "--nr-ts", str(args.nr_ts),
                    "--f-stop", str(args.f_stop),
                    "--f-target", str(args.f_target),
                ]
                if args.mode == "2port":
                    cmd.append("--fast-sym")
                print(f"[RUN] {os.path.basename(jp)} ({mopt}, {args.mode}, mesh={args.mesh_cell} um)")
                res = subprocess.run(cmd, env=env)
                if res.returncode != 0:
                    raise RuntimeError(f"sim_openems.py failed on {jp} ({mopt})")

            em = json.load(open(em_json))
            s = em["summary"]
            l_1p6 = s["at_1p575GHz"]["L_diff_nH"]
            if not (0.70 * l_mohan <= l_1p6 <= 1.30 * l_mohan):
                print(f"[WARN] {os.path.basename(em_json)}: L={l_1p6:.3f} nH deviates from Mohan {l_mohan:.3f} nH!")
            summary_rows.append({
                "cell": meta["cell_name"],
                "metal_option": mopt,
                "mode": args.mode,
                "L_mohan_nH": l_mohan,
                "at_1p575GHz": s["at_1p575GHz"],
                "at_target": s["at_target"],
                "Q_diff_peak": s["Q_diff_peak"],
                "f_Q_peak_GHz": s["f_Q_peak_GHz"],
                "f_SRF_diff_GHz": s["f_SRF_diff_GHz"],
                "s2p_path": em.get("s2p_path"),
                "pi_spice_path": em.get("pi_spice_path"),
            })

    out_table = os.path.join(args.teg_dir, "ind_teg_em_summary.json")
    with open(out_table, "w") as f:
        json.dump(summary_rows, f, indent=2)
    print(f"[OK] Wrote {out_table}")

    subprocess.run([py, os.path.join(SCRIPT_DIR, "plot_teg.py"), "--teg-dir", args.teg_dir, "--em-only"], check=True)


if __name__ == "__main__":
    main()
