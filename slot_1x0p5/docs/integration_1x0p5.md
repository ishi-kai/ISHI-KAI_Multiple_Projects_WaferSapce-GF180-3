# Integration of the `1x0p5` variant (`G803ISHI`)

This document records how the five designs of the `0p5x1` die ([`../../docs/integration.md`](../../docs/integration.md)) were moved to the landscape slot `1x0p5` (3932 × 2531 µm). The designs themselves are unchanged; only the floorplan, the pad ring and the top-level connections are new. Results: [`../README.md`](../README.md).

## 1. Frame and pads

| Side | Pads | Pitch | COB ground positions | COB supply positions (cut off) |
|---|---|---|---|---|
| South (west → east) | 24 | 129 µm | S5, S19 | S6, S20 |
| East (south → north) | 12 | 141 µm | E1, E11 | E2, E12 |
| North (west → east) | 24 | 129 µm | N5, N19 | N6, N20 |
| West (south → north) | 12 | 141 µm | W1, W11 | W2, W12 |

The COB positions were taken from the order of the supply pads in the template's `slot_1x0p5.yaml` (for `0p5x1` this order was checked against the COB board wiring).

64 positions are usable, 8 of them ground positions. The designs need: GPS 8 (RF block) + 18 + `VDD` 2, megabytebeat 18 + `VDD_BB` 1, NE555 6 + `VDD_555` 1, TEG 2. With the ground positions used as the grounds of the domains this fits exactly (only N23 was left, and it became another `VSS` pad). The bonding map with pad numbers (#1 to #72, counter-clockwise from the south-west corner) is [`pin_list_1x0p5.csv`](pin_list_1x0p5.csv).

## 2. Floorplan

- **The GPS analog macro has to be rotated.** It is 2098.7 µm tall and the space between the north and south pad rows of `1x0p5` is 1831 µm. It is turned by 90° so that its RF edge faces west, and its 8 RF / supply pads sit on the west positions W3 to W10.
  - W3 to W10 are 8 consecutive positions without a COB supply position. At the 141 µm pitch they still line up within ±3 µm with the macro pins `RF`, `VDDA`, `VDDV`, `VSS`, `REFIN` and `AFCOUT` (the macro was made for a 138 µm pitch).
  - The north block of the `0p5x1` die (`afe_n`) contains a cut-off COB supply position. In its place the new block carries `VCTRL`: `REFIN | AFCOUT | VDDV | VSS | VCTRL || VDDA | RF | VSS`. New cell `gf180mcu_gnss_io__afe_w`, made by [`scripts/make_iocells_1x0p5.py`](../../chip_top/scripts/make_iocells_1x0p5.py).
- megabytebeat (896 µm wide) and the TEG are stacked in the east part (about 930 µm wide). NE555 and the silicon art are in the band north of the GPS macro.
  - megabytebeat: `ua[5:0]` go to the south side, the 12 digital inputs to the east and north sides.
  - The TEG is placed `FS` so that its pads face north, and connects to N19 (TEG ground), N21 and N22.
- The GPS digital part (standard cells) is only placed in the band south of the macro (no rows within 40 µm of the macro).

## 3. Top-level connections

All analog and supply connections at the top level are drawn by the project plugin `Odb.GnssAnalogStraps`. For `1x0p5` it calls [`analog_straps_1x0p5.py`](../../chip_top/librelane/plugins/librelane_plugin_gnss/analog_straps_1x0p5.py) when the west block `afe_w_pad` exists. The module:

- deletes the PDN `VSS` Metal2 straps from the core ring to E1 (they would cross the `ua` routes under megabytebeat);
- connects the west block to the macro with straight Metal2 (`VCTRL` jogs on Metal3);
- routes the 5 GPS test pads (ATI, ATQ, VBGT, IBIAS, AMUX) on Metal3 / Metal4;
- connects the supply cells of the 5 GNSS pad-ring pieces to the core ring or the nearest `VDD` Metal4 stripe;
- builds `VDD_BB`: an east Metal5 trunk from pad #27 that taps every megabytebeat Metal5 stripe, a north Metal4 trunk for the north ring pieces, and the feeds of the south ring pieces;
- routes `ua[5:0]`, the NE555 supply / signals and the TEG ports;
- adds the top-level ports on the pad openings;
- finally compares every new shape with the existing special wiring and stops if any new shape is within 1 µm of another net.

## 4. Problems found during the work and their fixes

| Problem | Fix |
|---|---|
| OpenROAD compares the macro with the core using its unrotated size (IFP-0002) | A macro view with the rotation built in ([`scripts/make_afe_rot.py`](../../chip_top/scripts/make_afe_rot.py)). In the GDS the original cell is renamed `gnss_afe_analog_r5_fw` and placed in a wrapper cell with the original name, mirrored about 135° (equivalent to `FW`); the LEF shapes get the same transform. The SPICE view is unchanged (LVS treats the macro as a black box) |
| Magic stream-out did not find a PR boundary in the macro | A 0/0 boundary box was added to the wrapper cell |
| The `0p5x1` strap plugin uses fixed coordinates | A new module for `1x0p5` with the self-check described above |
| The self-check found 7 conflicts (IBIAS under the N5 ground straps, a GNSS supply-cell via next to the `VSS` band, `VDD_BB` supply cells and `ua[5]` crossing the GNSS ring band) | IBIAS moves to x = 955 µm just above the macro; the supply cells drop onto the nearest `VDD` Metal4 stripe with Via4; one `VDD_BB` supply pair moved one gap east; `ua[5]` runs below the ring (y = 380 µm) |
| 8 KLayout DRC and 8 XOR differences (half of the 5 nm grid) | Magic merged and re-cut two via arrays (the `ua[0]` pad and pin vias 0.5 µm apart, and an unneeded IBIAS Via2). `ua[0]` now stays on Metal2, IBIAS only has Via3, and every shape is snapped to the 5 nm grid |
| 28 Magic illegal overlaps | Straps entered the obstructions of macros and pads beyond the pin rectangles; they now stay inside the pins |
| **Review finding (v4):** the north `VDD_BB` Metal4 trunk (y = 2111 to 2126 µm) ran under the Metal5 jog of TEG port `L9_P2` (y = 2110 to 2124 µm) for 199 µm: 2,615 µm² (about 91.5 fF) of overlap on `L9_P2` against 210 µm² on `L9_P1`, which skews the de-embedding of the inductor | The two port jogs were moved below the trunk (`L9_P2` y = 2108 to 2122 µm, `L9_P1` y = 2126 to 2140 µm) and the trunk was moved to y = 2142 to 2152 µm (10 µm wide). Both ports (and the TEG ground) now cross the trunk once at a right angle: 140.0 µm² each, measured on the final layout. The whole flow and the precheck were run again |

## 5. Rebuild

From [`../../chip_top/`](../../chip_top/README.md), inside the wafer.space template's nix shell:

```bash
sh ../restore_large_files.sh                  # GDS files stored as .gz
export PDK_ROOT=$HOME/pdk PDK=gf180mcuD
# The west RF block (ip/gf180mcu_gnss_io) and the rotated GPS macro view (ip/gnss_afe_analog_r5_1x0p5) are
# already in the repository; they were made with
#   python3 scripts/make_iocells_1x0p5.py ; python3 scripts/make_afe_rot.py
# (make_iocells_1x0p5.py appends to the SPICE / Verilog views of ip/gf180mcu_gnss_io: run it only on a copy without afe_w)
make librelane SLOT=1x0p5                     # -> final_r5_1x0p5/
make sim-gl SLOT=1x0p5                        # gate-level test of the GPS digital part
python3 postprocess/check_1x0p5.py final_r5_1x0p5/gds/chip_top.gds final_r5_1x0p5/def/chip_top.def connectivity.json
python3 postprocess/art_poly_restore.py final_r5_1x0p5/gds/chip_top.gds step2_nofill.gds      # art letters back to Poly2
python3 postprocess/ndmy_tiles_1x0p5.py step2_nofill.gds chip_top_nofill.gds                 # NDMY tiles over the art
klayout -b -zz -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/scripts/fill_all.rb \
  -rd input=chip_top_nofill.gds -rd output=chip_top.gds -rd Metal2_ignore_active=true
python3 <gf180mcu-precheck>/precheck.py --input chip_top.gds --slot 1x0p5 --cob --id G803ISHI
python3 postprocess/bonding_1x0p5.py final_r5_1x0p5/def/chip_top.def pin_list_1x0p5.csv
```

`make librelane SLOT=1x0p5` skips `OpenROAD.IRDropReport` (the pad-ring pieces of the other projects look like open `VDD` nets to it) and Magic DRC (run by the precheck instead). The released die was built in LibreLane run `RUN_1x0p5_full4`.

## 6. Changes to the shared source tree

The `1x0p5` build uses the same [`chip_top/`](../../chip_top/) tree as the `0p5x1` die:

- `src/chip_top.sv`: a `SLOT_1X0P5` branch. The `0p5x1` branch is unchanged; a `MPROJ` define selects the common multi-project ports for both slots. The preprocessed RTL for `SLOT_0P5X1` is identical to the one used for the `0p5x1` release.
- `src/slot_defines.svh`: the `SLOT_1X0P5` pad counts.
- New: `librelane/slots/slot_1x0p5.yaml` (replaces the template file), `librelane/config_1x0p5.yaml`, `librelane/macros/macros_gnss_r5_1x0p5.yaml`.
- `librelane/pad_cfg.tcl`: the 66 µm gap of the west block and the placement of the `1x0p5` ring breaks and supply cells; both only act when `afe_w_pad` exists.
- `librelane/plugins/librelane_plugin_gnss/analog_straps.py`: calls the new `analog_straps_1x0p5.py` when `afe_w_pad` exists.
- `ip/gf180mcu_gnss_io/`: the new cell `gf180mcu_gnss_io__afe_w` (GDS, LEF, and appended to the SPICE and Verilog views); `ip/gnss_afe_analog_r5_1x0p5/`: the rotated macro view.
- New scripts: `scripts/make_iocells_1x0p5.py`, `scripts/make_afe_rot.py`, `postprocess/ndmy_tiles_1x0p5.py`, `postprocess/check_1x0p5.py`, `postprocess/bonding_1x0p5.py`.
- `Makefile`: the `SLOT=1x0p5` options.

The `0p5x1` die was not rebuilt from the merged tree.
