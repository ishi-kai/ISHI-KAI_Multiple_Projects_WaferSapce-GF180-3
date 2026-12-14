# Silicon art

- **Author:** MA_KYUNGTAE
- **Source:** `art/{ISHI,MA_KYUNGTAE,NORITSUNA,PROPPY}.gds` of the integration working directory (copied unchanged to [`gds/`](gds/))
- **Location on the die:** centre of the free area between the inductor TEG, NE555 and megabytebeat, all four centred on x = 968 µm. See the [chip floorplan](../images/chip_floorplan.png).

Four name plates are drawn as if they were standard cells: power rails and wiring on Metal1 / Metal2, and the letters on Poly2. They are passive, connected to nothing, and are placed at their original size.

| Cell | Size (µm) | Position on the die (lower left, µm) | Image |
|---|---|---|---|
| `PROPPY` | 74.1 × 20.2 | (930.96, 1280.00) | ![PROPPY](images/PROPPY.png) |
| `MA_KYUNGTAE` | 127.0 × 20.2 | (904.50, 1312.20) | ![MA_KYUNGTAE](images/MA_KYUNGTAE.png) |
| `NORITSUNA` | 103.0 × 20.2 | (916.52, 1344.40) | ![NORITSUNA](images/NORITSUNA.png) |
| `ISHI` | 333.0 × 222.0 | (801.50, 1383.60) | ![ISHI](images/ISHI.png) |

## Files

| Path | Content |
|---|---|
| [`gds/`](gds/) | The four original GDS files |
| [`images/`](images/) | Plots of the letters (Poly2, red), Metal1 (blue) and Metal2 (green) |
| [`../chip_top/ip/art_*`](../chip_top/ip/) | The same cells packaged as macros for the LibreLane build (GDS, LEF, blackbox Verilog, empty SPICE / LIB) |

## Layers

| Layer | GDS | Use |
|---|---|---|
| Poly2 | 30/0 | Letters |
| Metal1 | 34/0 | "Power rails" and frame |
| Metal2 | 36/0 | Horizontal straps |
| Metal1_BLK to Metal5_BLK | 34/5, 36/5, 42/5, 46/5, 81/5 | Keep dummy metal fill away so that the art stays visible |

## Integration notes

- **Density / dummy fill:** the art area is excluded from dummy-metal fill by the BLK layers, and Poly2 must not get dummy diffusion (COMP) nearby (rule `DCF.5`: dummy COMP ≥ 1.5 µm from Poly2), which left an empty area violating `DCF.1a`. The first integration moved the letters from Poly2 to Metal3 to avoid this. That was reverted: the letters are on Poly2, exactly as drawn (XOR 0 against the original GDS on all layers).
- Instead, five `NDMY` (111/5, "no dummy") tiles are placed at the chip top level over the art, which exempts the area from `DCF.1a`. NDMY has its own rules: a polygon of 15,000 µm² or more must have no edge longer than 80 µm (`DE.3`), and NDMY shapes must be at least 20 µm apart (`DE.4`). One box per art cell broke those rules (14 errors), so the area is split into one tile for the three small plates (902, 1276)–(1034, 1368) and four tiles of about 133 × 65 µm for `ISHI`, spaced exactly 20 µm. The script is [`../chip_top/postprocess/ndmy_tiles.py`](../chip_top/postprocess/ndmy_tiles.py).
- With this, the official precheck (density, DRC, antenna) passes with 0 errors, and Magic DRC of each art cell alone is 0.
