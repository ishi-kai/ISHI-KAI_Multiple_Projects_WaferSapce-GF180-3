# Pad-to-pad DC resistance of the L9 + Open + Short TEG (expected values for a DC probe check)
import sys, os, json; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rdc import solve
d = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'teg_l9_os')
info = json.load(open(os.path.join(d, 'teg7p_L9_open_short_gr_open.json')))
f = os.path.join(d, 'teg7p_L9_open_short_gr_open.gds')
P = {p['pin']: p['center_um'] for p in info['pads']}
T = lambda n: ('M5', P[n][0] - 30, P[n][1] - 30, P[n][0] + 30, P[n][1] + 30)
for mt, rm5 in [('11K', 0.040), ('30K', 0.011)]:
    rs = {'M3': 0.09, 'M4': 0.09, 'M5': rm5}
    print(mt, 'L9_P1-L9_P2 %.3f ohm | SHORT_P1-SHORT_P2 %.3f ohm | SHORT_P1-VSS %.3f ohm' % (
        solve(f, T('L9_P1'), T('L9_P2'), rs, h=1.0), solve(f, T('SHORT_P1'), T('SHORT_P2'), rs, h=1.0),
        solve(f, T('SHORT_P1'), T('VSS'), rs, h=1.0)), flush=True)
