#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
GF180MCU 3.3V 소자 라이브러리 (pya)
  - nmos() : 검증됨 (DRC 0, LVS match)
  - pmos() : nwell + n-tap 포함 (검증 필요)

좌표 규칙
  소자 원점 (x0,y0) = 액티브(COMP) 좌하단
  NMOS: COMP (0,0)-(L+2,W)
  PMOS: pdiff (0,0)-(L+2,W), nwell 이 0.5~1.0 둘레, n-tap 을 오른쪽에 배치
"""
import klayout.db as db

DBU = 0.001
def U(v): return int(round(v / DBU))
def _R(x1, y1, x2, y2): return db.Box(U(x1), U(y1), U(x2), U(y2))

# ------------------------------------------------------------ 레이어 번호
L_COMP  = (22, 0)
L_POLY  = (30, 0)
L_PPLUS = (31, 0)
L_NPLUS = (32, 0)
L_CONT  = (33, 0)
L_M1    = (34, 0)
L_M1LB  = (34, 10)
L_V1    = (35, 0)
L_M2    = (36, 0)
L_M2LB  = (36, 10)
L_NWELL = (21, 0)
L_SAB   = (49, 0)      # silicide block  -> resistor body
L_RESMK = (110, 5)     # resistor marker (npolyf_u)
L_RES   = (62, 0)      # high-res poly marker (NOT for npolyf_u)

CS      = 0.11      # contact half size (0.22)
SD      = 1.0       # source/drain length
EXT     = 0.30      # implant extension (NP.5a: 0.23)
M1W     = 0.50      # metal1 bar width
CONT_P  = 0.90      # contact pitch (0.22 + 0.68 spacing)


def _lay(ly):
    return dict(
        comp=ly.layer(*L_COMP), poly=ly.layer(*L_POLY),
        pplus=ly.layer(*L_PPLUS), nplus=ly.layer(*L_NPLUS),
        cont=ly.layer(*L_CONT), m1=ly.layer(*L_M1),
        m1lb=ly.layer(*L_M1LB), nwell=ly.layer(*L_NWELL),
        v1=ly.layer(*L_V1), m2=ly.layer(*L_M2), m2lb=ly.layer(*L_M2LB),
        sab=ly.layer(*L_SAB), resmk=ly.layer(*L_RESMK))


def _contacts_y(W):
    """y 방향 컨택트 중심 좌표 목록"""
    ys, y = [], 0.55
    while y + CS <= W - 0.25:
        ys.append(y)
        y += CONT_P
    if not ys:                       # 매우 좁은 소자
        ys = [W / 2.0]
    return ys


def nmos(ly, cell, x0, y0, W, L, label_prefix="", labels=True):
    """NMOS (W,L um) 를 (x0,y0) 에 그린다. 단자 좌표 dict 반환."""
    o = _lay(ly)
    s = cell.shapes
    xs, xd = SD / 2.0, SD + L + SD / 2.0     # S/D 컨택트 x

    s(o['comp']).insert(_R(x0, y0, x0 + L + 2 * SD, y0 + W))
    s(o['poly']).insert(_R(x0 + SD, y0 - 1.0, x0 + SD + L, y0 + W + 1.0))
    s(o['nplus']).insert(_R(x0 - EXT, y0 - EXT,
                           x0 + L + 2 * SD + EXT, y0 + W + EXT))

    for y in _contacts_y(W):
        s(o['cont']).insert(_R(x0 + xs - CS, y0 + y - CS, x0 + xs + CS, y0 + y + CS))
        s(o['cont']).insert(_R(x0 + xd - CS, y0 + y - CS, x0 + xd + CS, y0 + y + CS))
    # 게이트 컨택트 (폴리 위)
    xg = x0 + SD + L / 2.0
    s(o['cont']).insert(_R(xg - CS, y0 - 0.7 - CS, xg + CS, y0 - 0.7 + CS))

    # metal1
    s(o['m1']).insert(_R(x0 + xs - M1W / 2, y0 + 0.25,
                         x0 + xs + M1W / 2, y0 + W - 0.25))
    s(o['m1']).insert(_R(x0 + xd - M1W / 2, y0 + 0.25,
                         x0 + xd + M1W / 2, y0 + W - 0.25))
    s(o['m1']).insert(_R(xg - M1W / 2, y0 - 0.95, xg + M1W / 2, y0 - 0.45))

    # 포트 라벨 (LVS 가 터미널을 인식하도록) — label_prefix 가 '' 여도 항상 그림
    if labels:
        s(o['m1lb']).insert(db.Text(label_prefix + "S", U(x0 + xs), U(y0 + W / 2)))
        s(o['m1lb']).insert(db.Text(label_prefix + "D", U(x0 + xd), U(y0 + W / 2)))
        s(o['m1lb']).insert(db.Text(label_prefix + "G", U(xg), U(y0 - 0.7)))

    return dict(S=(x0 + xs, y0 + W / 2), D=(x0 + xd, y0 + W / 2),
                G=(xg, y0 - 0.7))


def pmos(ly, cell, x0, y0, W, L, label_prefix="", labels=True):
    """PMOS (W,L um) + nwell + n-tap. 단자 좌표 dict 반환."""
    o = _lay(ly)
    s = cell.shapes
    xs, xd = SD / 2.0, SD + L + SD / 2.0
    xr = L + 2 * SD                       # pdiff 오른쪽 끝

    # nwell: pdiff 를 0.6(좌) / 1.2(상하) 감싸고, 오른쪽에 n-tap 자리 확보
    s(o['nwell']).insert(_R(x0 - 0.6, y0 - 1.2, x0 + xr + 2.4, y0 + W + 1.2))

    # pdiff (P+ 소오스/드레인)
    s(o['comp']).insert(_R(x0, y0, x0 + xr, y0 + W))
    s(o['poly']).insert(_R(x0 + SD, y0 - 1.0, x0 + SD + L, y0 + W + 1.0))
    s(o['pplus']).insert(_R(x0 - EXT, y0 - EXT, x0 + xr + EXT, y0 + W + EXT))

    for y in _contacts_y(W):
        s(o['cont']).insert(_R(x0 + xs - CS, y0 + y - CS, x0 + xs + CS, y0 + y + CS))
        s(o['cont']).insert(_R(x0 + xd - CS, y0 + y - CS, x0 + xd + CS, y0 + y + CS))
    xg = x0 + SD + L / 2.0
    s(o['cont']).insert(_R(xg - CS, y0 - 0.7 - CS, xg + CS, y0 - 0.7 + CS))

    s(o['m1']).insert(_R(x0 + xs - M1W / 2, y0 + 0.25, x0 + xs + M1W / 2, y0 + W - 0.25))
    s(o['m1']).insert(_R(x0 + xd - M1W / 2, y0 + 0.25, x0 + xd + M1W / 2, y0 + W - 0.25))
    s(o['m1']).insert(_R(xg - M1W / 2, y0 - 0.95, xg + M1W / 2, y0 - 0.45))

    # ---- n-tap (nwell 접속, VDD) : pdiff 오른쪽 ----
    tx1, tx2 = x0 + xr + 0.8, x0 + xr + 1.8
    ty1, ty2 = y0 + 0.2, y0 + 1.2
    s(o['comp']).insert(_R(tx1, ty1, tx2, ty2))
    s(o['nplus']).insert(_R(tx1 - EXT, ty1 - EXT, tx2 + EXT, ty2 + EXT))
    # n-tap 컨택트: 간격 0.5 (gap 0.28 > CO.2a 0.24)
    for (cx, cy) in [(tx1 + 0.5, ty1 + 0.25), (tx1 + 0.5, ty1 + 0.75)]:
        s(o['cont']).insert(_R(cx - CS, cy - CS, cx + CS, cy + CS))
    s(o['m1']).insert(_R(tx1 + 0.25, ty1 + 0.1, tx1 + 0.75, ty2 - 0.1))

    # 포트 라벨 — 항상 그림
    if labels:
        s(o['m1lb']).insert(db.Text(label_prefix + "S", U(x0 + xs), U(y0 + W / 2)))
        s(o['m1lb']).insert(db.Text(label_prefix + "D", U(x0 + xd), U(y0 + W / 2)))
        s(o['m1lb']).insert(db.Text(label_prefix + "G", U(xg), U(y0 - 0.7)))
        s(o['m1lb']).insert(db.Text(label_prefix + "B", U(tx1 + 0.5), U(ty1 + 0.5)))

    return dict(S=(x0 + xs, y0 + W / 2), D=(x0 + xd, y0 + W / 2),
                G=(xg, y0 - 0.7), B=(tx1 + 0.5, ty1 + 0.5))


def polyres(ly, cell, x0, y0, Lbody, W, labels=True, name="R"):
    """npolyf_u 폴리저항 (310 ohm/sq).
    body = sab & res_mk & nplus & poly2  (길이 Lbody, 폭 W)

    DRC rules applied:
      LRES.5 : nplus overlaps the poly resistor by 0.30
      LRES.6 : sab overlaps the resistor by 0.28 in the WIDTH direction
      SB.10  : poly2 extends 0.22 beyond the sab (length direction) -> we use 0.60
      NP.9   : nplus overlaps the unsalicided poly by 0.18
    """
    o = _lay(ly)
    s = cell.shapes
    E  = 0.60        # poly2 extension beyond sab (>= SB.10 0.22)
    SW = 0.28        # sab overlap in width direction (LRES.6)
    NE = 0.30        # nplus overlap (LRES.5)
    x1, x2 = x0, x0 + Lbody

    # poly2 (body + extensions in length direction only)
    s(o['poly']).insert(_R(x1 - E, y0, x2 + E, y0 + W))
    # sab + res_mk : wider than poly in W, shorter in L
    s(o['sab']).insert(_R(x1, y0 - SW, x2, y0 + W + SW))
    s(o['resmk']).insert(_R(x1, y0 - SW, x2, y0 + W + SW))
    # nplus : must overlap the WHOLE poly2 by NE (LRES.5)
    s(o['nplus']).insert(_R(x1 - E - NE, y0 - NE, x2 + E + NE, y0 + W + NE))

    # poly contacts at both ends (on the silicided extension, outside sab)
    cy1, cy2 = y0 + 0.5, y0 + W - 0.5
    cxl, cxr = x1 - 0.35, x2 + 0.35
    for cy in (cy1, cy2):
        for cx in (cxl, cxr):
            s(o['cont']).insert(_R(cx - CS, cy - CS, cx + CS, cy + CS))

    # metal1 pads
    s(o['m1']).insert(_R(cxl - 0.35, y0 + 0.18, cxl + 0.35, y0 + W - 0.18))
    s(o['m1']).insert(_R(cxr - 0.35, y0 + 0.18, cxr + 0.35, y0 + W - 0.18))

    if labels:
        s(o['m1lb']).insert(db.Text(name + "A", U(cxl), U(y0 + W / 2)))
        s(o['m1lb']).insert(db.Text(name + "B", U(cxr), U(y0 + W / 2)))

    return dict(A=(cxl, y0 + W / 2), B=(cxr, y0 + W / 2))


def save(ly, path):
    ly.write(path)
    print("written:", path)
