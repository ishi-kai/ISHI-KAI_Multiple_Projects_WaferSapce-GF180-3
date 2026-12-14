# ne555_core — integration request

555 timer (astable) core, GF180MCU 3.3V, full-custom layout.

## 1. Deliverables

| file | contents |
|---|---|
| `layout/ne555_ultra_final.gds` | macro GDS, origin at (0,0), top cell `ne555_core` |
| `layout/ne555_ultra.gds` | same layout before origin alignment |
| `layout/ne555_core.lef` | LEF abstract, 6 pins on Metal2 |
| `layout/ne555_full_lvs.spice` | LVS reference netlist (30 devices) |
| `layout/gen_555_ultra.py` | regeneration script (source of truth) |
| `layout/make_lef_ultra.py` | origin alignment + LEF writer |
| `layout/gf180_lib.py` | device generator library |

## 2. Macro summary

| item | value |
|---|---|
| cell name | `ne555_core` |
| size | **116.30 x 183.80 um** |
| area | 21,376 um^2 |
| devices | 27 MOSFET (nfet_03v3 / pfet_03v3) + 3 npolyf_u resistors |
| metal used | Metal1, Via1, Metal2 (no M3 and above) |
| supply | 3.3 V (VDD / VSS) |

## 3. Pin list — all pins on the TOP EDGE, Metal2, 1.0 x 1.0 um

| pin | dir | use | x range | y range |
|---|---|---|---|---|
| `vdd` | inout | POWER | 17.5 .. 18.5 | 182.8 .. 183.8 |
| `vss` | inout | POWER | 27.5 .. 28.5 | 182.8 .. 183.8 |
| `ct` | input | SIGNAL | 36.5 .. 37.5 | 182.8 .. 183.8 |
| `vbias` | input | SIGNAL | 63.0 .. 64.0 | 182.8 .. 183.8 |
| `disch` | output | SIGNAL | 93.5 .. 94.5 | 182.8 .. 183.8 |
| `out` | output | SIGNAL | 112.5 .. 113.5 | 182.8 .. 183.8 |

Every pin is a 1 x 1 um Metal2 pad with a via1 down to the internal Metal1
trunk, so no via drop is needed under the PDN straps.

**Placement suggestion:** put `ne555_core` at the TOP of the free area with
the padring on the NORTH side. Every connection is then about 40 um
(up on Metal2, sideways on Metal3, down to the pad).

## 4. Function

```
ct     : timing node (THRESH + TRIG).  Connect R1/R2 to vdd and C to vss.
disch  : open-drain discharge output   (NMOS W=20/L=1 to vss)
out    : buffered output               (2-stage inverter, Wn=6/Wp=16)
vbias  : tail-current bias input, about 0.85 V
vdd/vss: 3.3 V supply
```

Astable period with R1 = R2 = 10k, C = 10n: 212 us  (f = 4.7 kHz, simulated).

## 5. Pad assignment (proposal for slot 0p5x0p5)

| macro pin | pad | side |
|---|---|---|
| `vdd` | `dvdd` | NORTH |
| `vss` | `dvss` | NORTH |
| `ct` | `analog[0]` | NORTH |
| `vbias` | `analog[1]` | NORTH |
| `disch` | `analog[2]` or `bidir` | NORTH / SOUTH |
| `out` | `bidir[0]` | SOUTH / EAST |

The slot provides 3 analog + 2 input + 6 bidir pads, so the 4 signals fit with
room to spare.

## 6. Verification

| check | result |
|---|---|
| KLayout DRC (gf180mcuD, decks = all,-density) | **0 violations** |
| netgen LVS vs `ne555_full_lvs.spice` | **Circuits match uniquely** (no property errors) |
| extracted devices | 30 = 30 |
| extracted nets | 21 = 21 |
| ngspice functional sim | oscillates, 4715 Hz |
| duplicate terminal check (in the generator) | 0 |

LVS uses magic extraction (`ext2spice lvs`) + netgen with
`gf180mcuD_setup.tcl`. The reference netlist uses magic's device syntax:

```
X.. <D> <G> <S> <B>  nfet_03v3  w=3u l=1u
X.. <D> <G> <S> <B>  pfet_03v3  w=5u l=1u
X.. <A> <B> <BULK>   npolyf_u   r_width=1u r_length=66u
```

If your flow wants a different dialect, re-extract from the GDS — the geometry
is the source of truth.

## 7. Open questions for the integrator

1. Final pad assignment (which pads are free).
2. PDN obstruction rectangle to keep clear inside the macro area.
3. Whether M2 pin access is acceptable, or you prefer M3.

## 8. Repro

```bash
cd layout
python3 gen_555_ultra.py      # -> /tmp/ne555_ultra.gds
python3 make_lef_ultra.py     # -> /tmp/ne555_ultra_final.gds + /tmp/ne555_core.lef
```
