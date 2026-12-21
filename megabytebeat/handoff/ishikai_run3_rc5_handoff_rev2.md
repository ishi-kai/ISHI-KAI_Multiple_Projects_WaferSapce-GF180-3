# ISHI-KAI Run 3 — `megabytebeat_macro` (`ishikai-run3-rc5`) Integration Handoff (rev2 — Post-Audit Corrected)

> [!IMPORTANT]
> **What changed in rev2 (adversarial audit fixes — zero macro silicon rebuild required):**
> 1. **`INT-P0-1` (M5 + Legacy `Via4` Short Prevention):** Replaced non-functional `PDN_MACRO_CONNECTIONS` with the exact KLayout-verified (`0` overlaps) M5 strap & **864 legacy `Via4`** cleanup coordinates in **§3.1**.
> 2. **`INT-P0-2` (Cross-Domain Buffer Prevention):** Added `RSZ_DONT_TOUCH_RX: ".*bb_.*|.*megabytebeat.*"` (+ `Odb.DisconnectBbVdd`) in **§3.2** and `set_dont_touch` in **§4** so `RepairDesign` never inserts GNSS-`VDD` buffers onto `VDD_BB` nets.
> 3. **`INT-P1-1..4` (`chip_top` SDC, `M2` Taper, Pad Pulls & LVS):** Added `u_megabytebeat/rst_n` & `ena` + `set_clock_groups -asynchronous` to `chip_top.sdc`, `0.56 µm` tapered `Metal2` south analog stubs, explicit `PD=bb_vdd_hi_s` pulls on `bb_rst_n_PAD` & `bb_clk_PAD`, and SPICE LVS paths.
> 4. **`ANA-P1-7..10` (Bring-Up & Carrier PCB):** Added mandatory `ua[5]` Audio DAC op-amp buffer warning (`R_out ≈ 20.8 kΩ`), upgraded single-track trimpot bypass cap to **`10 µF`**, updated T/V drift & track-coverage figures, and mandated tight `0.1 µF + 10 µF` `VDD_BB` PCB decoupling.

- **Release**: https://github.com/proppy/ttgf-megabytebeat/releases/tag/ishikai-run3-rc5
- **Tarball**: `megabytebeat_macro-ishikai-run3-rc5.tar.gz` (`sha256: 265ef4fb3ce3181776cfbc7d7e56146b8315ff9f548b2a4e850463f54e506332` — self-contained `final/{gds,lef,lib,nl,pnl,spef,sdf,sdc,spice,vh}` + `macros/{adc,dac}/` + `src/`)
- **Macro Size**: `896.00 × 760.48 µm` (`0` West/East pins, `0` padring edits — reuses all 19 existing `bb_*` pads; single-row South analog macro alignment at `y = 47.04 µm` in uniform `N` orientation)
- **Verified `chip_top` Placement**: `location: [520.0, 490.0]`, `orientation: N` → bbox `(520.0, 490.0) .. (1416.0, 1250.48)`
  - `102 µm` clear of West M5 power bar (`x = 418 µm`) and East M5 power bar (`x = 1518 µm`)
  - `49.5 µm` below `ne555_core`'s M5 power bar (`y = 1300 µm`), `69.5 µm` below `ne555_core` (`y = 1320 µm`)
  - *(Note: The 4 artwork logos `PROPPY`/`MA_KYUNGTAE`/`NORITSUNA`/`ISHI` were absent from the Dec 13 `chip_top_nonfill.gds` snapshot — please re-verify zero overlap against `(520.0, 490.0)..(1416.0, 1250.48)` once overlaid.)*

![megabytebeat_macro uniform-N single-row dieshot (896.00 × 760.48 µm)](https://github.com/proppy/ttgf-megabytebeat/releases/download/ishikai-run3-rc5/megabytebeat_macro-ishikai-run3-rc5_dieshot.png)

---

## 1. 19-Pad Mapping & Exact LEF Pin Coordinates

Zero padring edits required — all 19 existing `bb_*_PAD` pads remain in their exact original coordinates. Only the macro's North digital pin edge (`y = 1250.20 µm`) and South analog strap X positions change. South `bb_ua_PAD[5..0]` drop straight vertically onto `ua[5..0]` in progressive left-to-right feature order: **Audio DAC → Track Needle → CV `d..a`**.

### Power (Metal4 + Metal5 perimeter rings & stripes)
| Pad | Pad Coord (µm) | Macro Pin | Direction | Layers |
|---|---|---|---|---|
| `VDD_BB` | `(58.00, 509.00)` | `VDD_BB` | `INOUT` | `Metal4`, `Metal5` (30 rects) |
| `VSS` (shared) | — | `VSS` | `INOUT` | `Metal4`, `Metal5` (30 rects) |

### South Analog — `#S` (`Metal2`, `y_macro = 0.28 µm`, `y_chip_top = 490.28 µm`)
| Existing Pad | Pad Coord (µm) | Macro Pin | LEF Center (µm) | `chip_top` Pin (µm) | Function |
|---|---|---|---|---|---|
| `bb_ua_PAD[5]` | `(485.00, 58.00)` | `ua[5]` | `(75.32, 0.28)` | `(595.32, 490.28)` | **8-bit R-2R Audio DAC out** (`0–5 V`, `8.000 kHz`, `R_out ≈ 20.8 kΩ`) |
| `bb_ua_PAD[4]` | `(623.00, 58.00)` | `ua[4]` | `(224.28, 0.28)` | `(744.28, 490.28)` | **1V/Oct Track Needle 8-bit ADC** (`0–5 V`, `83.33 mV/st`; keep `chip_top` route `< 30 Ω`) |
| `bb_ua_PAD[3]` | `(761.00, 58.00)` | `ua[3]` | `(373.24, 0.28)` | `(893.24, 490.28)` | CV `d` 8-bit ADC (`0–5 V`) |
| `bb_ua_PAD[2]` | `(1175.00, 58.00)` | `ua[2]` | `(522.20, 0.28)` | `(1042.20, 490.28)` | CV `c` 8-bit ADC (`0–5 V`) |
| `bb_ua_PAD[1]` | `(1313.00, 58.00)` | `ua[1]` | `(671.16, 0.28)` | `(1191.16, 490.28)` | CV `b` 8-bit ADC (`0–5 V`) |
| `bb_ua_PAD[0]` | `(1451.00, 58.00)` | `ua[0]` | `(820.12, 0.28)` | `(1340.12, 490.28)` | CV `a` 8-bit ADC (`0–5 V`) |

### North Digital — `#N` (`Metal2`, `y_macro = 760.20 µm`, `y_chip_top = 1250.20 µm`)
| Existing Pad (Side, Cell) | Pad Coord (µm) | Macro Pin | Dir | LEF Center (µm) | `chip_top` Pin (µm) | Padring Pull / Function |
|---|---|---|---|---|---|---|
| `bb_clk_PAD` (W, `in_s`) | `(58.00, 661.00)` | `clk` | `IN` | `(32.76, 760.20)` | `(552.76, 1250.20)` | **`PD=bb_vdd_hi_s, PU=bb_vss_lo_s`** — `8.000 MHz` master clock |
| `bb_rst_n_PAD` (W, `in_c`) | `(58.00, 813.00)` | `rst_n` | `IN` | `(96.60, 760.20)` | `(616.60, 1250.20)` | **`PD=bb_vdd_hi_s, PU=bb_vss_lo_s`** — active-LOW reset (quiet-by-default; use `PU=bb_vdd_hi_s` only if out-of-reset default is wanted) |
| `bb_ena_PAD` (W, `in_c`) | `(58.00, 1269.00)` | `ena` | `IN` | `(160.44, 760.20)` | `(680.44, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — quiet-by-default (`0`=clamped) |
| `bb_ui_PAD[0]` (W, `in_c`) | `(58.00, 1421.00)` | `step_in` | `IN` | `(224.28, 760.20)` | `(744.28, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — external grain trigger (`>=62.5 µs`) |
| `bb_ui_PAD[1]` (W, `in_c`) | `(58.00, 1573.00)` | `step_mode` | `IN` | `(288.12, 760.20)` | `(808.12, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — `0`=free-run, `1`=grain-step |
| `bb_ui_PAD[2]` (W, `in_c`) | `(58.00, 1725.00)` | `t_reset` | `IN` | `(351.96, 760.20)` | `(871.96, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — active-HIGH soft reset of `t` |
| `bb_ui_PAD[3]` (W, `in_c`) | `(58.00, 1877.00)` | `grain_up` | `IN` | `(415.80, 760.20)` | `(935.80, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — grain size up (`both HIGH`=256) |
| `bb_uio0_PAD` (W, `in_c`) | `(58.00, 2029.00)` | `grain_down` | `IN` | `(479.64, 760.20)` | `(999.64, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — grain size down |
| *(macro tie)* | — | `vdd_bb_hi_s` | `OUT` | `(543.48, 760.20)` | `(1063.48, 1250.20)` | `VDD_BB` tie-HIGH (`buf_8`) driving `PD` on all 12 `bb_*` input pads |
| *(macro tie)* | — | `vss_lo_s` | `OUT` | `(607.32, 760.20)` | `(1127.32, 1250.20)` | `VSS` tie-LOW (`buf_8`) driving `PU` on all 12 `bb_*` input pads |
| `bb_ui_PAD[7]` (E, `in_c`) | `(1878.00, 1269.00)` | `adc_en` | `IN` | `(671.16, 760.20)` | `(1191.16, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — `0`=canonical defaults, `1`=live CV |
| `bb_ui_PAD[6]` (E, `in_c`) | `(1878.00, 1117.00)` | `needle_en` | `IN` | `(735.00, 760.20)` | `(1255.00, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — `0`=clamped, `1`=1V/Oct transpose |
| `bb_ui_PAD[5]` (E, `in_c`) | `(1878.00, 661.00)` | `track_up` | `IN` | `(798.84, 760.20)` | `(1318.84, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — track +1 mod 24 (`both HIGH`=0) |
| `bb_ui_PAD[4]` (E, `in_c`) | `(1878.00, 509.00)` | `track_down` | `IN` | `(862.68, 760.20)` | `(1382.68, 1250.20)` | `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` — track -1 mod 24 |

> [!WARNING]
> **Pad cell types & floating-pad fix (`INT-P1-3`):** In Dec 13 `chip_top_nonfill.gds`, `bb_clk_PAD` is `gf180mcu_fd_io__in_s` (Schmitt) while the other 11 `bb_*` digital pads (including `bb_uio0_PAD`) are `gf180mcu_fd_io__in_c` (plain CMOS, zero Schmitt hysteresis). Both `bb_clk_PAD` and `bb_rst_n_PAD` were left floating (`PD=PU=vss_lo`) — **please tie `PD=bb_vdd_hi_s, PU=bb_vss_lo_s` on all 12 `bb_*` input pads** (driven exclusively by `bb_vdd_hi_s`/`bb_vss_lo_s`, never GNSS `VDD`) so no floating `in_c` pad draws crowbar current during GNSS operation. Keep `bb_uio0_PAD` as `in_c` (do not swap to `bi_t`).

---

## 2. Copy-Pasteable `chip_top.sv` Instantiation

```systemverilog
    // VDD_BB-domain tie outputs driving PD/PU on all 12 bb_* input pads (zero GNSS-VDD cells)
    wire bb_vdd_hi_s;
    wire bb_vss_lo_s;

    megabytebeat_macro u_megabytebeat (
    `ifdef USE_POWER_PINS
        .VDD_BB      (VDD_BB),
        .VSS         (VSS),
    `endif
        // West digital pads -> left 8 North pins (all PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .clk         (bb_clk_in),      // bb_clk_PAD   (in_s)
        .rst_n       (bb_rst_n_in),    // bb_rst_n_PAD (in_c)
        .ena         (bb_ena_in),      // bb_ena_PAD   (in_c)
        .step_in     (bb_ui_in[0]),    // bb_ui_PAD[0] (in_c)
        .step_mode   (bb_ui_in[1]),    // bb_ui_PAD[1] (in_c)
        .t_reset     (bb_ui_in[2]),    // bb_ui_PAD[2] (in_c)
        .grain_up    (bb_ui_in[3]),    // bb_ui_PAD[3] (in_c)
        .grain_down  (bb_uio0_in),     // bb_uio0_PAD  (in_c)
        // East digital pads -> right 4 North pins (all PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .adc_en      (bb_ui_in[7]),    // bb_ui_PAD[7] (in_c)
        .needle_en   (bb_ui_in[6]),    // bb_ui_PAD[6] (in_c)
        .track_up    (bb_ui_in[5]),    // bb_ui_PAD[5] (in_c)
        .track_down  (bb_ui_in[4]),    // bb_ui_PAD[4] (in_c)
        // South analog pads -> straight vertical drop to ua[5:0]
        .ua          (bb_ua_PAD),      // [5]=Audio DAC, [4]=Needle ADC, [3:0]=CV d..a
        // Dedicated VDD_BB-domain static pad-control ties
        .vdd_bb_hi_s (bb_vdd_hi_s),
        .vss_lo_s    (bb_vss_lo_s)
    );
```
*(Match signal names such as `bb_*_PAD2CORE` / `i_chip_core.*` to your `chip_top.sv` convention.)*

---

## 3. `chip_top` Physical Straps & LibreLane `config.yaml`

### 3.1 CRITICAL: Metal5 Power Straps, Legacy `Via4` Cleanup & Tapered `M2` Analog Straps (`INT-P0-1`, `INT-P1-2`)

> [!CAUTION]
> **Do NOT rely on `PDN_MACRO_CONNECTIONS` and do NOT keep legacy `tt_um_proppy_megabytebeat` M5/`Via4` straps!**
> - Run 3 `chip_top` has no OpenROAD PDN grid in `y < 2380` and `VDD_BB` is not in `VDD_NETS`.
> - In Dec 13 `chip_top_nonfill.gds`, legacy `VDD_BB` M5 bar `(618, 660)..(1554, 668)` **dead-shorts** RC5 `VDD_BB` M5 and RC5 `VSS` M5 (`3,159 µm²` overlap!), and **864 legacy `Via4` cuts** sit inside the new macro bbox (288 under the kept `y = 570..582` and `y = 792..800` bridges, shorting 28 power/ground + 25 internal signal M4 lines).

Apply this **KLayout-verified (`0` overlaps, `0` spacing `< 1.99 µm`, `1` continuous `VDD_BB` M5 net)** strap script update:

1. **Delete 4 legacy horizontal M5 stripes** over the macro area:
   - `y = 616..624` (`VSS`), **`660..668` (`VDD_BB` — dead short!)**, `704..712` (`VSS`), `748..756` (`VDD_BB`).
2. **Delete ALL 864 legacy `Via4` cuts & M4 via pads** inside `(520.00, 490.00)..(1416.00, 1250.48)` — including the `144` under kept `y = 570..582` (`VDD_BB`) and `144` under kept `y = 792..800` (`VSS`) — and regenerate fresh `Via4` arrays on those two kept bridges strictly at RC5 `VDD_BB`/`VSS` M4 stripe intersections.
3. **Extend East `VDD_BB` vertical M5 bus south**: add `(1542.00, 509.36)..(1554.00, 567.00)` (`0` M5 obstacles) so East `y = 509.36` and `536.01` fingers connect cleanly.
4. **Add macro-aligned M5 fingers** (connecting West/East `chip_top` power buses to RC5 perimeter/stripe M5):
   - **West `VDD_BB`**: `x = 387.83..538.24` @ `y = 509.36..517.36`; `x = 387.83..528.24` @ `y = 536.01..540.01`; `x = 382.00..528.24` @ `y = 596.01..600.01` (clears West `VSS` `y >= 616` by `15.99 µm`).
   - **East `VDD_BB`**: `x = 1397.76..1554.00` @ `y = 509.36..517.36`; `x = 1407.76..1554.00` @ `y = 536.01..540.01, 596.01..600.01, 656.01..660.01, 716.01..720.01, 776.01..780.01` (clears East `VSS` `y >= 790.88` by `>= 10.87 µm`).
   - **West `VSS`**: `x = 408.00..528.24` @ `y = 662.01..666.01` through `1233.12..1241.12`.
   - **East `VSS`**: `x = 1407.76..1528.00` @ `y = 842.01..846.01` through `1233.12..1241.12`.
5. **South analog `bb_ua_PAD[5..0]` straps (`analog_straps.py`, `INT-P1-2`)**:
   - Existing `Metal4` straps (`x = 721..940`) do not touch RC5's `Metal2` `ua[5:0]` pins.
   - Route `2.0 µm`-wide trunks (keep `ua[4]` total route `< 30 Ω`) to RC5 X centers **`x = 595.32, 744.28, 893.24, 1042.20, 1191.16, 1340.12`**, stop wide `Metal2` at **`y <= 489.72`**, and **taper the final `Metal2` entry stub (`y = 490.00..490.56`) to `0.56 µm` width** (`0` LEF `OBS Metal2` overlaps / spacing violations).

### 3.2 LibreLane `chip_top` `config.yaml` Snippet (`INT-P0-2`, `INT-P1-4`, `P2-1`)

Unpack the tarball directly into `macros/` (the archive already contains the top-level `megabytebeat_macro/` directory — do not unpack into `macros/megabytebeat_macro/`):

```bash
tar -xzf megabytebeat_macro-ishikai-run3-rc5.tar.gz -C macros/
```

```yaml
# CRITICAL (INT-P0-2): Prevent RepairDesign from inserting GNSS-VDD buffers onto VDD_BB nets!
RSZ_DONT_TOUCH_RX: ".*bb_.*|.*megabytebeat.*"
# Keep existing Odb.DisconnectBbVdd plugin step enabled in your chip_top flow.

MACROS:
  megabytebeat_macro:
    gds:
      - dir::../macros/megabytebeat_macro/final/gds/megabytebeat_macro.gds
    lef:
      - dir::../macros/megabytebeat_macro/final/lef/megabytebeat_macro.lef
    nl:
      - dir::../macros/megabytebeat_macro/final/nl/megabytebeat_macro.nl.v
    pnl:
      - dir::../macros/megabytebeat_macro/final/pnl/megabytebeat_macro.pnl.v
    vh:
      - dir::../macros/megabytebeat_macro/final/vh/megabytebeat_macro.vh
    spice:
      - dir::../macros/megabytebeat_macro/final/spice/megabytebeat_macro.spice
    lib:
      nom_tt_025C_5v00: [dir::../macros/megabytebeat_macro/final/lib/nom_tt_025C_5v00/megabytebeat_macro__nom_tt_025C_5v00.lib]
      nom_ss_125C_4v50: [dir::../macros/megabytebeat_macro/final/lib/nom_ss_125C_4v50/megabytebeat_macro__nom_ss_125C_4v50.lib]
      nom_ff_n40C_5v50: [dir::../macros/megabytebeat_macro/final/lib/nom_ff_n40C_5v50/megabytebeat_macro__nom_ff_n40C_5v50.lib]
      min_tt_025C_5v00: [dir::../macros/megabytebeat_macro/final/lib/min_tt_025C_5v00/megabytebeat_macro__min_tt_025C_5v00.lib]
      min_ss_125C_4v50: [dir::../macros/megabytebeat_macro/final/lib/min_ss_125C_4v50/megabytebeat_macro__min_ss_125C_4v50.lib]
      min_ff_n40C_5v50: [dir::../macros/megabytebeat_macro/final/lib/min_ff_n40C_5v50/megabytebeat_macro__min_ff_n40C_5v50.lib]
      max_tt_025C_5v00: [dir::../macros/megabytebeat_macro/final/lib/max_tt_025C_5v00/megabytebeat_macro__max_tt_025C_5v00.lib]
      max_ss_125C_4v50: [dir::../macros/megabytebeat_macro/final/lib/max_ss_125C_4v50/megabytebeat_macro__max_ss_125C_4v50.lib]
      max_ff_n40C_5v50: [dir::../macros/megabytebeat_macro/final/lib/max_ff_n40C_5v50/megabytebeat_macro__max_ff_n40C_5v50.lib]
    spef:
      min_*: [dir::../macros/megabytebeat_macro/final/spef/min/megabytebeat_macro.min.spef]
      nom_*: [dir::../macros/megabytebeat_macro/final/spef/nom/megabytebeat_macro.nom.spef]
      max_*: [dir::../macros/megabytebeat_macro/final/spef/max/megabytebeat_macro.max.spef]
    instances:
      u_megabytebeat:
        location: [520.0, 490.0]
        orientation: N

# For full chip_top Netgen LVS (megabytebeat_macro.spice blackboxes its 2 analog sub-macros):
EXTRA_SPICE_MODELS:
  - dir::../macros/megabytebeat_macro/macros/adc/sc_adc_ramp_1ch_8b.spice
  - dir::../macros/megabytebeat_macro/macros/dac/r2r_ladder_8bit.lvs.spice
```
*(Note on GDS merge: `megabytebeat_macro.gds` contains 29 standard OpenROAD `VIA_*` cells — verify your top-level GDS merge deduplicates/uniquifies `VIA_*` names cleanly.)*

---

## 4. Corrected `chip_top.sdc` Constraints (`INT-P0-2`, `INT-P1-1`)

```tcl
# megabytebeat_macro: 8.000 MHz (125 ns) dedicated clock domain (VDD_BB)
create_clock -name bb_clk -period 125.0 [get_pins bb_clk_pad/Y]
set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) [get_clocks bb_clk]
set_clock_transition  $::env(CLOCK_TRANSITION_CONSTRAINT)  [get_clocks bb_clk]
set_clock_groups -asynchronous -group [get_clocks bb_clk] \
    -group [get_clocks -quiet {clk_PAD fs_clk cs_n_clk}]

# CRITICAL: Prevent GNSS-VDD buffer insertion onto any VDD_BB-domain net
set_dont_touch [get_nets -quiet {
    bb_vdd_hi_s bb_vss_lo_s
    bb_clk_in bb_rst_n_in bb_ena_in bb_ui_in[*] bb_uio0_in
}]

# All 11 async digital inputs (2-FF clk-synced rst_n/ena + 9x 2-FF gclk-synced controls)
set_false_path -to [get_pins {
    u_megabytebeat/rst_n
    u_megabytebeat/ena
    u_megabytebeat/adc_en
    u_megabytebeat/needle_en
    u_megabytebeat/track_up
    u_megabytebeat/track_down
    u_megabytebeat/step_in
    u_megabytebeat/step_mode
    u_megabytebeat/t_reset
    u_megabytebeat/grain_up
    u_megabytebeat/grain_down
}]

# Analog inout pins (ua[5:0]) and static VDD_BB-domain pad-tie outputs
set_false_path -from [get_pins {u_megabytebeat/ua[*] u_megabytebeat/vdd_bb_hi_s u_megabytebeat/vss_lo_s}]
set_false_path -to   [get_pins {u_megabytebeat/ua[*]}]
```

---

## 5. Macro Signoff Summary (`ishikai-run3-rc5` / commit `5edb54d`, PR #154 — Audited `GO`)

| Check | Result |
|---|---|
| Die / Stdcells / Util | `896.00 × 760.48 µm` (`0` `prBoundary` protrusions) / `21,333` cells / `65.0%` |
| South Analog Row | Single row (`y = 47.04 µm`), **all 6 macros in uniform `N` orientation** |
| Magic DRC / KLayout DRC | `0` / `0` |
| KLayout XOR / Netgen LVS | `0` / `0` |
| Antenna / Route DRC | `0` / `0` |
| STA Setup WS / Hold WS (all 9 corners) | `+68.84 ns` / `+0.30 ns` (`0` violations) |
| Max Slew / Max Cap (all 9 corners) | `0` / `0` |
| Calibrated Static IR Drop (`VDD_BB` / `VSS`) | `20.87 mV` worst (`2.42 mV` avg) / `19.02 mV` worst (`2.62 mV` avg) |
| On-Chip Decap (`fillcap_*`) | `89.2 pF` analytical (`84.60 pF` BSIM3v3 `.ac` extracted) |
| Post-PnR SPEF (`nom.spef`) | Audio DAC `ua[5]`: `34.3 Ω / 0.007 pF` (`drv 9.0–33.9 Ω`, `< 0.003 LSB` skew, `0.00 fF` `ua[5]↔ua[4]` coupling); Needle `ua[4]`: **`38.3 Ω / 0.009 pF`**; CV ADCs `ua[0..3]`: **`26.1–26.2 Ω / 0.007–0.009 pF`** |
| Formal, GL & Mixed-Signal Verification | Kepler LEC + PDR SEC + 4-state Icarus GL (`0/213` X's) + SDF GL + 6/6 Magic PEX `cocotbext-ams` + 13/13 Eurorack `ngspice d_cosim` + 61/61 live tarball pytest |

---

## 6. Silicon Bring-Up & Carrier-PCB Notes (`ANA-P1-7..10`)

- **Default power-up (`ena=1`, `rst_n=1`, all other digital inputs floating/low):** With padring `PD=bb_vdd_hi_s` pull-downs, `adc_en = 0` and `needle_en = 0`. All 5 ADCs stay clamped to `0 V`, `needle_8b` is bypassed (`active_track = base_track = 0`), and `DEFAULT_PARAMS_24` are used — **every die deterministically boots on Track 0 (`the 42 melody`)** across all PVT corners.
- **Mandatory Carrier-PCB Decoupling (`VDD_BB` / `VSS`, `ANA-P1-10`):** Place tight **`0.1 µF` ceramic + `10 µF` bulk** decoupling capacitors immediately adjacent to the `VDD_BB` and `VSS` package pins (5 simultaneous `127→128` ADC major carries can draw `102–189 mA` peak for `< 60 ns`, causing `191–274 mV` differential rail droop over a `5 nH / 1.5 Ω` single-pad bondwire against `84.6 pF` on-chip `fillcap_*`).
- **Mandatory Carrier-PCB Analog Buffers (`ANA-P1-9`):**
  - **Audio DAC (`ua[5]`):** Drive Eurorack outputs through a **unity-gain rail-to-rail op-amp buffer (+ AC-coupling cap)** (`R_out ≈ 20.8 kΩ`, `15.5–26.8 kΩ` across PVT — connecting directly to a `10 kΩ` Eurorack input drops swing by `-9.8 dB`).
  - **Active CV & 1V/Oct Needle inputs (`ua[4:0]`):** Drive with **unity-gain rail-to-rail op-amp buffers (`R_out <= 100 Ω`, `0–5 V`)** against the resistive summing input impedance (`31.0–53.5 kΩ` full PVT). Use a regulated `5.00 V` `VDD_BB` supply when feeding fixed external 1V/Oct CVs.
- **`aoi21_1` Comparator `V_M` Offset (`needle_en=1` / `adc_en=1`, `ANA-P1-7`, `ANA-P1-8`):**
  - **Never apply negative voltages** to `ua[5:0]` (`0–5 V` only; `asig_5p0` ESD diodes clamp below `VSS - 0.3 V`).
  - Slope accuracy is `0.25%` (`19.5 mV/LSB`, `max|INL| = 0.17 LSB`), so `+83.33 mV` steps by exactly `+1` track across `0–4.82 V`.
  - Because `aoi21_1` switches at `V_M = 2.416 V` (`typical`), `Vtrip = 2·V_M - V_dac` starts at `-0.150 V`. With **`needle_en = 1`** and `ua[4] = 0.000 V`, a `typical` die reads code `~8` (**Track 2**; Track 0 lands at `1.85 V` and `3.85 V`), and global `sf`/`fs` wafer skew can shift that zero-volt offset by up to **`±570 mV` (`±6.8` semitones)** across fab lots.
  - Because `0–5 V` spans `60` semitones (`2.5` wrapped copies of 24 tracks), **every track `0..23` appears cleanly at least once inside `0.8–4.2 V` (and `1.5–3.5 V`) on every PVT corner**, and at least twice across `0.0–4.8 V`. Tap `track_up`/`track_down` to transpose `base_track` when aligning a 1V/Oct sequencer's `C0` (`0 V`) to Track 0.
  - Input-referred `Vtrip` drift is **`< 15 mV` indoors (`15–45 °C`)**, `~35 mV` across full `-40..+125 °C`, and `~12 mV` ratiometric across `4.5..5.5 V` (up to `+48 mV` at combined `5.5 V / -40 °C`).
- **Zero-MCU, Zero-Op-Amp Single-Track Module Strap (`ANA-P1-9`):** Wire a ratiometric **`1 kΩ` trimpot (or 1% fixed divider calibrated once per wafer lot) + `10 µF` bypass cap** from `VDD_BB` to `VSS` into `ua[4]`, biasing in the **`1.5–3.5 V`** middle-octave sweet spot (`5 mA / 25 mW`, `1.2–1.4 mV_pp` ramp ripple, `5.3–6.1 mV` true error — do not omit the bypass cap or substitute a `10 kΩ` pot).
