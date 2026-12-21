# ne555 — 8-pin NE555-compatible timer (GF180MCU 3.3 V)

A full-custom 555 timer macro for the wafer.space GF180MCU RUN3 shuttle,
laid out from scratch with a Python generator (no standard cells, no
LibreLane) and verified with KLayout DRC + magic/netgen LVS.

```
size      : 120.300 x 204.500 um
devices   : 28 MOSFET (nfet_03v3 / pfet_03v3) + 3 npolyf_u resistors
nets      : 22
metal     : Metal1, Via1, Metal2
pins      : 8  (true NE555 pinout, all on the top edge, Metal2)
DRC       : 0 violations (KLayout gf180mcuD, all decks except density)
Antenna   : 0 violations
LVS       : netgen "Circuits match uniquely" (31/31 devices, 22/22 nets)
astable   : 4724 Hz at R1=R2=10k, C=10n   (period 211.6 us)
supply    : 264 uA
```

## Pinout (identical to a commercial NE555, DIP-8)

| NE555 pin | macro pin | dir | LEF RECT (um) |
|---|---|---|---|
| 8 VCC | `vdd` | POWER | 0.000 182.800 1.000 183.800 |
| 5 CTRL | `ctrl` | INPUT | 7.000 182.800 8.000 183.800 |
| 1 GND | `vss` | POWER | 10.000 182.800 11.000 183.800 |
| 6 THRESH | `thresh` | INPUT | 19.000 182.800 20.000 183.800 |
| 7 DISCH | `disch` | OUTPUT | 76.000 182.800 77.000 183.800 |
| 2 TRIG | `trig` | INPUT | 84.000 182.800 85.000 183.800 |
| 3 OUT | `out` | OUTPUT | 95.000 182.800 96.000 183.800 |
| 4 RESET | `reset` | INPUT | 114.000 182.800 115.000 183.800 |

All pins are 1x1 um Metal2 pads on the **top edge** of the macro, each with a
via1 down to the internal Metal1 trunk.  Place the macro at the top of the
free area with NORTH pads and every connection is about 40 um.

## What is inside

* 2 comparators (2/3 VCC and 1/3 VCC) built from 5-transistor OTAs plus an
  inverter, so the latch sees a clean CMOS level
* the internal divider: 3 x 20.46 k npolyf_u (W=1 um, L=66 um), CTRL brought
  out like a real NE555
* a NAND SR latch with a dedicated RESET override NMOS
  (`q = NAND(set_n, q_n) . NOT(reset)`)
* an open-drain DISCH NMOS (W=20 um) and a 2-stage output buffer
* the comparator tail current sources are biased from the 1/3 VCC tap,
  exactly like the original NE555, which is why there is no extra bias pin

## Differences from a commercial NE555

| item | NE555 | this macro |
|---|---|---|
| divider | 3 x 5 k | 3 x 20.46 k -> divider current 54 uA, do not load the pins heavily |
| output drive | ~200 mA bipolar | CMOS inverter Wn=6 / Wp=16 um |
| DISCH | ~200 mA bipolar | NMOS W=20 um |
| supply current | 3-10 mA | 264 uA |
| min supply | 4.5 V | 3.3 V |

## Files

| file | contents |
|---|---|
| `layout/ne555_core.gds` | macro GDS, origin (0,0), dbu 0.001 |
| `layout/ne555_core.lef` | LEF abstract, 8 pins on Metal2 |
| `layout/ne555_full_lvs.spice` | LVS reference netlist |
| `scripts/gen_555_ultra.py` | generator (writes GDS + LEF) |
| `scripts/gf180_lib.py` | parametric device library |
| `xschem/` | schematics (top: `ne555_core.sch`) |
| `INTEGRATION.md` | integration request with pad proposals |

## Chip art

Three lines of text are etched on Metal1 above the pins:

```
THE FIRST SMALL, CUTE NE555
CIRCUIT I EVER BUILT
MKT0109  2026-12
```

## Repro

```bash
cd scripts
python3 gen_555_ultra.py     # -> /tmp/ne555_ultra.gds
                             #    /tmp/ne555_ultra_final.gds
                             #    /tmp/ne555_core.lef
```

## Verification commands

```bash
# DRC
klayout -b -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/gf180mcu.drc \
  -rd input=layout/ne555_core.gds -rd report=/tmp/drc.lyrdb \
  -rd variant=gf180mcuD -rd decks=all,-density -rd workers=max

# extract + LVS
magic -dnull -noconsole -rcfile $PDK_ROOT/$PDK/libs.tech/magic/gf180mcuD.magicrc <<EOF
gds read layout/ne555_core.gds
load ne555_core
extract
ext2spice lvs
ext2spice /tmp/extracted.spice
quit
EOF
netgen -batch lvs "/tmp/extracted.spice ne555_core" \
                   "layout/ne555_full_lvs.spice ne555_core" \
                   $PDK_ROOT/$PDK/libs.tech/netgen/gf180mcuD_setup.tcl /tmp/lvs.out
```
