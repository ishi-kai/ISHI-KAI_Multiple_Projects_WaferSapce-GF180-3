# AI Generated GPS FrontEnd (GNSS AFE rev.5c)

- **Author:** [noritsuna](https://github.com/noritsuna)
- **Original repository (full design data and history):** https://github.com/noritsuna/AI_Generated_GPSFrontEnd
  - The most detailed document there is [README_EN.md](https://github.com/noritsuna/AI_Generated_GPSFrontEnd/blob/main/README_EN.md). This page summarizes it for this MPW.
- **Version on this die:** `rev.5c` (2026-12-13). The analog hard macro on the MPW die is identical to the stand-alone `rev.5c` release (XOR 0 on all layers).
- **Location on the die:** north end, `gnss_afe_analog_r5` at `[462.6, 2553.91]` µm, orientation `FN` (mirrored). See the [chip floorplan](../images/chip_floorplan.png).

This is a general-purpose civilian, educational, and fundamental-research RF/IF analog front-end IC for a GPS L1 C/A + Galileo E1 receiver, functionally equivalent to the commercial MAX2769 (2-bit I/Q digital IF output only; no baseband correlator, PVT positioning solver, decryption, anti-jamming, or radiation-hardening circuits). It includes an on-chip inductorless noise-cancelling LNA. The design was generated with AI coding agents, with every step verified by simulation, DRC and LVS. The original repository keeps the design history and full documentation. See [EXPORT_CONTROL_NOTICE.md](../EXPORT_CONTROL_NOTICE.md) for the open-source publication scope and export-control notice.

![GPS FrontEnd macro with block names](images/macro_blocks.png)

## 1. Files in this directory

| Path | Content |
|---|---|
| [`macro/gnss_afe_analog_r5.gds.gz`](macro/) | Analog hard macro GDS (1013.9 × 2098.7 µm), gzip-compressed. Run `../restore_large_files.sh` to get the `.gds` (SHA-256 `8442cfff…`) |
| [`macro/gnss_afe_analog_r5.lef`](macro/gnss_afe_analog_r5.lef) | LEF abstract used by LibreLane |
| [`macro/gnss_afe_analog_r5.spice`](macro/gnss_afe_analog_r5.spice) | LVS netlist of the macro |
| [`xschem/`](xschem/) | xschem schematics and symbols of every cell of `rev.5c` (top: `gnss_afe_analog_r5.sch`) |
| [`images/schematics/`](images/schematics/) | The same schematics redrawn with every net drawn as a wire (57 sheets plus 1 reference sheet `rf_gm_before_fix`, easier to read than the label-connected xschem sheets) |
| [`images/macro_blocks.png`](images/macro_blocks.png) | Macro layout with the block names |
| [`images/rev5_hybrid_macro_layout.png`](images/rev5_hybrid_macro_layout.png), [`images/rev5_hybrid_chip_0p5x1.png`](images/rev5_hybrid_chip_0p5x1.png) | Macro layout and the stand-alone GPS chip (before MPW integration) |
| [`../chip_top/src/chip_core.sv`](../chip_top/src/chip_core.sv) | Digital part (SPI, automatic gain control, VCO band selection). It is synthesized with the chip top level |

## 2. Specification

| Item | Value |
|---|---|
| Receive frequency | 1575.42 MHz (GPS L1 C/A, Galileo E1) |
| Reference clock (`REFIN`) | 16.368 MHz |
| VCO | 785.664 MHz (48 × reference). The mixer is sub-harmonic and works at 2 × VCO = 1571.328 MHz |
| IF | 4.092 MHz (low IF, one quarter of the sample rate) |
| Output | 2 bits each for I and Q (sign / magnitude), sample clock 16.368 MHz |
| Supplies | Three 3.3 V supplies: `VDDA` (analog), `VDDV` (VCO / PLL), `DVDD` (digital). Verified range 3.135 to 3.465 V |
| Supply current | `VDDA` 44 mA, `VDDV` 26 mA (TT, minimum gain) |
| Process / devices | GF180MCU (`gf180mcuD`), 3.3 V devices only, 5 metal layers |

## 3. Circuit

Signal path: **LNA → RF transconductor → passive I/Q mixer → TIA → fixed-gain stages → 4th-order complex band-pass filter (Gm-C) → variable-gain amplifier → 2-bit ADC**.

| Block (cell) | Description | Schematic |
|---|---|---|
| LNA (`lna_nc_r5`) | Inductorless noise-cancelling LNA, self-biased input (~1 V DC). NF 2.2 dB (TT, after extraction) | [png](images/schematics/lna_nc_r5.png) |
| RF Gm (`rf_gm`) | Differential RF transconductor with common-mode feedback (CMFB). The CMFB compensation was redesigned after an oscillation was found (Sec. 5) | [png](images/schematics/rf_gm.png) |
| Mixer (`pmix_iq`) | 25 % duty passive I/Q mixer, LO from the divided VCO | [png](images/schematics/pmix_iq.png) |
| TIA (`tia_if`, ×2) | Virtual-ground transimpedance amplifier, feedback 8 kΩ // 1.5 pF, output common mode 0.80 V | [png](images/schematics/tia_if.png) |
| IF section (`if_complex_r5` = `if_pre_r5`, `cbpf_biquad1/2`, `vga_chain_r5`) | +27 dB fixed gain, complex band-pass filter (pass band ~2 to 6.5 MHz, image rejection ~42 dB), variable gain in 10 steps, offset cancellation | [if_complex_r5](images/schematics/if_complex_r5.png), [cbpf_biquad1](images/schematics/cbpf_biquad1.png), [vga_chain_r5](images/schematics/vga_chain_r5.png) |
| Filter tuning (`gm_master_r5`) | Switched-capacitor master loop that sets the Gm-C filter frequency continuously. 3 bandwidth settings through SPI | [png](images/schematics/gm_master_r5.png) |
| VCO (`vco_maneatis4`) | 4-stage differential ring VCO with Maneatis symmetric loads, 4 bands | [png](images/schematics/vco_maneatis4.png) |
| PLL (`pll_core_r5`, `refbuf_r5`, `vc_win_r5`) | PFD, charge pump 100 µA, on-chip loop filter, divide-by-48, window comparator for band selection | [pll_core_r5](images/schematics/pll_core_r5.png), [cp_r5](images/schematics/cp_r5.png), [loop_filter_r5](images/schematics/loop_filter_r5.png) |
| Bias (`bgr_bias`) | Band gap (1.22 V) and current distribution, with a start-up circuit that watches the output voltage | [png](images/schematics/bgr_bias.png) |
| ADC (`adc2b_r5`, ×2) | 2-bit sign / magnitude ADC with pre-amplified StrongARM comparators | [png](images/schematics/adc2b_r5.png) |
| AFC DAC (`afc_dac_r5`, `r2r_buf`) | 8-bit R-2R DAC with buffer (`AFCOUT`) for tuning the external reference oscillator | [png](images/schematics/afc_dac_r5.png) |
| Test (`test_r5`) | Analog test multiplexer for IF signals and DC voltages, probe pads | [png](images/schematics/test_r5.png) |
| Whole macro | Top-level connection of all blocks | [png](images/schematics/gnss_afe_analog_r5.png), whole chip: [chip_all_r5](images/schematics/chip_all_r5.png) |

Notes on the schematic images:
- They were drawn from the xschem netlists of `rev.5b`. `rev.5c` is `rev.5b` with two cells put back to the earlier (2026-12-08) version: `tia_if` and `gm_master_r5`. The sheets of these two cells in `images/schematics/` therefore show the `rev.5b` version; the xschem files in [`xschem/`](xschem/) are the exact `rev.5c` cells.
- `rf_gm_before_fix` is the RF Gm before the oscillation fix, kept for reference only. It is not on the chip.
- Some sheet titles quote old values (for example "VCM=1.15V" of `tia_if`; the actual value is 0.80 V). Use the device sizes in the drawing.

## 4. Layout and schematic correspondence

The macro is built from one hard cell per schematic block. The table gives the block cells in the macro GDS (macro coordinates, north up as in the GDS cell; on the MPW die the macro is placed mirrored, `FN`).

| GDS cell | Schematic | Position (x, y) µm | Size (w × h) µm |
|---|---|---|---|
| `gnss_lna_nc_r5` | `lna_nc_r5` | 13.3, 1832.6 | 224.3 × 247.4 |
| `gnss_rf_gm` | `rf_gm` | 240.8, 1832.6 | 187.9 × 165.3 |
| `gnss_pmix_iq` | `pmix_iq` | 431.9, 1832.6 | 91.3 × 109.6 |
| `gnss_tia_if` (I, Q) | `tia_if` | 526.4 / 757.4, 1832.6 | 227.8 × 164.8 |
| `gnss_vco_maneatis4` | `vco_maneatis4` | 149.6, 1572.9 | 456.6 × 243.2 |
| `gnss_refbuf_r5` | `refbuf_r5` | 609.0, 1571.7 | 136.8 × 162.6 |
| `gnss_vc_win_r5` | `vc_win_r5` | 14.0, 1573.4 | 132.6 × 77.6 |
| `gnss_r2r_buf` | `r2r_buf` | 749.0, 1573.4 | 112.3 × 65.2 |
| `gnss_pll_core_r5` | `pll_core_r5` | 14.0, 1299.0 | 701.0 × 259.5 |
| `gnss_gm_master_r5` | `gm_master_r5` | 718.2, 1299.0 | 269.8 × 236.0 |
| `gnss_if_complex_r5` | `if_complex_r5` | 14.5, 584.5 | 981.1 × 699.6 |
| `gnss_bgr_bias` | `bgr_bias` | 14.5, 370.8 | 199.3 × 199.2 |
| `gnss_adc2b_r5` (I, Q) | `adc2b_r5` | 217.0 / 484.4, 370.8 | 264.2 × 176.6 |
| `gnss_afc_dac_r5` | `afc_dac_r5` | 751.8, 370.8 | 134.0 × 121.3 |
| `gnss_test_r5` | `test_r5` | 19.4, 179.9 | 893.7 × 176.0 |
| `gnss_decap`, `gnss_decap_vco` | `decap`, `decap_vco` | 888.8, 370.8 / 864.3, 1573.4 | 112.0 × 177.2 / 112.0 × 187.7 |
| 7 probe pads (`*_pp_*`) | test pads | y = 84.5 | 80 × 82 each |
| 26 × `gnss_cdm_clamp`, `inv_dig`, `inv_lo2` | CDM clamps and buffers at the macro pins | south edge | – |

Floorplan reasoning:
- The RF part (LNA, Gm, mixer, TIAs) sits in one row at the edge next to the RF pad, so the RF wires are short and do not cross other blocks.
- The VCO, reference buffer and PLL are in the next rows, on their own supply `VDDV`, away from the IF section.
- The IF section is in the middle, and the ADCs, bias and DAC are at the far end, closest to the digital part of the chip.
- Every cell was checked alone (Magic DRC, Netgen LVS) and then the whole macro (LVS match). Parasitics were extracted from the layout (Magic RC extraction), and all the results in section 5 are after extraction unless marked.

## 5. Simulation results (ngspice / Xyce, after parasitic extraction)

Corners: TT (3.3 V, 27 °C), SS (3.135 V, 85 °C), FF (3.465 V, −20 °C).

### 5.1 Per-block results

| Item | TT | SS | FF |
|---|---|---|---|
| IF gain (minimum to maximum) | 35.0 to 66.6 dB | 34.3 to 66.5 dB | 35.6 to 66.5 dB |
| IF −3 dB band (maximum gain) | 2.07 to 6.46 MHz | 1.85 to 5.96 MHz | 2.35 to 7.06 MHz |
| IF image rejection (no mismatch) | 42.1 dB | 46.4 dB | 39.4 dB |
| RF conversion gain (driven by the real VCO) | +36.9 dB | +32.9 dB | +38.7 dB |
| Total gain (RF input → ADC input, min to max) | 72.0 to 103.5 dB | 67.2 to 99.5 dB | 74.3 to 105.2 dB |
| Expected chip NF (estimate) | 3.1 to 4.5 dB | 4.6 to 7.5 dB | 2.7 to 3.4 dB |

The NF is an estimate from the LNA NF, the TIA noise and the IF noise (ngspice cannot run a transient with device noise).

### 5.2 Whole-macro transient (power-up to ADC output, minimum gain, RF input 50 µV)

The whole extracted macro is simulated from supply ramp to the ADC output codes, with the PLL closed.

| Item | TT | SS | FF |
|---|---|---|---|
| PLL lock (control voltage near final value) | < 3 µs | < 3 µs | < 3 µs |
| VCO within ±100 kHz of target | 6.0 µs | 7.5 µs | 4.5 µs |
| Gain, RF input → ADC input | +72.1 dB | +66.3 dB | +74.9 dB |
| I/Q amplitude / phase error | 0.06 dB / 0.4° | 0.02 dB / 0.2° | 0.06 dB / 0.2° |
| Image suppression at the ADC input | 47.4 dB | 50.3 dB | 46.3 dB |
| Supply current `VDDA` / `VDDV` | 44.2 / 26.1 mA | 41.1 / 21.0 mA | 49.1 / 27.0 mA |

For `rev.5c` (2026-12-13), 6 more whole-macro runs confirmed PLL lock in every case, TIA output common mode 0.78 to 0.79 V, and gain, I/Q balance and image rejection equal to or better than the earlier versions.

### 5.3 Other checks

| Item | Result |
|---|---|
| PLL phase margin | 39 to 48° (loop bandwidth 1.6 to 2.5 MHz) |
| Phase noise (thermal only, estimate) | −100 to −102 dBc/Hz at 1 MHz, referred to the LO |
| Image rejection with mismatch (TT) | about 30 dB typical, a little over 20 dB for a poor sample |
| Band gap spread | σ 14 mV (1.2 %) |
| Stress check | 770 FETs × 8 corners: no device above 3.63 V |
| Stability | All 11 feedback loops stable at 6 corners (e.g. `rf_gm` CMFB 56.3 to 59.4° after the fix) |
| Start-up | Band gap: 0 failures in 210 mismatch runs. Charge-pump bias: all 2400 mismatch runs start during the supply ramp |
| RF input match | With 100 pF DC block, 1.8 pF shunt and 3.5 to 3.6 nH series, S11 −33 dB (TT), −19 dB (SS), −24 dB (FF) |

### 5.4 Problems found by simulation and fixed

| Problem | Fix |
|---|---|
| Band gap could stay at 0.3 V with mismatch (16 of 40 runs) | The start-up circuit now watches the output voltage |
| Charge-pump bias took up to 60 ms to start at −40 °C | One start-up transistor added |
| RF Gm common-mode loop oscillated at ~20 MHz (phase margin −23 to −34°) | Compensation changed to 10 kΩ + MIM from each output to the CMFB node |
| StrongARM comparator had ±60 mV hysteresis after extraction | Two-stage buffers and a symmetric layout (hysteresis < 1 mV) |

Open points (not verified): whole-chain transient with noise, flicker phase noise, combined digital + analog transient, and an in-band disturbance of 1 to 2 µV (referred to the RF input) seen only with top-level parasitics at maximum gain. Details are in sections 7 and 11 of the original README.

## 6. Pins on the MPW die

The GPS FrontEnd uses the north side and the north part of the east and west sides of the 72-pad frame (pads #22 to #58, plus the north pads). See [`../docs/pin_list.csv`](../docs/pin_list.csv) for the whole table.

| Side | Pads (function) |
|---|---|
| North (#37 → #44) | `VSS` (RF ground), `RFIN`, `VDDA`, (COB VDD, cut off), `VSS`, `VDDV`, `AFCOUT`, `REFIN` |
| West (#45 → #57) | `VCTRL`, `VDD`, (COB VDD, cut off), `VSS`, `SCLK`, `CS_N`, `SDI`, `SDO`, `RST_N`, `VDD`, `ATI`, `ATQ`, `REFCK_T` |
| East (#36 → #22) | `I_SIGN`, `VDD`, (COB VDD, cut off), `VSS`, `I_MAG`, `Q_SIGN`, `Q_MAG`, `CLKOUT`, `VDD`, `AMUX`, `VBGT`, `IBIAS`, `FB_T`, (COB VDD, cut off), `VSS` (#22) |

`VDD` here is the GNSS digital supply (`DVDD`, 3.3 V). It is isolated from the supplies of the other projects.

## 7. How to use

- **An external series DC-blocking capacitor (47 to 100 pF) on `RFIN` is mandatory.** `RFIN` is self-biased at about 1 V; shorting it to ground raises the LNA current from 16.5 to 27 mA and S11 goes to −4 dB.
- All supplies are 3.3 V (max 3.63 V). Apply `VDDA` and `VDDV` together.
- SPI: 24 bits, mode 0, MSB first, reset value `0x008000` (everything automatic). `SCLK` ≤ 12 MHz when reading `SDO`.

| Bits | Name | Content |
|---|---|---|
| 23 | `MAN_VCO` | 0: automatic VCO band selection, 1: manual |
| 22 | `MAN_AGC` | 0: automatic gain control, 1: manual |
| 21:19 | `TEST_SEL` | Test selection, `000` = normal, `111` = test clocks off |
| 18:17 | `SC_BW_TRIM` | Filter bandwidth: `00` nominal, `01` wide, `10` narrow |
| 16 | `ICP2` | Doubles the charge-pump current (do not set by hand) |
| 15:8 | `AFC` | `AFCOUT` DAC code |
| 7:6 | `VCO_BAND` | VCO band (manual mode) |
| 5:0 | `IF_GAIN` | Gain code (manual mode) |

- Bring-up order: `VBGT` (≈1.22 V) and `IBIAS` → `REFCK_T` / `FB_T` (equal frequency = PLL lock) → `AMUX` → `ATI` / `ATQ` (IF signal). The full procedure is in [TESTPORT_EN.md](https://github.com/noritsuna/AI_Generated_GPSFrontEnd/blob/main/TESTPORT_EN.md) of the original repository.

## 8. Physical verification

| Item | Result |
|---|---|
| Macro | Netgen LVS match. Magic DRC of the macro alone reports only the Metal4 / Metal5 wide-metal slot rules (MSLOT4.1, MSLOTMT.1); the official KLayout DRC of the whole chip, which includes the macro, is 0 |
| Stand-alone GPS chip (`rev.5c`) | LibreLane LVS match, KLayout DRC 0, antenna 0, official precheck passed, gate-level simulation passed |
| On the MPW die | See the [top README](../README.md): LVS match of the whole die, gate-level simulation of the SPI / AGC / VCO-band logic passed, precheck 17/17 |
