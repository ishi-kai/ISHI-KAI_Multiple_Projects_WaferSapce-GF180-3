# NE555: NE555-compatible timer (`ne555_core`)

- **Author:** MA_KYUNGTAE (signature on the layout: `MKT0109`)
- **Source:** the author's delivery `ne555/` (README, layout, schematics and generator), kept here unchanged: [`ORIGINAL_README.md`](ORIGINAL_README.md), [`ORIGINAL_INTEGRATION.md`](ORIGINAL_INTEGRATION.md)
- **Location on the die:** east of the centre, `i_ne555` at `[1340.0, 1340.0]` µm, orientation `N`, 120.30 × 204.45 µm. See the [chip floorplan](../images/chip_floorplan.png).
- **Supply:** its own isolated supply `VDD_555` (**3.3 V**, pad #15) with the common `VSS`.

A full-custom 555 timer with the pin functions of a commercial NE555. The layout was drawn from scratch by a Python generator (no standard cells, no place and route): 28 MOSFETs and 3 poly resistors on Metal1 / Metal2 only.

![ne555_core layout](images/ne555_core.png)

## 1. Files in this directory

| Path | Content |
|---|---|
| [`layout/ne555_core.gds`](layout/ne555_core.gds) | Macro GDS (top cell `ne555_core`, origin (0, 0)) |
| [`layout/ne555_core.lef`](layout/ne555_core.lef) | LEF abstract, 8 pins on Metal2 at the top edge |
| [`layout/ne555_full_lvs.spice`](layout/ne555_full_lvs.spice) | **Complete transistor-level schematic** (the LVS reference netlist) |
| [`scripts/gen_555_ultra.py`](scripts/gen_555_ultra.py), [`scripts/gf180_lib.py`](scripts/gf180_lib.py) | Layout generator and its parametric device library |
| [`xschem/`](xschem/) | xschem sheets of the sub-blocks: `comp_a.sch` / `comp_b.sch` (comparators), `sr_latch.sch` (latch), `ne555_core.sch` (resistor divider). They are working sheets of the parts; the complete circuit is the netlist above |
| [`sim/`](sim/) | Astable simulation added for this repository: testbench template, corner script, plot script, results |
| [`images/`](images/) | Layout plot (by the author) and simulation waveforms |

## 2. Pins

| NE555 pin | Macro pin | Pad on the die | Note |
|---|---|---|---|
| 8 VCC | `vdd` | #15 (`VDD_555`) | 3.3 V supply (3.3 V devices; do not use 5 V) |
| 1 GND | `vss` | #11 and the common ground | |
| 4 RESET | `reset` | #16 | **Active-HIGH in this macro** (see below) |
| 3 OUT | `out` | #17 | CMOS output, Wn 6 µm / Wp 16 µm |
| 2 TRIG | `trig` | #18 | |
| 7 DISCH | `disch` | #19 | Open-drain NMOS, W 20 µm |
| 6 THRESH | `thresh` | #20 | |
| 5 CTRL | `ctrl` | #21 | Internal divider tap (2/3 VCC) |

The signals use analog pads (`asig_5p0`) connected straight to the macro, so external R / C can be attached exactly as for a DIP-8 NE555 (connect TRIG and THRESH outside the chip for the astable circuit).

> **RESET polarity.** In a commercial NE555, RESET is active-low and is tied to VCC in normal use. In this macro, RESET drives an NMOS that pulls the latch output low: `q = NAND(set_n, q_n) AND NOT(reset)`. **RESET = high forces OUT low; tie RESET to GND (or drive it low) for normal operation.** Tying it to VCC as on a commercial part holds the output low (checked in simulation).

## 3. Circuit

```
            VCC
             |
            R1 20.46k            THRESH ──►┌ comparator A ┐  outa ─► INV ─► reset_n ─┐
             ├─────────── CTRL ───────────►└ (vs CTRL)    ┘                          │
            R2 20.46k                                                                ▼
             ├─────────── n13 (1/3 VCC) ──►┌ comparator B ┐  outb ─► INV ─► set_n ─► NAND SR latch ─► q ─► INV ─► INV ─► OUT
            R3 20.46k     (also biases     └ (vs TRIG)    ┘                          │   ▲
             |             both tails)        TRIG ──►                               │   └── RESET (NMOS pulls q low)
            GND                                                                      q_n ─► DISCH NMOS (W 20 µm) ─► DISCH
```

| Part | Devices (from `ne555_full_lvs.spice`) | Function |
|---|---|---|
| Divider | X28 to X30: `npolyf_u` W 1 µm, L 66 µm, 20.46 kΩ each | 2/3 VCC on CTRL, 1/3 VCC on `n13`; divider current 54 µA at 3.3 V |
| Comparator A (threshold) | X1, X2 NMOS pair 3/1 µm; X3 tail 5/2 µm; X4, X5 PMOS mirror 5/1 µm; X6 / X7 inverter | `outa` high when THRESH > CTRL; inverted to `reset_n` |
| Comparator B (trigger) | X8, X9 NMOS pair; X10 tail; X11, X12 PMOS mirror; X13 / X14 inverter | Compares TRIG with 1/3 VCC; gives `set_n` |
| Bias | Both tail transistors are biased from the 1/3 VCC tap | No separate bias pin needed (as in the original NE555) |
| SR latch | X15 to X22: two NAND2 (4/1 µm devices) | `q` set by the trigger comparator, reset by the threshold comparator |
| RESET | X31: NMOS 4/1 µm from `q` to GND, gate = `reset` | Overrides the latch |
| Discharge | X23: NMOS 20/1 µm, gate = `q_n` | Open-drain discharge of the timing capacitor |
| Output | X24 to X27: two inverters, Wn 6 µm / Wp 16 µm | Buffered OUT |

Differences from a commercial NE555: divider 3 × 20.46 kΩ instead of 3 × 5 kΩ (do not load CTRL heavily), CMOS output and DISCH instead of 200 mA bipolar, about 0.25 mA supply current instead of 3 to 10 mA, 3.3 V supply.

## 4. Layout and schematic correspondence

- The transistors are in the lower half of the macro, between horizontal supply rails.
- The three long horizontal bars at y ≈ 148 to 176 µm are the three `npolyf_u` divider resistors (L 66 µm each).
- Routing uses vertical Metal2 and horizontal Metal1 tracks. The 8 pins are 1 × 1 µm Metal2 pads on the top edge, each with a Via1 to the Metal1 trunk.
- The text above the pins (`THE FIRST SMALL, CUTE NE555 / CIRCUIT I EVER BUILT / MKT0109 2026-12`) is drawn in Metal1.
- LVS (author): Magic extraction vs `ne555_full_lvs.spice` with Netgen: **Circuits match uniquely**, 31 / 31 devices, 22 / 22 nets.

## 5. Simulation

### 5.1 By the author

ngspice functional simulation: astable with R1 = R2 = 10 kΩ, C = 10 nF oscillates at 4724 Hz (period 211.6 µs), supply 264 µA.

### 5.2 Corner simulation added for this repository ([`sim/`](sim/))

Classic astable connection of the macro (schematic netlist `ne555_full_lvs.spice`, PDK `gf180mcuD` ngspice models with MOS and resistor corners):

```
VCC ─ R1 10k ─┬─ DISCH
              R2 10k
              ├─ THRESH = TRIG ─ C 10 nF ─ GND
CTRL ─ 10 nF ─ GND      RESET ─ GND      OUT ─ 10 pF ─ GND
```

Run it with `sh run_corners.sh` (the 5 corners run in parallel, results in `results.txt`, waveforms in `out/`), then `python3 plot_waves.py`.

| Corner (MOS / resistor) | VCC | Temp. | Frequency | Period | Duty (OUT high) | Capacitor swing (fraction of VCC) | Supply current |
|---|---|---|---:|---:|---:|---|---:|
| TT | 3.3 V | 27 °C | 4729 Hz | 211.5 µs | 0.652 | 0.333 to 0.665 | 273 µA |
| SS | 3.0 V | 125 °C | 4650 Hz | 215.1 µs | 0.642 | 0.332 to 0.665 | 214 µA |
| FF | 3.6 V | −40 °C | 4770 Hz | 209.6 µs | 0.657 | 0.334 to 0.665 | 402 µA |
| TT | 3.0 V | 27 °C | 4715 Hz | 212.1 µs | 0.651 | 0.333 to 0.666 | 230 µA |
| TT | 3.6 V | 27 °C | 4740 Hz | 211.0 µs | 0.652 | 0.333 to 0.665 | 323 µA |

Values are measured on the 5th to 6th cycle, after the 10 nF capacitor on CTRL has charged (the first cycles are shorter while CTRL settles, see the waveforms). The TT value, 4729 Hz, agrees with the author's 4724 Hz.

The ideal 555 formula gives f = 1.44 / ((R1 + 2 R2) C) = 4.80 kHz and a duty cycle of (R1 + R2) / (R1 + 2 R2) = 0.667. The macro runs 0.6 to 3.1 % below the ideal frequency, and the spread over all corners and supplies is ±1.3 %: the thresholds are ratios of the on-chip divider (0.33 / 0.66 of VCC), so the frequency depends mainly on the external R and C. The supply current includes the current of the external timing network (R1 / R2) and of the divider.

![astable waveforms](images/ne555_astable_corners.png)

## 6. Verification

| Check | Result |
|---|---|
| KLayout DRC (author, `gf180mcuD`, all decks except density) | 0 |
| Antenna (author) | 0 |
| LVS (author, Netgen) | Circuits match uniquely |
| On the die | Cell identical to the author's GDS (LibreLane only adds the outline layer); pins straight to pads #16 to #21; supply `VDD_555` isolated from the other domains; LVS of the whole die matches |
| Magic DRC of the cell alone (PDK `354ca965`) | 6 reports of `PRES/LRES/HRES.7` at the ends of the three resistors. The resistor contacts are 0.24 µm from the edge of the salicide block. The KLayout rule (0.22 µm) passes, but Magic assumes the block extends 0.1 µm beyond the resistor and wants 0.32 µm. Moving the contacts 0.08 µm outward (the poly head has room) would satisfy both. Not changed for this tape-out |
