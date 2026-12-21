# chip_top: LibreLane source of the MPW die

This directory holds everything needed to rebuild the die `chip_top` with LibreLane (wafer.space project template flow). How the designs were integrated is described in [`../docs/integration.md`](../docs/integration.md).

## Contents

| Path | Content |
|---|---|
| [`src/chip_top.sv`](src/chip_top.sv) | Top level: pad ring (72 pads), supply isolation and supply cells, instances of all macros, pull settings of the megabytebeat pads |
| [`src/chip_core.sv`](src/chip_core.sv) | GPS FrontEnd digital part (SPI, AGC, VCO band selection) |
| [`src/gnss_afe_analog_r5.v`](src/gnss_afe_analog_r5.v) | Blackbox of the GPS analog macro |
| [`librelane/config.yaml`](librelane/config.yaml), [`config_0p5x1.yaml`](librelane/config_0p5x1.yaml), [`slots/slot_0p5x1.yaml`](librelane/slots/slot_0p5x1.yaml) | LibreLane configuration |
| [`librelane/macros/macros_gnss_r5_0p5x1.yaml`](librelane/macros/macros_gnss_r5_0p5x1.yaml) | Placement and views of every hard macro (GPS, megabytebeat, NE555, TEG, art, wafer.space ID cells) |
| [`librelane/pad_cfg.tcl`](librelane/pad_cfg.tcl), [`scripts/padring.py`](scripts/padring.py), [`scripts/make_iocells_r5.py`](scripts/make_iocells_r5.py) | Pad ring |
| [`librelane/plugins/librelane_plugin_gnss/`](librelane/plugins/librelane_plugin_gnss/) | Project plugin that draws the analog pad straps (put it on `PYTHONPATH`; the Makefile does this) |
| [`ip/`](ip/) | Hard macros used by the build: GDS / LEF / blackbox / SPICE of each block and the custom pad cells (`gf180mcu_gnss_io`: `fill10_noVDD`, `fill10_supplyVDD`, `fill10_supplyDVDD`, `pad_noEMC`, …) |
| [`cocotb/`](cocotb/) | RTL and gate-level test of the GPS digital part (`make sim`, `make sim-gl`) |
| [`postprocess/`](postprocess/) | Steps applied to the LibreLane GDS before the precheck |

The GPS analog macro GDS is compressed (`ip/gnss_afe_analog_r5_0p5x1/gds/gnss_afe_analog_r5.gds.gz`); run `../restore_large_files.sh` first.

## Rebuild

Environment: the wafer.space template's nix shell (LibreLane), PDK `gf180mcuD` commit `354ca965b3ea7bc881dc849e27f00d1e1d7a2376` (the Makefile can fetch it with `ciel`), `gf180mcu-precheck` 1.8.3.

```bash
export PDK_ROOT=$HOME/pdk PDK=gf180mcuD
make librelane          # -> final_r5_0p5x1/  (LVS, KLayout DRC, antenna, density are checked inside the flow)
make sim-gl             # gate-level test of the GPS digital part
```

The release was built with Magic DRC skipped inside LibreLane (`--skip Magic.DRC --skip Checker.MagicDRC`), because Magic crashes on the full die (see the integration document).

Post-processing (in this order), then fill and precheck:

```bash
# 1. VDD_VSS_CON x2 and two Metal5 straps next to pads #72 / #15.
#    "edits.gds" is a GDS that contains them, e.g. the released ../gds/chip_top.gds; "ref.gds" is the plain LibreLane GDS it was made from.
python3 postprocess/reapply_postedit.py final_r5_0p5x1/gds/chip_top.gds edits.gds ref.gds step1.gds
# 2. Silicon art letters back to Poly2 (the copies in ip/art_* carry them on Metal3), strip the dummy fill
python3 postprocess/art_poly_restore.py step1.gds step2_nofill.gds
# 3. NDMY tiles over the art (DCF.1a exemption that meets DE.3 / DE.4)
python3 postprocess/ndmy_tiles.py step2_nofill.gds step3_nofill.gds
# 4. Dummy fill with the PDK script
klayout -b -zz -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/scripts/fill_all.rb -rd input=step3_nofill.gds -rd output=chip_top.gds -rd Metal2_ignore_active=true
# 5. Official precheck (adds the project ID and writes the submission OASIS)
python3 <gf180mcu-precheck>/precheck.py --input chip_top.gds --slot 0p5x1 --cob --id G803ISHI
```

The location of `fill_all.rb` is the one of PDK `354ca965` (older PDKs keep it under `drc/filler_generation/`). The released result is `../gds/chip_top.gds.gz` (SHA-256 `0de07fa6…`) and `../gds/chip_top.oas`.
