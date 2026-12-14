#!/usr/bin/env python3
"""Run official GF180MCU KLayout DRC (5LM + 30K and/or gf180mcuD) + MSLOT.1 on generated inductor GDS."""
import argparse
import os
import subprocess
import sys
import xml.etree.ElementTree as ET


def run_drc(gds_path: str, pdk_root: str, metal_top: str = "30K", metal_level: str = "5LM",
            report_path: str = None, workers: int = 4) -> int:
    drc_script = os.path.join(pdk_root, "gf180mcuD", "libs.tech", "klayout", "tech", "drc", "gf180mcu.drc")
    if not os.path.exists(drc_script):
        raise FileNotFoundError(f"GF180MCU DRC script not found: {drc_script}")
    if report_path is None:
        base = os.path.splitext(gds_path)[0]
        report_path = f"{base}_drc_{metal_top}.lyrdb"

    cmd = [
        "klayout", "-b", "-r", drc_script,
        "-rd", f"input={os.path.abspath(gds_path)}",
        "-rd", f"report={os.path.abspath(report_path)}",
        "-rd", f"metal_level={metal_level}",
        "-rd", f"metal_top={metal_top}",
        "-rd", "mim_option=B",
        "-rd", "decks=all,-antenna,-density,-cup",
        "-rd", f"workers={workers}",
        "-rd", "threads=1",
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        print(res.stdout[-1500:])
        print(res.stderr[-1500:])
        raise RuntimeError(f"KLayout DRC failed with exit code {res.returncode}")

    tree = ET.parse(report_path)
    root = tree.getroot()
    counts = {}
    for item in root.findall(".//items/item"):
        cat = item.findtext("category", "UNKNOWN").strip("'")
        counts[cat] = counts.get(cat, 0) + 1
    total = sum(counts.values())
    status = "PASS (0 violations)" if total == 0 else f"FAIL ({total} violations)"
    print(f"[DRC {metal_level}/{metal_top}] {os.path.basename(gds_path)} -> {status}")
    for cat, cnt in sorted(counts.items()):
        print(f"    {cat:20s}: {cnt}")
    return total


def main():
    p = argparse.ArgumentParser(description="Run official GF180MCU KLayout DRC + MSLOT.1 on inductor GDS")
    p.add_argument("gds", nargs="+", help="GDS file(s) to check")
    p.add_argument("--pdk-root", default=os.environ.get("PDK_ROOT", os.path.expanduser("~/pdk")))
    p.add_argument("--metal-top", default="30K,11K", help="Comma-separated top metal options to test (e.g. 30K,11K)")
    p.add_argument("--workers", type=int, default=4)
    args = p.parse_args()

    bad = 0
    for g in args.gds:
        for mt in args.metal_top.split(","):
            bad += run_drc(g, args.pdk_root, metal_top=mt.strip(), workers=args.workers)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
