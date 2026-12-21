# megabytebeat (`megabytebeat_macro`, release `ishikai-run3-rc5`)

- **Author:** [proppy](https://github.com/proppy)
- **Original repository / release:** https://github.com/proppy/ttgf-megabytebeat/releases/tag/ishikai-run3-rc5
  (tarball `megabytebeat_macro-ishikai-run3-rc5.tar.gz`, SHA-256 `265ef4fb…`)
- **Location on the die:** south part, `i_megabytebeat` at `[520.0, 460.0]` µm, orientation `N`, size 896.00 × 760.48 µm. See the [chip floorplan](../images/chip_floorplan.png).
- **Supply:** its own isolated supply `VDD_BB` (5 V cells) with the shared `VSS`.

megabytebeat is a mixed-signal "bytebeat" music synthesizer for Eurorack-style modular synths. A digital bytebeat engine plays 24 tracks. Five on-chip 8-bit ADCs read control voltages (CV) and a 1 V/octave "track needle", and an on-chip 8-bit R-2R DAC outputs the audio at exactly 8 kHz.

![megabytebeat macro layout](images/megabytebeat_macro.png)

## 1. Files in this directory

| Path | Content |
|---|---|
| [`macro/gds/megabytebeat_macro.gds`](macro/gds/) | Hardened macro GDS. It is byte-identical to the release tarball, and the copy embedded in the chip has XOR 0 against it |
| [`macro/lef/`](macro/lef/), [`macro/vh/`](macro/vh/), [`macro/spice/`](macro/spice/) | LEF abstract, Verilog blackbox, LVS netlist (as used by the chip build) |
| [`macro/analog/`](macro/analog/) | The two analog sub-macros: `sc_adc_ramp_1ch_8b` (ramp ADC channel) and `r2r_ladder_8bit` (audio DAC). GDS, LEF and SPICE schematics |
| [`macro/config.yaml`](macro/config.yaml), [`pin_order.cfg`](macro/pin_order.cfg), [`megabytebeat_macro.sdc`](macro/megabytebeat_macro.sdc), [`pdn_cfg.tcl`](macro/pdn_cfg.tcl), [`metrics.json`](macro/metrics.json) | LibreLane configuration and final metrics of the macro build (from the release) |
| [`src/`](src/) | Source: the wrapper [`megabytebeat_macro.sv`](src/megabytebeat_macro.sv), the Google XLS (DSLX) sources (`*.x`) and the generated Verilog |
| [`handoff/`](handoff/) | The author's integration hand-off notes (rev1 → rev3; rev3 is the latest). They are kept as received, except that the community name in the titles was written in English (`ISHI-KAI`). They were written for an earlier integration of the chip, so coordinates in them can differ from this die (see section 6) |

## 2. Circuit

```
            8 MHz clk ──► ClkDiv250 ──► ICG ─ 320 kHz ─► 5 × 8-bit ramp ADC  ◄── ua[0..3] (CV a..d), ua[4] (1 V/oct needle)
                                   └──► ICG ─ 32 kHz ──► bytebeat engine (XLS, 24 tracks) ─► 8-bit R-2R DAC ─► ua[5] (audio, 8 kHz)
 12 control inputs ──► 2-FF synchronizers ──┘
```

| Part | Description |
|---|---|
| Digital core | Generated with [Google XLS](https://github.com/google/xls) from DSLX (`megabytebeat.x`, `ishikai_megabytebeat.x`, `adc_ramp.x`, `clk_div.x`) and synthesized with LibreLane using the 5 V standard cells `gf180mcu_fd_sc_mcu7t5v0`. 40,059 cell instances |
| Clocking | External 8.000 MHz `clk`. `ClkDiv250` and two integrated clock gates make 320 kHz for the ADCs (1.25 kHz refresh) and 32 kHz for the engine; audio is 32 kHz / 4 = 8000 Hz exactly |
| Reset / enable | `rst_n` and `ena` go through 2-FF synchronizers. With `ena = 0` the clocks are gated off completely and all analog outputs are clamped to 0 V, so the block is silent while the other projects on the die are measured |
| Ramp ADC (`sc_adc_ramp_1ch_8b`, ×5) | An 8-bit R-2R ladder of unsilicided poly resistors (`ppolyf_u_1k_6p0`, W 1 µm, L ≈ 20 µm), driven by `clkbuf_20` cells from the 8-bit ramp code. The analog input `adc_in` is summed into the ladder through the same resistor network, and a comparator output `cmp` tells the digital ramp when the sum crosses the threshold. Input impedance 35.9 to 46.4 kΩ. 1-LSB digital hysteresis |
| Audio DAC (`r2r_ladder_8bit`) | Passive 8-bit R-2R ladder of the same poly resistors, output on `ua[5]` (output resistance about 20.8 kΩ) |
| Track needle | `ua[4]` (0 to 5 V) is quantized at 83.33 mV per semitone and transposes the track number (mod 24) when `needle_en = 1` |
| Tie outputs | `vdd_bb_hi_s` / `vss_lo_s` are `VDD_BB`-domain constants. On this die they drive the `PD` / `PU` pins of all megabytebeat input pads, so no cell from the GPS supply touches a megabytebeat net |

Schematic-level views: the analog sub-macros are given as SPICE schematics ([`sc_adc_ramp_1ch_8b.spice`](macro/analog/sc_adc_ramp_1ch_8b.spice), [`r2r_ladder_8bit.spice`](macro/analog/r2r_ladder_8bit.spice)); the digital part is described by the source in [`src/`](src/).

## 3. Pins on the MPW die

| Pad | Signal | Function |
|---|---|---|
| #72 (W) | `VDD_BB` | Supply of megabytebeat (5.0 V) |
| #4 (S), #69 (W) | `VSS` | Common ground pads of the south-west section (their pad-ring VDD is fed from `VDD_BB`) |
| #71 (W) | `clk` | 8 MHz clock (Schmitt input) |
| #70 (W) | `rst_n` | Active-low reset |
| #67 (W) | `ena` | Enable (open = 0 = silent) |
| #66, #65, #64 (W) | `step_in`, `step_mode`, `t_reset` | Grain trigger, free-run / step mode, soft reset of `t` |
| #63, #62 (W) | `grain_up`, `grain_down` | Grain size |
| #9, #10 (E) | `adc_en`, `needle_en` | Enable CV ADCs / track needle |
| #13, #14 (E) | `track_up`, `track_down` | Track select (mod 24) |
| #1 (S) | `ua[5]` | Audio DAC output |
| #2 (S) | `ua[4]` | 1 V/oct track needle input |
| #3, #6, #7, #8 (S) | `ua[3]`, `ua[2]`, `ua[1]`, `ua[0]` | CV inputs d, c, b, a |

All 12 digital input pads have the pull-down enabled (`PD = vdd_bb_hi_s`, `PU = vss_lo_s`), so every input reads 0 when it is left open. The analog pins use `asig_5p0` pads and connect straight to the macro.

## 4. Simulation and verification (by the author, from the release CI)

| Check | Result |
|---|---|
| RTL / contract tests | cocotb tests of the XLS core, clock divider and wrapper before place and route |
| Formal | Post-route gate-level equivalence (Kepler Formal) and RTL-to-gate sequential equivalence of `clk_div`, `input_sync` and the 5-channel ADC logic |
| Analog sub-macros | KLayout DRC / LVS, Magic RC extraction, 10-corner PVT ngspice, INL difference between two extractors < 0.10 LSB |
| Gate-level | Verilator and Icarus gate-level simulation, Icarus with SDF at `max_ss_125C_4v50` and `min_ff_n40C_5v50` |
| Mixed-signal | 5 V `cocotbext-ams` run with extracted parasitics: 24-track WAV output and CV transitions; closed-loop ngspice co-simulation of the 5 ADCs and the DAC with the real clock divider |
| Macro sign-off (`metrics.json`) | DRC 0 (KLayout and Magic), LVS 0, XOR 0, antenna 0, setup worst slack +68.8 ns, hold worst slack +0.295 ns over 9 corners (4.5 to 5.5 V), static IR drop ≤ 225 mV, on-chip decap ≥ 75 pF |

## 5. Integration on this die (ISHI-KAI)

| Check | Result |
|---|---|
| Macro identity | `gds` / `lef` / `spice` / `vh` byte-identical to the release; the cell in the chip GDS has XOR 0 against the release GDS |
| Signals | All 12 macro inputs are on the same net as the `Y` of their input pad, with no buffer in between. `ua[0..5]` connect directly to `bb_ua_PAD[0..5]`; series resistance about 10 Ω (requirement < 30 Ω) |
| Supply | `VDD_BB` reaches the macro on Metal3 to Metal5 from pad #72; the pad-ring sections of megabytebeat are fed from `VDD_BB` (`fill10_supplyVDD` + `fill10_supplyDVDD`). No short to any other supply (checked by extracting the real Metal1 to Metal5 shapes) |
| Pull-downs | `clk` and `rst_n` were first left without pull. They were changed to `PD = vdd_bb_hi_s` following the author's hand-off rev3 (item INT-P1-3), and the chip was rebuilt |
| Chip STA | The macro is a black box in the chip-level STA; its timing is signed off by the author. There is no chip-level path to time (pads connect straight to the macro) |

## 6. Board notes (from the author's hand-off rev3)

- Supply `VDD_BB` = 5.00 V. Place 0.1 µF + 10 µF next to pad #72.
- Power-on reset: run the 8 MHz `clk` and hold `rst_n` low for at least 250 ns (10 to 100 µs recommended). There is no on-chip power-on reset.
- Keep every pin between `VSS − 0.3 V` and `VDD_BB + 0.3 V`; do not drive inputs before `VDD_BB` is up.
- Drive `ua[4:0]` with op-amp buffers of ≤ 100 Ω output resistance (0 to 5 V). Buffer `ua[5]` (≈ 20.8 kΩ source) with a high-impedance op-amp; do not connect headphones directly.
- Trigger inputs (`step_in`, `track_*`, `grain_*`) need pulses of at least 62.5 µs; debounce buttons externally.

Differences from the hand-off notes: the macro is placed at `y = 460` instead of 490 µm (30 µm south; clearances are kept), and the east pad order is `#9 adc_en`, `#10 needle_en`, `#13 track_up`, `#14 track_down`, the reverse of the order in the notes. The order on this die is the one in [`../docs/pin_list.csv`](../docs/pin_list.csv).
