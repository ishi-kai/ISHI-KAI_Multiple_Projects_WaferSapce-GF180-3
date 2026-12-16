"""Bonding table of the 1x0p5 die (pad number, side, bond-pad centre, instance, cell, project, signal, ring domain).

Numbering as on the 0p5x1 table: counterclockwise from the south-west corner
(south west->east #1..#24, east south->north #25..#36, north east->west #37..#60, west north->south #61..#72).
usage: python3 bonding_1x0p5.py chip_top.def out.csv
"""
import csv
import re
import sys

t = open(sys.argv[1]).read()
units = int(re.search(r"UNITS DISTANCE MICRONS (\d+)", t).group(1))
comp = {n.replace("\\", ""): (m, int(x) / units, int(y) / units) for n, m, x, y in
        re.findall(r"- (\S+) (\S+) \+ (?:FIXED|PLACED) \( (-?\d+) (-?\d+) \) \S+", t)}

G, BB, N5, TEG, COB = "GNSS_r5c", "megabytebeat", "NE555", "Inductor_TEG", "COB_NC"
CUT = ("COB_VDD (cut off x2)", "ISOL", "COB supply position; cut off by fill10_noVDD on both sides")
AFE = [("REFIN", "VDDV"), ("AFCOUT", "VDDV"), ("VDDV", "VDDV"), ("VSS (VCO ground)", "VDDV"), ("VCTRL (test)", "VDDV"),
       ("VDDA", "VDDA"), ("RF (RFIN 50 ohm)", "VDDA"), ("VSS (RF ground)", "VDDA")]
S = [("clk_pad", G, "SCLK", "VDD", ""), ("inputs[1].pad", G, "CS_N", "VDD", ""), ("inputs[0].pad", G, "SDI", "VDD", ""),
     ("bidir[5].pad", G, "SDO", "VDD", ""), ("gnss_dvss_s5", G, "VSS", "VDD", "COB GND position"),
     ("cobvdd[2].pad",) + (COB,) + CUT, ("tpad[1].pad", G, "ATQ (test)", "VDD", ""), ("rst_n_pad", G, "RST_N", "VDD", ""),
     ("bidir[6].pad", G, "REFCK_T (test clock)", "VDD", ""), ("bidir[7].pad", G, "FB_T (test clock)", "VDD", ""),
     ("bidir[4].pad", G, "CLKOUT", "VDD", ""), ("tpad[0].pad", G, "ATI (test)", "VDD", ""),
     ("bidir[0].pad", G, "I_SIGN", "VDD", ""), ("bidir[1].pad", G, "I_MAG", "VDD", ""),
     ("bidir[2].pad", G, "Q_SIGN", "VDD", ""), ("bidir[3].pad", G, "Q_MAG", "VDD", "brk_s_gb above (GNSS | VDD_BB)"),
     ("bb_ua[5].pad", BB, "ua[5] (audio DAC out)", "VDD_BB", ""), ("bb_ua[4].pad", BB, "ua[4] (track needle)", "VDD_BB", ""),
     ("bb_dvss_s", BB, "VSS", "VDD_BB", "COB GND position; megabytebeat VSS feeder"),
     ("cobvdd[3].pad",) + (COB,) + CUT, ("bb_ua[3].pad", BB, "ua[3] (CV d)", "VDD_BB", ""),
     ("bb_ua[2].pad", BB, "ua[2] (CV c)", "VDD_BB", ""), ("bb_ua[1].pad", BB, "ua[1] (CV b)", "VDD_BB", ""),
     ("bb_ua[0].pad", BB, "ua[0] (CV a)", "VDD_BB", "")]
E = [("bb_dvss_e1", BB, "VSS", "VDD_BB", "COB GND position"), ("cobvdd[4].pad",) + (COB,) + CUT,
     ("bb_dvdd_pad", BB, "VDD_BB (5.0 V)", "VDD_BB", "megabytebeat supply"),
     ("bb_step_mode_pad", BB, "step_mode", "VDD_BB", "PD=vdd_bb_hi_s"), ("bb_t_reset_pad", BB, "t_reset", "VDD_BB", "PD=vdd_bb_hi_s"),
     ("bb_grain_up_pad", BB, "grain_up", "VDD_BB", "PD=vdd_bb_hi_s"), ("bb_grain_down_pad", BB, "grain_down", "VDD_BB", "PD=vdd_bb_hi_s"),
     ("bb_adc_en_pad", BB, "adc_en", "VDD_BB", "PD=vdd_bb_hi_s"), ("bb_needle_en_pad", BB, "needle_en", "VDD_BB", "PD=vdd_bb_hi_s"),
     ("bb_track_up_pad", BB, "track_up", "VDD_BB", "PD=vdd_bb_hi_s"), ("bb_dvss_e11", BB, "VSS", "VDD_BB", "COB GND position"),
     ("cobvdd[5].pad",) + (COB,) + CUT]
N = [("dvdd_pads[0].pad", G, "VDD (GNSS digital 3.3 V)", "VDD", ""), ("dvdd_pads[1].pad", G, "VDD (GNSS digital 3.3 V)", "VDD", ""),
     ("tpad[3].pad", G, "VBGT (test)", "VDD", ""), ("tpad[4].pad", G, "IBIAS (test)", "VDD", ""),
     ("gnss_dvss_n5", G, "VSS", "VDD", "COB GND position"), ("cobvdd[6].pad",) + (COB,) + CUT,
     ("n555_dvdd_pad", N5, "VDD_555 (VCC, 3.3 V)", "VDD_555", "NE555 pin 8"), ("n555_sig[5].pad", N5, "CTRL", "VDD_555", "NE555 pin 5"),
     ("n555_sig[4].pad", N5, "THRESH", "VDD_555", "NE555 pin 6"), ("n555_sig[3].pad", N5, "DISCH", "VDD_555", "NE555 pin 7"),
     ("n555_sig[2].pad", N5, "TRIG", "VDD_555", "NE555 pin 2"), ("n555_sig[1].pad", N5, "OUT", "VDD_555", "NE555 pin 3"),
     ("n555_sig[0].pad", N5, "RESET (active HIGH)", "VDD_555", "NE555 pin 4; brk_n_5g above"),
     ("tpad[2].pad", G, "AMUX (test)", "VDD", "own GNSS ring piece; brk_n_gb above"),
     ("bb_clk_pad", BB, "clk (8 MHz)", "VDD_BB", "Schmitt input; PD=vdd_bb_hi_s"), ("bb_rst_n_pad", BB, "rst_n", "VDD_BB", "PD=vdd_bb_hi_s"),
     ("bb_ena_pad", BB, "ena", "VDD_BB", "PD=vdd_bb_hi_s"), ("bb_step_in_pad", BB, "step_in", "VDD_BB", "PD=vdd_bb_hi_s"),
     ("ind_vss_pad", TEG, "TEG VSS (L9 guard ring)", "NO_ESD", "COB GND position; ESD-free pad_noEMC"),
     ("cobvdd[7].pad",) + (COB,) + CUT, ("ind_p1_pad", TEG, "L9_P1", "NO_ESD", "ESD-free pad_noEMC"),
     ("ind_p2_pad", TEG, "L9_P2", "NO_ESD", "ESD-free pad_noEMC"), ("bb_dvss_n23", BB, "VSS", "VDD_BB", ""),
     ("bb_track_down_pad", BB, "track_down", "VDD_BB", "PD=vdd_bb_hi_s")]
W = [("gnss_dvss_w1", G, "VSS", "VDD", "COB GND position"), ("cobvdd[0].pad",) + (COB,) + CUT] + \
    [("afe_w_pad", G, s, d, "west analog block position %d" % k) for k, (s, d) in enumerate(AFE)] + \
    [("gnss_dvss_w11", G, "VSS", "VDD", "COB GND position"), ("cobvdd[1].pad",) + (COB,) + CUT]


def centre(inst, k=0):
    m, x, y = comp[inst]
    if inst == "afe_w_pad":
        return 58.0, y + 37.5 + 141.0 * k
    if x < 100:
        return 58.0, y + 37.5
    if x > 3500:
        return 3874.0, y + 37.5
    if y < 100:
        return x + 37.5, 58.0
    return x + 37.5, 2473.0


rows = []
for side, lst in (("S", S), ("E", E), ("N", N[::-1]), ("W", W[::-1])):
    for idx, (inst, proj, sig, dom, note) in enumerate(lst):
        k = 0
        if inst == "afe_w_pad":
            k = [a for a, _ in AFE].index(sig)
        x, y = centre(inst, k)
        rows.append([len(rows) + 1, side, round(x, 2), round(y, 2), inst, comp[inst][0], proj, sig, dom, note])
assert len(rows) == 72
# positions must be monotonic along each side (counterclockwise)
for i in range(1, 72):
    a, b = rows[i - 1], rows[i]
    if a[1] == b[1]:
        d = {"S": b[2] - a[2], "E": b[3] - a[3], "N": a[2] - b[2], "W": a[3] - b[3]}[a[1]]
        assert d > 100, (a, b)
with open(sys.argv[2], "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["pad_num", "side", "x_um", "y_um", "instance", "cell", "project", "signal", "vdd_domain", "notes"])
    w.writerows(rows)
print("wrote", sys.argv[2], len(rows), "rows")
