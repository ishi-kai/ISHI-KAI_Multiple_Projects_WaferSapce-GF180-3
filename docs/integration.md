# Integration of the ISHI-KAI MPW die (`G803ISHI`)

This document describes how the five designs were put on one wafer.space `0p5x1` die, and how the result was checked. The short version is in the [top README](../README.md).

## 1. Starting point

- **Frame:** wafer.space slot `0p5x1` (1936 × 5122 µm) with the 72-pad chip-on-board (COB) frame. Every pad stays at its template position, and the pad kinds of the COB supply positions are fixed.
- **Base design:** the stand-alone GPS FrontEnd chip `rev.5c` (https://github.com/noritsuna/AI_Generated_GPSFrontEnd). It occupies the north end of the die (y ≥ 2450 µm) and had left the south part empty for other designs.
- **Build flow:** LibreLane through the wafer.space project template (`gf180mcu-project-template`), PDK `gf180mcuD` (open_pdks, commit `354ca965`), standard cells `gf180mcu_fd_sc_mcu7t5v0`, pads `gf180mcu_fd_io`. The source of the build is [`../chip_top/`](../chip_top/).

## 2. Tasks

| # | Task | Result |
|---|---|---|
| 1 | Put **megabytebeat** (release `ishikai-run3-rc5`) in the south. Use the south pads first, then west / east. Give it an isolated supply using the frame's isolation cells (`fill10_noVDD`) and supply cells (`fill10_supplyVDD`, `fill10_supplyDVDD`). Take VSS from the south-west common VSS pads and feed their pad-ring VDD from the megabytebeat supply | Done. `VDD_BB` from pad #72; VSS pads #4 and #69; analog `ua[5:0]` on the 6 south signal pads; 12 digital inputs on the south ends of the west and east sides |
| 2 | Put **NE555** above megabytebeat with the same kind of isolation; VSS from the south-east common VSS pad | Done. `VDD_555` from pad #15 (east); VSS pad #11; the six signals on east pads #16 to #21 |
| 3 | Put the **inductor TEG** in the centre with ESD-free `pad_noEMC` pads; replace one GPS VSS pad on the west side with a `pad_noEMC` for the TEG ground | Done. Pads #59 (TEG VSS, replaces a GPS VSS pad), #60, #61 |
| 4 | Put the **four silicon art** cells as close to the centre as possible; if density fails, fix with the minimum change | Done. All four at full size, centred at x = 968 µm |

## 3. Floorplan

| Block | Instance | Location (µm) / orientation | Size (µm) | Supply |
|---|---|---|---|---|
| GPS FrontEnd `rev.5c` | `i_chip_core.i_afe` | [462.6, 2553.91] `FN` | 1013.9 × 2098.7 | `VDDA`, `VDDV`, `VDD` (GNSS digital), common `VSS` |
| megabytebeat | `i_megabytebeat` | [520.0, 460.0] `N` | 896.00 × 760.48 | `VDD_BB`, common `VSS` |
| NE555 | `i_ne555` | [1340.0, 1340.0] `N` | 120.30 × 204.45 | `VDD_555`, common `VSS` |
| Inductor TEG | `i_ind_teg` | [450.0, 1650.0] `R270` | 696.0 × 541.3 | own ground `ind_vss_PAD` |
| Silicon art | `PROPPY`, `MA_KYUNGTAE`, `NORITSUNA`, `ISHI` | lower-left (930.96, 1280.00), (904.50, 1312.20), (916.52, 1344.40), (801.50, 1383.60) | see [silicon_art](../silicon_art/README.md) | none |

![floorplan](../images/chip_floorplan.png)

## 4. Supply domains

The pad ring is cut into sections with `fill10_noVDD` (it breaks the pad-ring VDD / DVDD rails, VSS stays common). Every section that has no supply pad of its own gets one `fill10_supplyVDD` + `fill10_supplyDVDD` pair, which feeds the pad-ring rails of that section from the core supply of its domain.

| Domain | Pad-ring sections | Fed from |
|---|---|---|
| `VDD_BB` (megabytebeat, 5 V) | West #62 to #72, south #1 to #8 (except the cut-off COB VDD pad #5), east #9, #10, #13, #14 | Pad #72, plus a `VDD_VSS_CON` via array and a 15 µm Metal5 strap from the #72 pad edge into the megabytebeat supply |
| `VDD_555` (NE555, 3.3 V) | East #11 and #15 to #21 | Pad #15, plus `VDD_VSS_CON` and a 15 µm Metal5 strap into the east `VDD_555` trunk |
| GPS `VDD` (3.3 V) | West #45 to #57, east #22 to #36, north | GPS pads (unchanged from `rev.5c`); the GPS VSS pad #22 is separated from `VDD_555` at y = 2430.5 µm |
| `VDDA`, `VDDV` (GPS analog, 3.3 V) | Inside the north `afe_n` pad block | Unchanged from `rev.5c` |
| TEG | #59 to #61 (`pad_noEMC`, no ring connection of their own) | – |
| Cut off | The 8 COB VDD positions (`vddx`) | Isolated on both sides; connected to nothing |

`VSS` / `DVSS` is one net around the whole ring (common ground). The TEG ground `ind_vss_PAD` is separate from it.

## 5. Changes after LibreLane

LibreLane builds the die from [`../chip_top/`](../chip_top/). These steps follow it ([`../chip_top/postprocess/`](../chip_top/postprocess/)):

1. **`VDD_VSS_CON` × 2 and two Metal5 straps** next to pads #72 and #15 (`reapply_postedit.py`). They widen the `VDD_BB` and `VDD_555` connection from the pad to the core. They are not seen by LVS, so they were checked by extracting the real Metal1 to Metal5 shapes (no short, correct nets).
2. **Silicon art on Poly2** (`art_poly_restore.py`): the letters are kept on Poly2 as drawn (an earlier attempt had moved them to Metal3 to avoid a dummy-fill rule).
3. **Five `NDMY` tiles** over the art (`ndmy_tiles.py`), which exempt the art area from the empty-area rule `DCF.1a` while meeting the NDMY rules `DE.3` (≥ 15,000 µm² polygons need every edge ≤ 80 µm) and `DE.4` (≥ 20 µm spacing).
4. **Dummy fill** with the PDK's `fill_all.rb`.

The resulting GDS is [`../gds/chip_top.gds.gz`](../gds/) (SHA-256 `0de07fa6…` after decompression). The precheck then adds the project ID (`G803ISHI`) and writes the submission OASIS [`../gds/chip_top.oas`](../gds/chip_top.oas).

## 6. Fix made during the final review

The megabytebeat author's hand-off (rev3, item INT-P1-3) asks for all 12 digital inputs to have a pull-down from the megabytebeat domain. In the first integration, `clk` (#71) and `rst_n` (#70) had `PU = PD = vss_lo_s` (no pull). `chip_top.sv` was changed to `.PD(bb_vdd_hi)` for these two pads and the whole flow was run again (LibreLane run `RUN_pullfix_20261214`). The netlist difference is only these two PD connections; LVS, DRC, antenna, density and timing are unchanged.

Not changed (decided by the integrator): the east-side order of `adc_en`, `needle_en`, `track_up`, `track_down` is the reverse of the order in the megabytebeat hand-off notes; the order on the die is the one in [`pin_list.csv`](pin_list.csv).

## 7. Verification

### 7.1 Sign-off tools

| Check | Tool | Result |
|---|---|---|
| Official precheck, 17 stages | `gf180mcu-precheck` 1.8.3, `--slot 0p5x1 --cob --id G803ISHI`, `RUN_2026-12-15_00-14-20` | **17 / 17 passed** |
| KLayout DRC | precheck, PDK `354ca965` | 0 |
| Density | precheck and LibreLane | 0 |
| Antenna | precheck and LibreLane | 0 |
| Zero-area polygons | precheck | 0 |
| LVS (whole die) | Netgen (LibreLane) | Circuits match uniquely |
| XOR | LibreLane | 0 differences |
| STA (all corners) | OpenSTA (LibreLane) | setup worst slack +0.875 ns, hold +0.457 ns, 0 violations. megabytebeat, NE555 and the TEG are black boxes here |
| Gate-level simulation | cocotb + Icarus (`chip_top/cocotb/gnss_spi_r5_tb.py`) | PASS: SPI, bandwidth trim, AGC and VCO band selection of the GPS digital part |

The logs are in [`../signoff/`](../signoff/) and [`../precheck_log/`](../precheck_log/).

### 7.2 Independent checks of the integration

Connectivity was extracted from the real layout shapes with KLayout (Metal1 to Metal5, Via1 to Via4) and compared with the intent and with the verified `rev.5c` chip.

| Check | Result |
|---|---|
| Shorts between supplies | None among `VDD`, `VDD_BB`, `VDD_555`, `VDDA`, `VDDV`, `VSS`, `ind_vss_PAD`. All 8 COB VDD pads are cut off on both sides |
| megabytebeat | Embedded cell XOR 0 against the release; 12 inputs straight from pad `Y`, no buffer; `ua[0..5]` direct, about 10 Ω each; all inputs pulled down from `VDD_BB` |
| NE555 | Cell identical to the author's GDS (only the outline layer added by LibreLane); `reset`, `out`, `trig`, `disch`, `thresh`, `ctrl` straight to east pads #16 to #21; supply `VDD_555` |
| Inductor TEG | Ground is its own net; `L9_P1` / `L9_P2` connect to pads #60 / #61 |
| Silicon art | XOR 0 against the original GDS on all layers |
| GPS FrontEnd | Analog macro identical to the `rev.5c` release on all layers; the 154 standard cells placed in the south belong to the GPS digital part and touch no megabytebeat net |
| Magic DRC of each new cell alone (PDK `354ca965`) | Art, `VDD_VSS_CON`, megabytebeat: 0. NE555: 6 (see below). Inductor TEG: 6,206 (see below) |

### 7.3 Known limitations

- **Magic DRC of the whole die cannot run.** Magic 8.3.706 (the version in the precheck environment) and 8.3.709 both crash (segmentation fault) during `drc check` on this die, even with the check limited to small areas. The precheck counts the empty report as 0. The official KLayout DRC runs to the end with 0 violations. Each new cell was therefore checked alone with Magic (table above).
- **NE555, 6 Magic errors (`PRES/LRES/HRES.7`)** at the ends of the three poly resistors. The contact is 0.24 µm from the edge of the salicide block; KLayout's rule is 0.22 µm (passes), while Magic assumes the block extends 0.1 µm beyond the resistor and wants 0.32 µm. Moving the contacts 0.08 µm outward would satisfy both.
- **Inductor TEG, 6,206 Magic errors (`CO.1` / `V1.1`)**. They are slivers (down to 0.005 µm wide) created where the guard-ring contact array (0.22 µm cuts, 1.04 µm pitch) and Via1 array (0.26 µm, 1.28 µm pitch) touch. Every cut has the correct size and KLayout reports 0; this is an artefact of how Magic merges contact arrays.
- LibreLane warnings that are tool artefacts: power-grid checks on the deliberately cut pad-ring sections, "disconnected" supply pins of `fill10_noVDD`, and max-fanout on analog pads. Four max-slew warnings remain on two GPS digital nets at the SS corner (5.2 ns vs 3 ns limit); timing is met.
