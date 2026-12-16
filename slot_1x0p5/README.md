# `1x0p5` variant of the ISHI-KAI MPW die (`G803ISHI`)

The same five designs as the main `0p5x1` die (see the [top-level README](../README.md)), re-laid out for the landscape wafer.space slot **`1x0p5`**.

| Item | Value |
|---|---|
| Slot | `1x0p5` (full width, half height): **3932 × 2531 µm** |
| Package | 72-pad chip-on-board (COB) frame (`--cob`): south / north 24 pads at a 129 µm pitch, east / west 12 pads at a 141 µm pitch; all pads at their template positions |
| Project ID | **`G803ISHI`** (the same ID as the `0p5x1` die; if this variant is submitted as a separate project, rerun the precheck with its own ID) |
| Contents | GPS FrontEnd `rev.5c`, megabytebeat (`ishikai-run3-rc5`), NE555, inductor TEG, silicon art (4 cells): no design change, same GDS as in the `0p5x1` die |
| Submission file | [`gds/chip_top.oas`](gds/chip_top.oas) (SHA-256 `d179b5619dd748cbf174b3055c360af40213e82738219d9587602c2edf62c346`) |
| Full GDS (precheck input) | [`gds/chip_top.gds.gz`](gds/) (SHA-256 of the decompressed file `374d1323b9cec4dc21adb94b912ec921059d90f86f8e6a5d383875e47b7332c1`; `sh ../restore_large_files.sh` restores and checks it) |
| Pin list | [`docs/pin_list_1x0p5.csv`](docs/pin_list_1x0p5.csv) (72 pads, numbered counter-clockwise from the south-west corner) |
| Integration report | [`docs/integration_1x0p5.md`](docs/integration_1x0p5.md) |
| Build source | [`../chip_top/`](../chip_top/README.md), built with `SLOT=1x0p5` (the same source tree builds both slots) |

| Floorplan (block outlines) | Precheck render (with project ID) |
|---|---|
| ![floorplan](images/chip_floorplan_1x0p5.png) | ![precheck render](images/chip_top_1x0p5_g803ishi_small.png) |

Full-resolution render from the precheck: [`images/chip_top_1x0p5_g803ishi.png`](images/chip_top_1x0p5_g803ishi.png) (4096 × 2636).

## Placement

| Block | Location (µm) / orientation | Size (µm) | Supply | Pads |
|---|---|---|---|---|
| GPS FrontEnd `rev.5c` (analog macro) | [469.4, 754.3], rotated 90° (`FW` built into the macro view, placed `N`) | 2098.7 × 1013.9 | `VDDA`, `VDDV`, `VDD` 3.3 V | West #63 to #70 (8-pad RF block), south #1 to #16, north #56 to #60, #47 |
| megabytebeat | [2625, 500] `N` | 896.0 × 760.5 | `VDD_BB` 5.0 V | South #17 to #24, east #25 to #35, north #37, #38, #43 to #46 |
| Inductor TEG | [2757.5, 1563.7] `FS` (pads facing north) | 696.0 × 541.3 | own ground | North #39, #40, #42 (ESD-free `pad_noEMC`) |
| NE555 | [1640, 1880] `N` | 120.3 × 204.5 | `VDD_555` 3.3 V | North #48 to #54 |
| Silicon art | ISHI [1000, 1880], PROPPY [1376.46, 1915], MA_KYUNGTAE [1350, 1947.2], NORITSUNA [1362.03, 1979.4] | up to 333 × 222 | – | – |

- The GPS analog macro is 2098.7 µm tall and does not fit between the north and south pad rows of `1x0p5` (1831 µm), so it is rotated by 90°. Its RF edge faces west, and the 8 RF / supply pads are one new pad block on the west side (`gf180mcu_gnss_io__afe_w`, built for the 141 µm pitch). The pad-to-macro distance is the same 93.4 µm as on the `0p5x1` die.
- All 72 pads are used. The 8 COB supply positions (#6, #20, #26, #36, #41, #55, #61, #71) are cut off from every domain with `fill10_noVDD` on both sides, as on the `0p5x1` die. The 8 COB ground positions (#5, #19, #25, #35, #42, #56, #62, #72) carry ground pads (#42 is the TEG ground, an ESD-free `pad_noEMC` that is separate from the digital `VSS` on the chip).

## Supply domains

| Domain | Pads | Pad-ring pieces (each fed by `fill10_supplyVDD` + `fill10_supplyDVDD`) |
|---|---|---|
| GNSS `VDD` (3.3 V) | #59, #60 | 5 pieces: west #72 to south #5, south #7 to #16, north #56 to #60, north #47 (AMUX), west #62 |
| `VDDA` / `VDDV` (3.3 V) | inside the west block | split inside the block (`VCTRL` is on the `VDDV` side) |
| `VDD_BB` (5.0 V) | #27 | 5 pieces: south #17 to #19, south #21 to east #25, east #27 to #35, north #37 to #40, north #42 to #46 |
| `VDD_555` (3.3 V) | #54 | north #48 to #54 |
| `VSS` | ground positions and others | common around the whole pad ring |
| TEG ground | #42 | separate on the chip (`ind_vss_PAD`, `pad_noEMC`) |

## Precheck and sign-off results

Official wafer.space precheck `gf180mcu-precheck` 1.8.3:

```
python3 precheck.py --input chip_top.gds --slot 1x0p5 --cob --id G803ISHI
```

Run `RUN_2026-12-16_10-35-37`: **all 17 stages passed** ("Precheck successfully completed").

| Stage | Result |
|---|---|
| Read layout, top-level check, size check, pad-mask check | Passed |
| Generate ID (`G803ISHI`), render | Done (ID text and QR code checked in the render) |
| KLayout density | 0 errors |
| KLayout zero-area polygons | 0 |
| KLayout antenna | 0 |
| Magic DRC | 9,214 (warning only; see below) |
| KLayout DRC | 0 |
| Write layout (OASIS) | Done |

Metrics: [`signoff/precheck_metrics.json`](signoff/precheck_metrics.json). Full log: [`signoff/precheck_1x0p5_g803ishi.log`](signoff/precheck_1x0p5_g803ishi.log). Per-stage reports: [`precheck_log/RUN_2026-12-16_10-35-37/`](precheck_log/RUN_2026-12-16_10-35-37/) (the large layout copies were removed).

Other sign-off results (LibreLane build of the whole die, run `RUN_1x0p5_full4`):

| Check | Result |
|---|---|
| LVS (Netgen, whole die) | Circuits match uniquely ([`signoff/lvs.netgen.rpt`](signoff/lvs.netgen.rpt)) |
| KLayout DRC, XOR (Magic vs KLayout stream-out), Magic illegal overlap, antenna, density, routing DRC | 0 |
| STA (9 corners) | Setup worst slack +1.010 ns, hold +0.358 ns, no violations, no max-slew violations ([`signoff/librelane_metrics.json`](signoff/librelane_metrics.json)) |
| Gate-level simulation of the GPS digital part | PASS ([`signoff/simgl_1x0p5.log`](signoff/simgl_1x0p5.log)) |
| Connectivity extracted from the real Metal1 to Metal5 shapes | 0 errors ([`signoff/connectivity_1x0p5.json`](signoff/connectivity_1x0p5.json)): each of the 7 supply domains is one net with no short to another, every supply pad and every pad-ring supply cell is on its intended domain, and all 35 signals and the 24 megabytebeat pull connections reach the intended pins |
| Blocks unchanged | KLayout XOR against the original GDS = 0 for the GPS macro, megabytebeat, NE555, the TEG and the 4 art cells (including the letters on `Poly2`) |
| Inductor TEG port symmetry | The supply trunk crosses `L9_P1` and `L9_P2` once each at a right angle: 140.0 µm² (about 4.9 fF) of Metal4 / Metal5 overlap on each port |

### Magic DRC (9,214, warning only)

Magic runs to the end on this die (on the `0p5x1` die it crashed). All reports are inside the hard macros or on the edge of their blockage outlines; there are none on the top-level routing, the pad ring or megabytebeat.

| Location | Count | Content |
|---|---|---|
| Inductor TEG | 8,175 | 0.005 µm slivers in the contact / Via1 rows of the guard ring (same for the cell alone) and the blockage outline edge |
| GPS macro | 660 | `MSLOT4.1` (439; the official KLayout deck gives 0) and the blockage outline edge near the LNA (221) |
| Silicon art (ISHI and the 3 small cells) | 373 | Metal1 to Metal5 spacing to the art blockage outline (no real metal there) |
| NE555 | 6 | `PRES/LRES/HRES.7` at the resistor ends (same as on the `0p5x1` die; KLayout passes) |

Full report: [`signoff/drc.magic_1x0p5.rpt`](signoff/drc.magic_1x0p5.rpt).

## Not done for this variant

- The transient simulation of the GPS front end with the parasitics of the top-level routing (done for the `0p5x1` die) was not repeated. The RF and supply paths from the pads to the macro are straight Metal2 of the same length (93.4 µm) as on the `0p5x1` die.
- The `0p5x1` die was not rebuilt from the merged source tree in [`../chip_top/`](../chip_top/). The `1x0p5` additions are behind `SLOT_1X0P5` or are only used when the west block `afe_w_pad` exists, and the preprocessed RTL for `SLOT_0P5X1` is identical to the one used for the `0p5x1` release.

## Notes for bring-up

- The pad numbers differ from the `0p5x1` die: use [`docs/pin_list_1x0p5.csv`](docs/pin_list_1x0p5.csv).
- megabytebeat (from the author's hand-off notes):
  1. Hold `rst_n` (#45) low for at least 250 ns while the 8 MHz `clk` (#46) is running, then release it.
  2. Keep every megabytebeat pin between `VSS - 0.3 V` and `VDD_BB + 0.3 V`; do not drive the inputs while `VDD_BB` (#27) is off.
  3. Buffer `ua[5]` (#17, audio DAC output) with an external op-amp (electromigration limit below 180 µA; no direct headphone drive). Drive or buffer `ua[4:0]` (#18, #21 to #24) with 100 Ω or less.
  4. Decouple `VDD_BB` (#27) to `VSS` (#19, #25, #35, #38) with 0.1 µF + 10 µF.
- NE555: `RESET` (#48) is active high; tie it to ground for normal operation.
- The letters `L9` / `OP` / `SH` of the inductor TEG are mirrored because the cell is placed `FS`; the electrical structure and the probe openings are unchanged.
