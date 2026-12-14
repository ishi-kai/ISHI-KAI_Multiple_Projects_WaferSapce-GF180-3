#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ne555_core ULTRA-compact:
  NMOS-only rows (2) + PMOS-only rows (2), shared nwell per PMOS row
  -> PMOS cell has NO bulk tap -> device pitch 16um -> 12um
  channel track pitch 2.0um
"""
import klayout.db as db
import os
from gf180_lib import (nmos, polyres, save, _lay, _R, U,
                       SD, EXT, CS, M1W as _M1W)

# bisection switch:  DIS=taps | ntap | res  disables that group
DIS = os.environ.get("DIS", "")

ly = db.Layout()
ly.dbu = 0.001
top = ly.create_cell("ne555_core")
o = _lay(ly)
s = top.shapes

XPITCH = 13.0
# A device with L=2 has its drain at x0+3.5 (L=1: x0+2.5), so each row's terminal
# span is up to +3.5 and rows must be >=4.0 apart (3.5 + 0.7 clearance).
XOFF = [0.0, 4.0, 7.0, 10.0]
YROW = [0.0, 24.0, 52.0, 76.0]     # extra gap before PMOS-A leaves room for a tap rail

NROWS = [
    [('xa1','n',3,1), ('xa2','n',3,1), ('xa3','n',5,2), ('xa6','n',3,1),
     ('xb1','n',3,1), ('xb2','n',3,1), ('xb3','n',5,2), ('xb6','n',3,1)],
    [('xl3','n',4,1), ('xl4','n',4,1), ('xl7','n',4,1), ('xl8','n',4,1),
     ('xd1','n',20,1), ('xo1','n',6,1), ('xo3','n',6,1), ('xrst','n',4,1)],
    [('xa4','p',5,1), ('xa5','p',5,1), ('xa7','p',8,1),
     ('xb4','p',5,1), ('xb5','p',5,1), ('xb7','p',8,1)],
    [('xl1','p',4,1), ('xl2','p',4,1), ('xl5','p',4,1), ('xl6','p',4,1),
     ('xo2','p',16,1), ('xo4','p',16,1)],
]


def pmos_bare(x0, y0, W, L):
    xs, xd = SD / 2.0, SD + L + SD / 2.0
    s(o['comp']).insert(_R(x0, y0, x0 + L + 2 * SD, y0 + W))
    s(o['poly']).insert(_R(x0 + SD, y0 - 1.0, x0 + SD + L, y0 + W + 1.0))
    s(o['pplus']).insert(_R(x0 - EXT, y0 - EXT,
                           x0 + L + 2 * SD + EXT, y0 + W + EXT))
    y = 0.55
    while y + CS <= W - 0.25:
        for cx in (xs, xd):
            s(o['cont']).insert(_R(x0 + cx - CS, y0 + y - CS,
                                   x0 + cx + CS, y0 + y + CS))
        y += 0.9
    xg = x0 + SD + L / 2.0
    s(o['cont']).insert(_R(xg - CS, y0 - 0.7 - CS, xg + CS, y0 - 0.7 + CS))
    for cx in (xs, xd):
        s(o['m1']).insert(_R(x0 + cx - _M1W / 2, y0 + 0.25,
                             x0 + cx + _M1W / 2, y0 + W - 0.25))
    s(o['m1']).insert(_R(xg - _M1W / 2, y0 - 0.95, xg + _M1W / 2, y0 - 0.45))
    return dict(S=(x0 + xs, y0 + W / 2), D=(x0 + xd, y0 + W / 2),
                G=(xg, y0 - 0.7))


dev, row_extent, row_W = {}, {}, {}
for r, row in enumerate(NROWS):
    x_last, w_max = 0.0, 0.0
    for c, (nm, kind, W, L) in enumerate(row):
        x0, y0 = XOFF[r] + c * XPITCH, YROW[r]
        if kind == 'n':
            dev[nm] = nmos(ly, top, x0, y0, float(W), float(L), labels=False)
        else:
            dev[nm] = pmos_bare(x0, y0, float(W), float(L))
        x_last = max(x_last, x0 + L + 2 * SD)
        w_max = max(w_max, float(W))
    row_extent[r], row_W[r] = x_last, w_max

XMAX = max(row_extent.values()) + 4.0

# ------------------------------------------------ shared nwell + n-taps (PMOS rows)
ntap_pts = []
NX = [-16.0, -17.5]      # reserved riser x for each PMOS row (left of everything)

def pmos_row_nwell(r, W):
    y0 = YROW[r]
    x1, x2 = -0.6, row_extent[r] + 1.8
    # nwell extends 3.0um below the row so the n-tap clears the gate contact (y0-0.7)
    s(o['nwell']).insert(_R(x1, y0 - 3.0, x2, y0 + W + 1.2))
    ty1, ty2 = y0 - 2.6, y0 - 1.8
    for tx in (x1 + 0.3, (x1 + x2) / 2.0, x2 - 1.3):
        s(o['comp']).insert(_R(tx, ty1, tx + 1.0, ty2))
        s(o['nplus']).insert(_R(tx - EXT, ty1 - EXT, tx + 1.0 + EXT, ty2 + EXT))
        # single contact: a 0.8um-tall tap cannot hold two (0.07 enclosure + 0.25 space)
        s(o['cont']).insert(_R(tx + 0.5 - CS, ty1 + 0.4 - CS, tx + 0.5 + CS, ty1 + 0.4 + CS))
        s(o['m1']).insert(_R(tx + 0.25, ty1 + 0.05, tx + 0.75, ty2 - 0.05))
    # M1 bar joins the three taps and runs left to a reserved riser x.
    # (individual risers near x=0.2/70.0 would OVERLAP device risers -> vdd/vss short)
    ys = ty1 + 0.4
    nx = NX[r - 2]
    if 'ntap' not in DIS:
        s(o['m1']).insert(_R(nx - 0.2, ys - 0.2, row_extent[r] + 0.5, ys + 0.2))
        ntap_pts.append((nx, ys))

pmos_row_nwell(2, row_W[2])
pmos_row_nwell(3, row_W[3])

# ------------------------------------------------ substrate taps
tap_pts = []
def tap_rail(yb):
    s(o['comp']).insert(_R(-4.0, yb, XMAX, yb + 1.4))
    s(o['pplus']).insert(_R(-4.3, yb - 0.3, XMAX + 0.3, yb + 1.7))
    x, first, last = -3.0, None, None
    while x < XMAX - 0.5:
        s(o['cont']).insert(_R(x - 0.11, yb + 0.59, x + 0.11, yb + 0.81))
        if first is None:
            first = x
        last = x
        x += 0.9
    s(o['m1']).insert(_R(-4.0, yb + 0.45, XMAX, yb + 0.95))
    tap_pts.append((first, yb + 0.7))
    tap_pts.append((last, yb + 0.7))

for yb in (-3.0, 18.0, 46.2):     # 46.2 clears row-1 poly end (y=45)
    if 'taps' not in DIS:
        tap_rail(yb)

# ------------------------------------------------ nets
nets = {}
def add(net, pt):
    nets.setdefault(net, []).append(pt)
def P(nm, t):
    return dev[nm][t]

for nm in ('xa4','xa5','xa7','xb4','xb5','xb7','xl1','xl2','xl5','xl6','xo2','xo4'):
    add('vdd', P(nm,'S'))
for p in ntap_pts:               # every shared-nwell tap must reach vdd
    add('vdd', p)
for nm in ('xa3','xa6','xb3','xb6','xl4','xl8','xd1','xo1','xo3'):
    add('vss', P(nm,'S'))
for tp in tap_pts:
    add('vss', tp)

# 8-pin NE555: the tail current sources are biased from the internal divider
# tap n13 (1.1 V) - exactly like the original NE555 - so no vbias pin is needed.
# (simulation: 4725 Hz vs 4715 Hz with an external 0.85 V bias)
add('n13', P('xa3','G'))
add('taila', P('xa1','S')); add('taila', P('xa2','S')); add('taila', P('xa3','D'))
add('na', P('xa1','D')); add('na', P('xa4','G'))
add('na', P('xa4','D')); add('na', P('xa5','G'))
add('outa', P('xa2','D')); add('outa', P('xa5','D'))
add('outa', P('xa6','G')); add('outa', P('xa7','G'))
add('reset_n', P('xa6','D')); add('reset_n', P('xa7','D'))
add('thresh', P('xa1','G'))
add('trig', P('xb2','G'))
add('ctrl', P('xa2','G'))

add('n13', P('xb3','G'))
add('tailb', P('xb1','S')); add('tailb', P('xb2','S')); add('tailb', P('xb3','D'))
add('nb', P('xb1','D')); add('nb', P('xb4','G'))
add('nb', P('xb4','D')); add('nb', P('xb5','G'))
add('outb', P('xb2','D')); add('outb', P('xb5','D'))
add('outb', P('xb6','G')); add('outb', P('xb7','G'))
add('set_n', P('xb6','D')); add('set_n', P('xb7','D'))
add('n13', P('xb1','G'))

add('q', P('xl1','D')); add('q', P('xl2','D')); add('q', P('xl3','D'))
add('q', P('xl5','G')); add('q', P('xl7','G'))
add('q_n', P('xl5','D')); add('q_n', P('xl6','D')); add('q_n', P('xl7','D'))
add('q_n', P('xl2','G')); add('q_n', P('xl4','G'))
add('set_n', P('xl1','G')); add('set_n', P('xl3','G'))
add('reset_n', P('xl6','G')); add('reset_n', P('xl8','G'))
add('mid1', P('xl3','S')); add('mid1', P('xl4','D'))
add('mid2', P('xl7','S')); add('mid2', P('xl8','D'))
# RESET: extra NMOS in parallel with the q NAND's series stack
#   q = NAND(set_n, q_n) . NOT(reset)   -> q forced low while reset = 1
add('q', P('xrst','D')); add('reset', P('xrst','G')); add('vss', P('xrst','S'))

add('disch', P('xd1','D')); add('q_n', P('xd1','G'))
add('q', P('xo1','G')); add('q', P('xo2','G'))
add('oint', P('xo1','D')); add('oint', P('xo2','D'))
add('oint', P('xo3','G')); add('oint', P('xo4','G'))
add('out', P('xo3','D')); add('out', P('xo4','D'))

# ------------------------------------------------ resistors (fixed X + M1 jog)
RBODY, RWID = 66.0, 1.0
YRES = [148.0, 162.0, 176.0]
RX0 = [0.0, 8.0, 16.0]            # body origin; terminals are jogged to safe x
MARGIN = 0.70

used_x = set()
for pts in nets.values():
    for (x, y) in pts:
        used_x.add(round(x, 3))

def nearest_safe(pad_x):
    """reserved riser x far to the LEFT of every device/tap (x < -5).
    The M1 jog at y_res runs in empty space, so the riser x is free."""
    global _riser_idx
    sx = RISER_X[_riser_idx]
    _riser_idx += 1
    return sx

_riser_idx = 0
RISER_X = [-6.0, -7.5, -9.0, -10.5, -12.0, -13.5]

V1S = 0.26

def res_term(pad_x, y_pad, y_jog):
    """단자 패드에서 M1 수직 스텁 -> y_jog 에서 M1 수평 jog -> 반환점에서 M2 라이저.
    A단자와 B단자는 서로 다른 y_jog 를 써야 한다 (같은 y 면 jog 가 겹쳐 단락)."""
    sx = nearest_safe(pad_x)
    # vertical stub from the pad to y_jog
    s(o['m1']).insert(_R(pad_x - 0.20, min(y_pad, y_jog) - 0.20,
                        pad_x + 0.20, max(y_pad, y_jog) + 0.20))
    # horizontal jog to the safe riser x
    s(o['m1']).insert(_R(min(pad_x, sx) - 0.20, y_jog - 0.20,
                        max(pad_x, sx) + 0.20, y_jog + 0.20))
    return (sx, y_jog)

if 'res' not in DIS:
    rts = [polyres(ly, top, RX0[i], YRES[i], RBODY, RWID, labels=False)
           for i in range(3)]
    # A terminals jog BELOW the body, B terminals jog ABOVE it (never the same y)
    yA = [y - 0.9 for y in YRES]
    yB = [y + RWID + 0.9 for y in YRES]
    add('vdd', res_term(rts[0]['A'][0], YRES[0] + RWID / 2, yA[0]))
    nets['vss'].append(res_term(rts[2]['B'][0], YRES[2] + RWID / 2, yB[2]))
    add('ctrl', res_term(rts[0]['B'][0], YRES[0] + RWID / 2, yB[0]))
    add('ctrl', res_term(rts[1]['A'][0], YRES[1] + RWID / 2, yA[1]))
    add('n13', res_term(rts[1]['B'][0], YRES[1] + RWID / 2, yB[1]))
    add('n13', res_term(rts[2]['A'][0], YRES[2] + RWID / 2, yA[2]))

# ------------------------------------------------ routing
PORTS = {'vdd','vss','thresh','trig','ctrl','reset','disch','out'}
V1S = 0.26
Y0, PITCH_Y = 96.0, 2.0

order = sorted(nets.keys())
ylevel = {n: Y0 + i * PITCH_Y for i, n in enumerate(order)}

for n in order:
    y, pts = ylevel[n], nets[n]
    xs = [p[0] for p in pts]
    s(o['m1']).insert(_R(min(xs) - _M1W / 2, y - _M1W / 2,
                        max(xs) + _M1W / 2, y + _M1W / 2))
    for (px, py) in pts:
        s(o['m2']).insert(_R(px - _M1W / 2, min(py, y) - _M1W / 2,
                             px + _M1W / 2, max(py, y) + _M1W / 2))
        s(o['v1']).insert(_R(px - V1S / 2, y - V1S / 2, px + V1S / 2, y + V1S / 2))
        s(o['v1']).insert(_R(px - V1S / 2, py - V1S / 2, px + V1S / 2, py + V1S / 2))
    if n in PORTS:
        s(o['m1lb']).insert(db.Text(n, U(min(xs)), U(y)))

# ---- promote the 6 port pins to the TOP EDGE on Metal2 ----
# A pin buried in the middle of the macro forces the integrator to snake a wire
# out; putting every pin on the top edge turns the connection into a simple
# "up then sideways" fan-out (Metal2 escape + Metal3 run).
PIN_Y = 180.0
pin_x = {}
for n in sorted(PORTS):
    pts = nets[n]
    px = min(p[0] for p in pts)
    py = ylevel[n]
    pin_x[n] = px
    # via1 from the Metal1 trunk up to Metal2
    s(o['v1']).insert(_R(px - 0.13, py - 0.13, px + 0.13, py + 0.13))
    # Metal2 riser to the top edge
    s(o['m2']).insert(_R(px - 0.20, py - 0.20, px + 0.20, PIN_Y + 0.40))
    # Metal2 pin pad at the top edge
    s(o['m2']).insert(_R(px - 0.50, PIN_Y - 0.50, px + 0.50, PIN_Y + 0.50))
    s(o['m2lb']).insert(db.Text(n, U(px), U(PIN_Y)))

# ---- signature text on Metal1 (real chip art, visible under a microscope) ----
FONT = {
 'A':"01110 10001 10001 11111 10001 10001 10001",
 'B':"11110 10001 10001 11110 10001 10001 11110",
 'C':"01110 10001 10000 10000 10000 10001 01110",
 'D':"11110 10001 10001 10001 10001 10001 11110",
 'E':"11111 10000 10000 11110 10000 10000 11111",
 'F':"11111 10000 10000 11110 10000 10000 10000",
 'G':"01110 10001 10000 10111 10001 10001 01111",
 'H':"10001 10001 10001 11111 10001 10001 10001",
 'I':"01110 00100 00100 00100 00100 00100 01110",
 'J':"00111 00010 00010 00010 00010 10010 01100",
 'K':"10001 10010 10100 11000 10100 10010 10001",
 'L':"10000 10000 10000 10000 10000 10000 11111",
 'M':"10001 11011 10101 10101 10001 10001 10001",
 'N':"10001 11001 10101 10011 10001 10001 10001",
 'O':"01110 10001 10001 10001 10001 10001 01110",
 'P':"11110 10001 10001 11110 10000 10000 10000",
 'Q':"01110 10001 10001 10001 10101 10010 01101",
 'R':"11110 10001 10001 11110 10100 10010 10001",
 'S':"01111 10000 10000 01110 00001 00001 11110",
 'T':"11111 00100 00100 00100 00100 00100 00100",
 'U':"10001 10001 10001 10001 10001 10001 01110",
 'V':"10001 10001 10001 10001 10001 01010 00100",
 'W':"10001 10001 10001 10101 10101 11011 10001",
 'X':"10001 10001 01010 00100 01010 10001 10001",
 'Y':"10001 10001 01010 00100 00100 00100 00100",
 'Z':"11111 00001 00010 00100 01000 10000 11111",
 '0':"01110 10001 10011 10101 11001 10001 01110",
 '1':"00100 01100 00100 00100 00100 00100 01110",
 '2':"01110 10001 00001 00010 00100 01000 11111",
 '3':"11111 00010 00100 00010 00001 10001 01110",
 '4':"00010 00110 01010 10010 11111 00010 00010",
 '5':"11111 10000 11110 00001 00001 10001 01110",
 '6':"00110 01000 10000 11110 10001 10001 01110",
 '7':"11111 00001 00010 00100 01000 01000 01000",
 '8':"01110 10001 10001 01110 10001 10001 01110",
 '9':"01110 10001 10001 01111 00001 00010 01100",
 ',':"00000 00000 00000 00000 00110 00110 01100",
 '.':"00000 00000 00000 00000 00000 01100 01100",
 '-':"00000 00000 00000 11111 00000 00000 00000",
 '/':"00001 00010 00010 00100 01000 01000 10000",
 ' ':"00000 00000 00000 00000 00000 00000 00000",
}

def draw_text(txt, x0, y0, P=0.6):
    """5x7 bitmap -> Metal1.  The pixel is drawn LARGER than the pitch so that
    diagonally adjacent pixels overlap: a corner-only touch would create a
    zero-width neck and violate M1.1 (min width 0.23)."""
    T = P + 0.30
    h = T - P                       # overlap of one pixel onto its neighbour
    for i, ch in enumerate(txt):
        g = FONT.get(ch.upper())
        if not g:
            continue
        rows = g.split()
        for r in range(7):
            for c in range(5):
                if rows[r][c] == '1':
                    x = x0 + i * 6 * P + c * P - h / 2
                    y = y0 + (6 - r) * P - h / 2
                    s(o['m1']).insert(_R(x, y, x + T, y + T))

SIG = ["THE FIRST SMALL, CUTE NE555",
       "CIRCUIT I EVER BUILT",
       "MKT0109  2026-12"]
ty = 185.6 + 5.6 * (len(SIG) - 1)
for ln in SIG:
    draw_text(ln, 3.0, ty, 0.6)
    ty -= 5.6

b = top.bbox()

# ---- duplicate terminal-x check (a collision here shorts two nets) ----
from collections import defaultdict
_d = defaultdict(list)
for nm, t in dev.items():
    for k, pt in t.items():
        _d[round(pt[0], 2)].append(nm + "." + k)
print("=== duplicate terminal x ===")
dup = 0
for x, lst in sorted(_d.items()):
    if len(lst) > 1:
        print("  DUP x=%7.2f : %s" % (x, lst))
        dup += 1
print("  total duplicates:", dup)

print("rows:", [len(r) for r in NROWS], "  nets:", len(nets), " ports:", sorted(PORTS))
print("resistor body X0:", RX0, " L=%.1f W=%.1f (terminals jogged)" % (RBODY, RWID))
print("y levels:", ylevel)
print("SIZE: %.1f x %.1f um" % ((b.right-b.left)*ly.dbu, (b.top-b.bottom)*ly.dbu))
save(ly, "/tmp/ne555_ultra.gds")

# ---- origin-aligned GDS + LEF (pins on the top edge, Metal2) ----
dx = -b.left * ly.dbu
dy = -b.bottom * ly.dbu
PW = (b.right - b.left) * ly.dbu
PH = (b.top - b.bottom) * ly.dbu

top.transform(db.Trans(int(round(dx / ly.dbu)), int(round(dy / ly.dbu))))
ly.write("/tmp/ne555_ultra_final.gds")

DIRECTION = {'thresh': 'INPUT', 'trig': 'INPUT', 'ctrl': 'INPUT', 'reset': 'INPUT',
             'disch': 'OUTPUT', 'out': 'OUTPUT',
             'vdd': 'INOUT', 'vss': 'INOUT'}
with open("/tmp/ne555_core.lef", "w", encoding="utf-8") as f:
    f.write("VERSION 5.8 ;\nBUSBITCHARS \"[]\" ;\nDIVIDERCHAR \"/\" ;\n\n")
    f.write("MACRO ne555_core\n  CLASS BLOCK ;\n  ORIGIN 0 0 ;\n")
    f.write("  FOREIGN ne555_core 0 0 ;\n")
    f.write("  SIZE %.3f BY %.3f ;\n  SYMMETRY X Y ;\n" % (PW, PH))
    for n in sorted(PORTS):
        cx = pin_x[n] + dx
        cy = PIN_Y + dy
        f.write("  PIN %s\n" % n)
        f.write("    DIRECTION %s ;\n" % DIRECTION[n])
        f.write("    USE %s ;\n" % ("POWER" if n in ("vdd", "vss") else "SIGNAL"))
        f.write("    PORT\n      LAYER Metal2 ;\n")
        f.write("        RECT %.3f %.3f %.3f %.3f ;\n"
                % (cx - 0.5, cy - 0.5, cx + 0.5, cy + 0.5))
        f.write("    END\n  END %s\n" % n)
    f.write("END ne555_core\n\nEND LIBRARY\n")

print("origin shift: dx=%.2f dy=%.2f" % (dx, dy))
print("PIN list (Metal2, top edge):")
for n in sorted(PORTS):
    print("  %-7s x=%7.2f  y=%7.2f" % (n, pin_x[n] + dx, PIN_Y + dy))
print("written: /tmp/ne555_ultra_final.gds + /tmp/ne555_core.lef")
