# ISHI-KAI's Multiple Projects Chip for wafer.space GF180MCU (Run 3)

We, [ISHI-KAI](https://ishi-kai.org/), are a community that promotes open-source PDKs and EDA tools.
This repository is the multi-project chip (MPW) that ISHI-KAI put together for the **[wafer.space](https://wafer.space/) GF180MCU shuttle (Run 3)**. Five designs by members of ISHI-KAI and friends share one die:

| Project | Author | Directory | Original source |
|---|---|---|---|
| [AI Generated GPS FrontEnd](GPS_FrontEnd/README.md) (GPS L1 / Galileo E1 receiver analog front end) | [noritsuna](https://github.com/noritsuna) | [`GPS_FrontEnd/`](GPS_FrontEnd/) | https://github.com/noritsuna/AI_Generated_GPSFrontEnd |
| [megabytebeat](megabytebeat/README.md) (mixed-signal bytebeat synthesizer) | [proppy](https://github.com/proppy) | [`megabytebeat/`](megabytebeat/) | https://github.com/proppy/ttgf-megabytebeat/releases/tag/ishikai-run3-rc5 |
| [NE555](NE555/README.md) (NE555-compatible timer, full custom) | MA_KYUNGTAE | [`NE555/`](NE555/) | this repository |
| [Inductor TEG](inductor/README.md) (spiral inductor with Open / Short de-embedding structures) | [noritsuna](https://github.com/noritsuna) | [`inductor/`](inductor/) | this repository (tools from the GPS FrontEnd repository) |
| [Silicon art](silicon_art/README.md) (PROPPY, MA_KYUNGTAE, NORITSUNA, ISHI) | MA_KYUNGTAE | [`silicon_art/`](silicon_art/) | this repository |

All design files are released under the Apache License 2.0 ([LICENSE](LICENSE)). For open-source publication scope and export-control information (including the civilian RF-only scope of the GPS FrontEnd macro), see [EXPORT_CONTROL_NOTICE.md](EXPORT_CONTROL_NOTICE.md).

## Chip overview

| Item | Value |
|---|---|
| Shuttle | wafer.space GF180MCU, Run 3 |
| Process / PDK | GlobalFoundries 180 nm MCU (`gf180mcuD`, open_pdks commit `354ca965`), 5 metal layers |
| Slot | `0p5x1` (half width, full height): **1936 × 5122 µm** |
| Package | 72-pad chip-on-board (COB) frame (`--cob`); all pads at their template positions |
| Project ID | **`G803ISHI`** (written by the precheck as text and QR code in the lower-left corner) |
| Submission file | [`gds/chip_top.oas`](gds/chip_top.oas) (SHA-256 `cfc2f9c5d9bbc7156fa49d014c57c5924431ead906cbe39dd2a48a754c30f228`) |
| Full GDS (precheck input) | [`gds/chip_top.gds.gz`](gds/) (SHA-256 of the decompressed file `0de07fa64476e826ba84414fbec2e1e746cb463f9233b2551b3fca7454152e4a`) |
| Pin list | [`docs/pin_list.csv`](docs/pin_list.csv) |
| Tools | LibreLane (wafer.space `gf180mcu-project-template`), KLayout, Magic, Netgen, xschem, ngspice, OpenEMS, `gf180mcu-precheck` 1.8.3 |

| Floorplan (block outlines) | Precheck render (with project ID) |
|---|---|
| ![floorplan](images/chip_floorplan.png) | ![precheck render](images/chip_top_g803ishi_small.png) |

Full-resolution render from the precheck: [`images/chip_top_g803ishi.png`](images/chip_top_g803ishi.png) (4096 × 10836).

| Block | Location (µm) / orientation | Size (µm) | Supply | Pads |
|---|---|---|---|---|
| GPS FrontEnd `rev.5c` | [462.6, 2553.91] `FN` | 1013.9 × 2098.7 | `VDDA`, `VDDV`, `VDD` 3.3 V | North, and #22 to #58 on east / west |
| megabytebeat | [520.0, 460.0] `N` | 896.0 × 760.5 | `VDD_BB` 5.0 V | South #1 to #8, west #62 to #72, east #9, #10, #13, #14 |
| NE555 | [1340.0, 1340.0] `N` | 120.3 × 204.5 | `VDD_555` 3.3 V | East #11, #15 to #21 |
| Inductor TEG | [450.0, 1650.0] `R270` | 541.3 × 696.0 on the die | own ground | West #59 to #61 (ESD-free) |
| Silicon art | centred at x = 968 | up to 333 × 222 | – | – |

All supply domains are isolated from each other in the pad ring; `VSS` is common (the TEG has its own ground). See [`docs/integration.md`](docs/integration.md).

## Precheck and sign-off results

Official wafer.space precheck `gf180mcu-precheck` 1.8.3:

```
python3 precheck.py --input chip_top.gds --slot 0p5x1 --cob --id G803ISHI
```

Run `RUN_2026-12-15_00-14-20`: **all 17 stages passed**.

| Stage | Result |
|---|---|
| Read layout, top-level check, size check, pad-mask check | Passed |
| Generate ID (`G803ISHI`), render | Done |
| KLayout density | 0 errors |
| KLayout zero-area polygons | 0 |
| KLayout antenna | 0 |
| Magic DRC | 0 reported (see the note below) |
| KLayout DRC | 0 |
| Write layout (OASIS) | Done |

Metrics: [`signoff/precheck_metrics.json`](signoff/precheck_metrics.json). The full precheck log is [`signoff/precheck_g803ishi.log`](signoff/precheck_g803ishi.log), and the per-stage reports are in [`precheck_log/RUN_2026-12-15_00-14-20/`](precheck_log/RUN_2026-12-15_00-14-20/) (the large layout copies were removed).

Other sign-off results (LibreLane build of the whole die):

| Check | Result |
|---|---|
| LVS (Netgen, whole die) | Circuits match uniquely ([`signoff/lvs.netgen.rpt`](signoff/lvs.netgen.rpt)) |
| XOR (Magic vs KLayout stream-out) | 0 differences |
| STA (all corners) | Setup worst slack +0.875 ns, hold +0.457 ns, no violations ([`signoff/librelane_metrics.json`](signoff/librelane_metrics.json)) |
| Gate-level simulation of the GPS digital part | PASS ([`signoff/simgl_pullfix_g803ishi.log`](signoff/simgl_pullfix_g803ishi.log)) |
| Connectivity of all supply domains (extracted from the real Metal1 to Metal5 shapes) | No short between any two supplies; every block on its intended pads and supplies |

**Note on Magic DRC.** Magic (8.3.706 in the precheck environment, and 8.3.709) crashes with a segmentation fault while checking this die, and the precheck counts the empty report as 0. The official KLayout DRC deck runs to completion with 0 violations. The new cells were checked with Magic one by one: the silicon art, megabytebeat and the supply connector cells give 0; NE555 and the inductor TEG give known false or Magic-specific reports that KLayout accepts (details in [`docs/integration.md`](docs/integration.md), section 7.3).

## What was done to integrate the designs

The die started from the stand-alone GPS FrontEnd chip (`rev.5c`), which occupied the north end of the `0p5x1` slot and left the south part free. The other designs were added in the free area with the same LibreLane flow:

1. **megabytebeat** was placed in the south. Its analog pins use the 6 south signal pads, and its 12 digital inputs use the south ends of the west and east sides. It runs from its own 5 V supply `VDD_BB`: the pad ring is cut with isolation cells (`fill10_noVDD`) and fed by supply cells (`fill10_supplyVDD` + `fill10_supplyDVDD`). The south-west common VSS pads take their pad-ring supply from `VDD_BB`. All input pads are pulled down from the megabytebeat domain (constant outputs of the macro itself), so no GPS-domain cell touches a megabytebeat net.
2. **NE555** was placed above megabytebeat with the same kind of isolated supply (`VDD_555`, from east pad #15) and the south-east common VSS pad.
3. **The inductor TEG** was placed in the middle of the west side. One GPS VSS pad (#59) was replaced by an ESD-free pad (`pad_noEMC`) for the TEG ground, and two more ESD-free pads carry the inductor ports.
4. **The four silicon art** cells were placed in the centre at full size. To keep the letters on Poly2 and still meet the dummy-fill rules, the art area is covered by five `NDMY` tiles sized to meet the NDMY rules.
5. Wide connections from the new supply pads (#72, #15) to the blocks were added after LibreLane (via-stack cells `VDD_VSS_CON` and Metal5 straps), then the dummy fill was regenerated and the precheck was run.
6. A final review against each author's documents led to one fix: the `clk` and `rst_n` pads of megabytebeat got the pull-down requested in the author's hand-off notes, and the whole flow was run again.
7. The connectivity of every supply domain and every block was checked from the real layout shapes, independently of LVS (which treats the macros as black boxes).

Details, including the supply-domain table and the known limitations: [`docs/integration.md`](docs/integration.md). Build source: [`chip_top/`](chip_top/README.md).

## Repository layout

| Path | Content |
|---|---|
| [`gds/`](gds/) | Submission OASIS and full GDS (gzip) |
| [`images/`](images/) | Floorplan and precheck render |
| [`docs/`](docs/) | [Integration report](docs/integration.md), [pin list](docs/pin_list.csv) |
| [`signoff/`](signoff/) | Precheck log and metrics, LibreLane metrics, LVS report, gate-level simulation log |
| [`precheck_log/`](precheck_log/) | Per-stage reports of the precheck run |
| [`chip_top/`](chip_top/) | LibreLane source of the die (RTL, configuration, hard macros, post-processing scripts) |
| [`GPS_FrontEnd/`](GPS_FrontEnd/), [`megabytebeat/`](megabytebeat/), [`NE555/`](NE555/), [`inductor/`](inductor/), [`silicon_art/`](silicon_art/) | One directory per project: design files, schematics, simulation, layout and documentation |

### Large files

GitHub limits files to 100 MB, so the three GDS files over 50 MB are stored gzip-compressed:

- `gds/chip_top.gds.gz` (162 MB → 27 MB)
- `GPS_FrontEnd/macro/gnss_afe_analog_r5.gds.gz` (55 MB → 9 MB)
- `chip_top/ip/gnss_afe_analog_r5_0p5x1/gds/gnss_afe_analog_r5.gds.gz` (same file, used by the build)

Restore them and check them against the original SHA-256 with:

```bash
sh restore_large_files.sh
```

## Manufacturing shuttle

This chip is submitted to the wafer.space GF180MCU Run 3 shuttle. Previous ISHI-KAI chips on wafer.space:

- Run 1: https://github.com/ishi-kai/ISHI-KAI_Multiple_Projects_WaferSapce-GF180-1
- Run 2: https://github.com/ishi-kai/ISHI-KAI_Multiple_Projects_WaferSapce-GF180-2
