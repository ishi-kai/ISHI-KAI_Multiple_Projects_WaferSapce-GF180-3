# Inductor TEG: `teg7p_L9_open_short_gr_open`

- **Author:** [noritsuna](https://github.com/noritsuna)
- **Source:** the inductor generator and EM tools of the GPS project (`inductor/` of https://github.com/noritsuna/AI_Generated_GPSFrontEnd; the L9 TEG itself was added after that repository was published and is first released here)
- **Location on the die:** west side, `i_ind_teg` at `[450.0, 1650.0]` µm, orientation `R270`, 696.0 × 541.3 µm (541.3 × 696.0 µm on the die). See the [chip floorplan](../images/chip_floorplan.png).
- **Pads:** #59 `VSS` (TEG guard ring), #60 `L9_P1`, #61 `L9_P2`. These three pads are `pad_noEMC` cells: bond pads **without ESD protection**, so that the pad capacitance and the ESD diodes do not disturb the RF measurement.

The purpose of this test structure is to check, **for the first time on real GF180 silicon, how well a spiral inductor designed with our generator and EM simulation matches its design values.** The inductor under test (`L9`) is `gps_vco_ind`, the symmetric differential inductor planned for the LC-VCO of the next GPS receiver (LO 3.142656 GHz = 2 × 1571.328 MHz).

![TEG layout](images/teg7p_L9_open_short_layout.png)

## 1. Files in this directory

| Path | Content |
|---|---|
| [`gps_vco_ind/teg_l9_os/teg7p_L9_open_short_gr_open.gds`](gps_vco_ind/teg_l9_os/teg7p_L9_open_short_gr_open.gds) | TEG GDS as generated (696.0 × 541.3 µm) and its description [`.json`](gps_vco_ind/teg_l9_os/teg7p_L9_open_short_gr_open.json), overview [`.png`](gps_vco_ind/teg_l9_os/teg7p_L9_open_short_overview.png), DRC reports (`*_drc_11K.lyrdb`, `*_drc_30K.lyrdb`, 0 violations) and DC resistance log |
| [`gps_vco_ind/teg_l9_os/em/`](gps_vco_ind/teg_l9_os/em/) | EM results of L9 cut out at the de-embedding reference plane: `.s2p`, π-model SPICE, plots and JSON, 2 µm and 1 µm meshes, plus the run scripts |
| [`gps_vco_ind/gds/gps_vco_ind.gds`](gps_vco_ind/gds/gps_vco_ind.gds) | The inductor alone (no TEG), with metadata and DRC reports |
| [`gps_vco_ind/em/`](gps_vco_ind/em/) | EM results of the inductor alone (11 kÅ and 30 kÅ top metal, 2-port and 3-port with centre tap) |
| [`gps_vco_ind/vco_check_results.json`](gps_vco_ind/vco_check_results.json), [`vco_pvt_metal_audit.json`](gps_vco_ind/vco_pvt_metal_audit.json), [`alpha_sweep_gps_vco_ind.json`](gps_vco_ind/alpha_sweep_gps_vco_ind.json) | Results of the VCO circuit checks with this inductor |
| [`gps_vco_ind/scripts/`](gps_vco_ind/scripts/) | Generation of the TEG (`gen_teg_l9_os.py`), EM cut-out (`crop_teg_l9_os.py`), net extraction (`net_extract.py`), DC resistance solver (`rdc.py`, `rdc_teg_l9_os.py`), VCO checks (`vco_check.py`, `alpha_sweep.py`, `vco_pvt_metal_audit.py`), plots |
| [`gen_inductor.py`](gen_inductor.py) | Parametric spiral inductor generator (octagonal / square, symmetric differential with centre tap or single-ended, Metal5 with optional Metal4 / Metal3 shunt, guard ring, dummy-fill blockage) |
| [`gen_teg.py`](gen_teg.py), [`gen_teg_7pad.py`](gen_teg_7pad.py) | TEG generators (7-pad row, 80 µm pads, 100 µm pitch) used by `gen_teg_l9_os.py` |
| [`sim_openems.py`](sim_openems.py), [`run_teg_em.py`](run_teg_em.py) | 3D FDTD EM simulation with OpenEMS / CSXCAD (2-port / 3-port, S-parameters and π-model extraction) |
| [`deembed_teg.py`](deembed_teg.py) | Open-Short de-embedding of measured `.s2p` files and extraction of L, R, Q |
| [`drc_check.py`](drc_check.py) | Runs the official KLayout DRC (5LM 11K and 30K, including `MSLOT.1`) |

The copy used in the chip build is [`../chip_top/ip/teg7p_L9_open_short_gr_open/`](../chip_top/ip/teg7p_L9_open_short_gr_open/). It is the same layout plus one LVS-only marker: a 14 × 2 µm `Metal4_Res` (110/14) on the Metal4 underpass, so that LVS sees `L9_P1` and `L9_P2` as two nets. The marker is not a mask layer.

## 2. Structure of the TEG

| Pad | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| Use | VSS | L9_P1 | L9_P2 | OPEN_P1 | OPEN_P2 | SHORT_P1 | SHORT_P2 |

- **Pad row:** 80 µm square Metal5 pads, 74 µm opening, 100 µm pitch, measured with a 7-pin probe. Ground is pad 0. The three structures (L9, Open, Short) are measured one after the other as 2-port differential devices.
- **Feed lines:** identical Metal4 lines for all three, from the pads to the reference plane (68 µm above the pad centre), symmetric inside each pair.
- **L9:** the inductor `gps_vco_ind` with its open Metal1 to Metal5 guard ring. The centre tap is only a short stub (left open; not needed for a differential 2-port measurement).
- **Open:** the feed lines end at the reference plane.
- **Short:** P1 and P2 are joined at the reference plane on Metal4 and dropped to the ground bus with Via4 and a 28 µm Metal5 strap. The return path is common to P1 and P2, so it cancels in the differential impedance. **Evaluate the differential impedance (P1 − P2).**
- **Labels:** `L9`, `OP` and `SH` written in Metal5.
- **On this die**, only the L9 pair (pads 0, 1, 2) is bonded to chip pads (#59, #60, #61). The Open and Short structures are on the die for probing.

Why this form: only one 7-pad TEG fits. Using measured Open / Short structures (instead of correcting with EM) keeps the check independent of the EM simulation.

## 3. The inductor `gps_vco_ind` (L9)

| Item | Value |
|---|---|
| Shape | Octagonal, symmetric differential with centre tap, 3 turns |
| Width / spacing | W 14 µm, S 3 µm |
| Inner / outer diameter | 160 µm / 256 µm |
| Metal | Metal5 coil with Metal4 + Metal3 shunted underneath (cut only at the crossover strip). In the 11 kÅ (1.0 µm) Metal5 of wafer.space this halves the sheet resistance (40 → 20.6 mΩ/□) and raises Q by about 29 % with the same L |
| Guard | Open (not closed) Metal1 to Metal5 guard ring, 40 µm gap, 5 µm wide |
| Dummy fill | Blocked over the coil, guard and feeds (`Metal1_BLK` to `Metal5_BLK`, `IND_MK`) |

Choice of size: the VCO has a fixed differential tank capacitance of about 330 fF; to keep ≥ 500 fF for tuning, L ≤ 3.1 nH. Among the candidates compared by EM (3 µm mesh), the 3-turn W14 coil with the M4 + M3 shunt gave the highest Q (7.78) and Rp (453 Ω) at L 2.90 nH with 554 fF left for tuning.

## 4. Verification of the layout

| Check | Result |
|---|---|
| KLayout DRC (5LM 11K and 30K) | 0 / 0 |
| Connectivity (KLayout LayoutToNetlist) | Nets: `L9_P1,L9_P2` (through the coil), `OPEN_P1`, `OPEN_P2` (each alone), `SHORT_P1,SHORT_P2,VSS` (through the short). As intended |
| Feed lines | Below the reference plane, Metal4 / Via4 / pad opening are identical for the three structures (XOR 0, apart from the label text); each pair is mirror-symmetric (XOR 0) |
| DC resistance between pads (11 kÅ) | L9_P1–L9_P2 **5.928 Ω**, SHORT_P1–SHORT_P2 **1.217 Ω**. The difference, 4.71 Ω, matches the coil alone (4.733 Ω), so the Short correction holds at DC (30 kÅ: 3.710 / 1.206 Ω) |
| On the die | The three pads connect to the TEG through planar Metal5 straps without vias; `ind_vss_PAD` (guard ring) is a net of its own, separate from the chip VSS. Magic DRC of the cell alone reports 6,206 CO.1 / V1.1 errors; they are slivers (0.005 µm wide) created where the guard-ring contact and Via1 arrays of different pitch touch, a known Magic artefact. Every cut has the correct size and the official KLayout DRC reports 0 |

## 5. EM simulation and predicted values

OpenEMS 3D FDTD, substrate 10 S/m, 11 kÅ top metal, L9 cut out at the reference plane (what an ideal Open-Short de-embedding would leave). The run was repeated with a 1 µm mesh at two mesh origins to remove the ±4 % spread of the 2 µm mesh.

| @ 3.128 GHz (differential) | 1 µm mesh, origin A | 1 µm mesh, origin B | 2 µm mesh (B) | inductor alone, 2 µm |
|---|---:|---:|---:|---:|
| L | 2.841 nH | 2.847 nH | 2.867 nH | 2.896 nH |
| R | 7.31 Ω | 7.33 Ω | 7.40 Ω | 7.49 Ω |
| Q | 7.64 | 7.63 | 7.62 | 7.60 |
| Rp = QωL | 427 Ω | 427 Ω | 429 Ω | 440 Ω |
| Q peak | 8.33 @ 4.40 GHz | 8.30 @ 4.40 GHz | 8.25 @ 4.32 GHz | 8.09 @ 4.15 GHz |
| SRF (differential) | 11.4 GHz | 11.4 GHz | 11.0 GHz | 10.3 GHz |

![EM result, 1 um mesh](gps_vco_ind/teg_l9_os/em/teg_l9os_L9_refplane_align_11k_2port_1um_em.png)

**Values to compare with the measurement** (11 kÅ, TT, 25 °C, differential after Open-Short de-embedding):

| Frequency | L | R | Q | Rp |
|---|---:|---:|---:|---:|
| 0.5 GHz | 2.68 nH | | | |
| 1.6 GHz | 2.71 nH | 5.4 Ω | 5.0 | 138 Ω |
| 3.128 GHz | 2.84 nH | 7.3 Ω | 7.6 | 427 Ω |
| SRF / Q peak | 11.4 GHz | | 8.3 @ 4.4 GHz | |

- Simulation error (mesh) is about ±0.5 % in L and ±1 % in Q. Most of the difference from the measurement should come from the process: metal sheet resistance varies by ±13 to 23 % (Q changes by 10 to 20 %), and substrate resistivity and oxide thickness move the SRF and the high-frequency Q.
- L hardly depends on the metal resistance, so **whether the measured L at 0.5 to 1.6 GHz is within ±3 % of the prediction is the clearest "as designed" test.**
- A DC probe measurement P1–P2 checks the metal sheet resistance (prediction 5.93 Ω for L9 and 1.22 Ω for the Short).

Other EM checks of the inductor alone: passive (σmax(S) 0.993) and reciprocal (|S12 − S21| ≤ 6e-5); left / right halves seen from the centre tap differ by 0.24 % in L at 3.128 GHz (I/Q phase error contribution ≈ 0.01° after ÷2).

## 6. The inductor in the VCO (simulation, GF180MCU 3.3 V models)

Complementary cross-coupled LC-VCO with the π-model of this inductor (`gps_vco_ind/scripts/vco_check.py`):
- Tail current 3.5 mA with Wn / Wp = 64 / 196 µm gives the lowest HD2 (−43.7 dBc at 3.0 mA) and a start-up margin α = 3.42 at TT.
- With the metal-resistance corners and temperature coefficient included, the worst-case start-up margin is α = 1.51 (SS, 125 °C) and the highest device voltage is 3.57 V (FF, −40 °C; limit 3.63 V).

## 7. How to measure

1. DC: P1–P2 resistance of L9 and of the Short (sheet-resistance check).
2. RF: 2-port S-parameters of L9, Open and Short with the same probe and calibration, ground on pad 0.
3. De-embed with [`deembed_teg.py`](deembed_teg.py) (Koolen Open-Short) and extract the differential L, R, Q and SRF; compare with the table in section 5.
