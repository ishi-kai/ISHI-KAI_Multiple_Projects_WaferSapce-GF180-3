# ISHI-KAI Run 3 — `megabytebeat_macro` (`ishikai-run3-rc5`) Integration Handoff

- **Release**: https://github.com/proppy/ttgf-megabytebeat/releases/tag/ishikai-run3-rc5
- **Tarball**: `megabytebeat_macro-ishikai-run3-rc5.tar.gz` (self-contained `final/{gds,lef,lib,nl,pnl,spef,sdf,sdc,spice,vh}` + `macros/{adc,dac}/` + `src/`)
- **Macro Size**: `896.00 × 760.48 µm` (`0` West/East pins, `0` padring edits — reuses all 19 existing `bb_*` pads; single-row South analog macro alignment at `y = 47.04 µm` in uniform `N` orientation)
- **Verified `chip_top` Placement**: `location: [520.0, 490.0]`, `orientation: N` → bbox `(520.0, 490.0) .. (1416.0, 1250.48)`
  - `102 µm` clear of West M5 power bar (`x = 418 µm`) and East M5 power bar (`x = 1518 µm`)
  - `49.5 µm` below `ne555_core`'s M5 power bar (`y = 1300 µm`), `69.5 µm` below `ne555_core` (`y = 1320 µm`)
  - `410–514 µm` below all 4 artwork logos (`PROPPY`, `MA_KYUNGTAE`, `NORITSUNA`, `ISHI`), **0 overlaps**

![megabytebeat_macro uniform-N single-row dieshot (896.00 × 760.48 µm)](/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/32198408-90a9-44d5-b756-42d20ffce7e7/pr154_ishikai_swap_dieshot.png)

---

## 1. 19-Pad Mapping & Exact LEF Pin Coordinates

Zero padring edits required. West pads map monotonically to the left 8 North pins, `VDD_BB`-domain tie outputs sit in the center, East pads map monotonically to the right 4 North pins, and South `bb_ua_PAD[5..0]` drop straight vertically onto `ua[5..0]` (zero crossovers, progressive left-to-right feature order: Audio DAC → Track Needle → CV `d..a`).

### Power (Metal4 + Metal5 perimeter rings & stripes)
| Pad | Pad Coord (µm) | Macro Pin | Direction | Layers |
|---|---|---|---|---|
| `VDD_BB` | `(58.00, 509.00)` | `VDD_BB` | `INOUT` | `Metal4`, `Metal5` (30 rects) |
| `VSS` (shared) | — | `VSS` | `INOUT` | `Metal4`, `Metal5` (30 rects) |

### South Analog — `#S` (`Metal2`, `y_macro = 0.28 µm`, `y_chip_top = 490.28 µm`)
| Existing Pad | Pad Coord (µm) | Macro Pin | LEF Center (µm) | `chip_top` Pin (µm) | Function |
|---|---|---|---|---|---|
| `bb_ua_PAD[5]` | `(485.00, 58.00)` | `ua[5]` | `(75.32, 0.28)` | `(595.32, 490.28)` | **8-bit R-2R Audio DAC out** (`0–5 V`, `8.000 kHz`) |
| `bb_ua_PAD[4]` | `(623.00, 58.00)` | `ua[4]` | `(224.28, 0.28)` | `(744.28, 490.28)` | **1V/Oct Track Needle 8-bit ADC** (`0–5 V`, `83.33 mV/st`) |
| `bb_ua_PAD[3]` | `(761.00, 58.00)` | `ua[3]` | `(373.24, 0.28)` | `(893.24, 490.28)` | CV `d` 8-bit ADC (`0–5 V`) |
| `bb_ua_PAD[2]` | `(1175.00, 58.00)` | `ua[2]` | `(522.20, 0.28)` | `(1042.20, 490.28)` | CV `c` 8-bit ADC (`0–5 V`) |
| `bb_ua_PAD[1]` | `(1313.00, 58.00)` | `ua[1]` | `(671.16, 0.28)` | `(1191.16, 490.28)` | CV `b` 8-bit ADC (`0–5 V`) |
| `bb_ua_PAD[0]` | `(1451.00, 58.00)` | `ua[0]` | `(820.12, 0.28)` | `(1340.12, 490.28)` | CV `a` 8-bit ADC (`0–5 V`) |

### North Digital — `#N` (`Metal2`, `y_macro = 760.20 µm`, `y_chip_top = 1250.20 µm`)
| Existing Pad (Side) | Pad Coord (µm) | Macro Pin | Dir | LEF Center (µm) | `chip_top` Pin (µm) | Default Pull / Function |
|---|---|---|---|---|---|---|
| `bb_clk_PAD` (W) | `(58.00, 661.00)` | `clk` | `IN` | `(32.76, 760.20)` | `(552.76, 1250.20)` | `PD=vdd_bb_hi_s` — `8.000 MHz` master clock |
| `bb_rst_n_PAD` (W) | `(58.00, 813.00)` | `rst_n` | `IN` | `(96.60, 760.20)` | `(616.60, 1250.20)` | Active-LOW reset (internal 2-FF `clk` sync) |
| `bb_ena_PAD` (W) | `(58.00, 1269.00)` | `ena` | `IN` | `(160.44, 760.20)` | `(680.44, 1250.20)` | **`PD=vdd_bb_hi_s`** — quiet-by-default (`0`=clamped) |
| `bb_ui_PAD[0]` (W) | `(58.00, 1421.00)` | `step_in` | `IN` | `(224.28, 760.20)` | `(744.28, 1250.20)` | `PD=vdd_bb_hi_s` — external grain trigger (`>=62.5 µs`) |
| `bb_ui_PAD[1]` (W) | `(58.00, 1573.00)` | `step_mode` | `IN` | `(288.12, 760.20)` | `(808.12, 1250.20)` | `PD=vdd_bb_hi_s` — `0`=free-run, `1`=grain-step |
| `bb_ui_PAD[2]` (W) | `(58.00, 1725.00)` | `t_reset` | `IN` | `(351.96, 760.20)` | `(871.96, 1250.20)` | `PD=vdd_bb_hi_s` — active-HIGH soft reset of `t` |
| `bb_ui_PAD[3]` (W) | `(58.00, 1877.00)` | `grain_up` | `IN` | `(415.80, 760.20)` | `(935.80, 1250.20)` | `PD=vdd_bb_hi_s` — grain size up (`both HIGH`=256) |
| `bb_uio0_PAD` (W) | `(58.00, 2029.00)` | `grain_down` | `IN` | `(479.64, 760.20)` | `(999.64, 1250.20)` | `PD=vdd_bb_hi_s` — grain size down |
| *(internal tie)* | — | `vdd_bb_hi_s` | `OUT` | `(543.48, 760.20)` | `(1063.48, 1250.20)` | `VDD_BB` tie-HIGH (`buf_8`) for `bb_*` pad `PD`/`PU` |
| *(internal tie)* | — | `vss_lo_s` | `OUT` | `(607.32, 760.20)` | `(1127.32, 1250.20)` | `VSS` tie-LOW (`buf_8`) for `bb_*` pad `PD`/`PU` |
| `bb_ui_PAD[7]` (E) | `(1878.00, 1269.00)` | `adc_en` | `IN` | `(671.16, 760.20)` | `(1191.16, 1250.20)` | `PD=vdd_bb_hi_s` — `0`=canonical defaults, `1`=live CV |
| `bb_ui_PAD[6]` (E) | `(1878.00, 1117.00)` | `needle_en` | `IN` | `(735.00, 760.20)` | `(1255.00, 1250.20)` | `PD=vdd_bb_hi_s` — `0`=clamped, `1`=1V/Oct transpose |
| `bb_ui_PAD[5]` (E) | `(1878.00, 661.00)` | `track_up` | `IN` | `(798.84, 760.20)` | `(1318.84, 1250.20)` | `PD=vdd_bb_hi_s` — track +1 mod 24 (`both HIGH`=0) |
| `bb_ui_PAD[4]` (E) | `(1878.00, 509.00)` | `track_down` | `IN` | `(862.68, 760.20)` | `(1382.68, 1250.20)` | `PD=vdd_bb_hi_s` — track -1 mod 24 |

> [!IMPORTANT]
> Drive all static `PD`/`PU` control pins on the `bb_*` digital input pads (`gf180mcu_fd_io__in_s`) exclusively from `bb_vdd_hi_s` (`vdd_bb_hi_s`) and `bb_vss_lo_s` (`vss_lo_s`) — never from the GNSS `VDD` domain — so zero cross-domain cells exist on `VDD_BB` nets. (Re-use `bb_uio0_PAD` as a plain `gf180mcu_fd_io__in_s` input or tie `OE = bb_vss_lo_s`, `A = bb_vss_lo_s` if keeping `bi_t`.)

---

## 2. Copy-Pasteable `chip_top.sv` Instantiation

```systemverilog
    // VDD_BB-domain tie outputs driving PD/PU on all bb_* pads (zero GNSS-VDD cells)
    wire bb_vdd_hi_s;
    wire bb_vss_lo_s;

    megabytebeat_macro u_megabytebeat (
    `ifdef USE_POWER_PINS
        .VDD_BB      (VDD_BB),
        .VSS         (VSS),
    `endif
        // West digital pads -> left 8 North pins
        .clk         (bb_clk_in),      // bb_clk_PAD
        .rst_n       (bb_rst_n_in),    // bb_rst_n_PAD
        .ena         (bb_ena_in),      // bb_ena_PAD   (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .step_in     (bb_ui_in[0]),    // bb_ui_PAD[0] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .step_mode   (bb_ui_in[1]),    // bb_ui_PAD[1] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .t_reset     (bb_ui_in[2]),    // bb_ui_PAD[2] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .grain_up    (bb_ui_in[3]),    // bb_ui_PAD[3] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .grain_down  (bb_uio0_in),     // bb_uio0_PAD  (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        // East digital pads -> right 4 North pins
        .adc_en      (bb_ui_in[7]),    // bb_ui_PAD[7] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .needle_en   (bb_ui_in[6]),    // bb_ui_PAD[6] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .track_up    (bb_ui_in[5]),    // bb_ui_PAD[5] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        .track_down  (bb_ui_in[4]),    // bb_ui_PAD[4] (PD=bb_vdd_hi_s, PU=bb_vss_lo_s)
        // South analog pads -> straight drop to ua[5:0]
        .ua          (bb_ua_PAD),      // [5]=Audio DAC, [4]=Needle ADC, [3:0]=CV d..a
        // Dedicated VDD_BB-domain static pad-control ties
        .vdd_bb_hi_s (bb_vdd_hi_s),
        .vss_lo_s    (bb_vss_lo_s)
    );
```

---

## 3. Copy-Pasteable LibreLane `chip_top` `config.yaml` Snippet

Unpack `megabytebeat_macro-ishikai-run3-rc5.tar.gz` into `dir::macros/megabytebeat_macro`:

```yaml
MACROS:
  megabytebeat_macro:
    gds:
      - dir::macros/megabytebeat_macro/final/gds/megabytebeat_macro.gds
    lef:
      - dir::macros/megabytebeat_macro/final/lef/megabytebeat_macro.lef
    nl:
      - dir::macros/megabytebeat_macro/final/nl/megabytebeat_macro.nl.v
    pnl:
      - dir::macros/megabytebeat_macro/final/pnl/megabytebeat_macro.pnl.v
    vh:
      - dir::macros/megabytebeat_macro/final/vh/megabytebeat_macro.vh
    lib:
      nom_tt_025C_5v00: [dir::macros/megabytebeat_macro/final/lib/nom_tt_025C_5v00/megabytebeat_macro__nom_tt_025C_5v00.lib]
      nom_ss_125C_4v50: [dir::macros/megabytebeat_macro/final/lib/nom_ss_125C_4v50/megabytebeat_macro__nom_ss_125C_4v50.lib]
      nom_ff_n40C_5v50: [dir::macros/megabytebeat_macro/final/lib/nom_ff_n40C_5v50/megabytebeat_macro__nom_ff_n40C_5v50.lib]
      min_tt_025C_5v00: [dir::macros/megabytebeat_macro/final/lib/min_tt_025C_5v00/megabytebeat_macro__min_tt_025C_5v00.lib]
      min_ss_125C_4v50: [dir::macros/megabytebeat_macro/final/lib/min_ss_125C_4v50/megabytebeat_macro__min_ss_125C_4v50.lib]
      min_ff_n40C_5v50: [dir::macros/megabytebeat_macro/final/lib/min_ff_n40C_5v50/megabytebeat_macro__min_ff_n40C_5v50.lib]
      max_tt_025C_5v00: [dir::macros/megabytebeat_macro/final/lib/max_tt_025C_5v00/megabytebeat_macro__max_tt_025C_5v00.lib]
      max_ss_125C_4v50: [dir::macros/megabytebeat_macro/final/lib/max_ss_125C_4v50/megabytebeat_macro__max_ss_125C_4v50.lib]
      max_ff_n40C_5v50: [dir::macros/megabytebeat_macro/final/lib/max_ff_n40C_5v50/megabytebeat_macro__max_ff_n40C_5v50.lib]
    spef:
      min_*: [dir::macros/megabytebeat_macro/final/spef/min/megabytebeat_macro.min.spef]
      nom_*: [dir::macros/megabytebeat_macro/final/spef/nom/megabytebeat_macro.nom.spef]
      max_*: [dir::macros/megabytebeat_macro/final/spef/max/megabytebeat_macro.max.spef]
    instances:
      u_megabytebeat:
        location: [520.0, 490.0]
        orientation: N

PDN_MACRO_CONNECTIONS:
  - "u_megabytebeat VDD_BB VSS VDD_BB VSS"
```

---

## 4. Copy-Pasteable `chip_top.sdc` Constraints

```tcl
# megabytebeat_macro: 8.000 MHz (125 ns) dedicated clock domain
create_clock -name bb_clk -period 125.0 [get_ports bb_clk_PAD]

# Asynchronous 2-FF gclk-synchronized control inputs (no clk-relative timing arcs in .lib)
set_false_path -to [get_pins {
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

# Analog inout pins (1x 8-bit Audio DAC on ua[5] + 5x 8-bit ADC on ua[4:0]) and static pad-tie outputs
set_false_path -from [get_pins {u_megabytebeat/ua[*] u_megabytebeat/vdd_bb_hi_s u_megabytebeat/vss_lo_s}]
set_false_path -to   [get_pins {u_megabytebeat/ua[*]}]
```

---

## 5. Signoff Summary (`ishikai-run3-rc5` / commit `5edb54d`, PR #154)

| Check | Result |
|---|---|
| Die / Stdcells / Util | `896.00 × 760.48 µm` / `21,333` cells / `65.0%` |
| South Analog Row | Single row (`y = 47.04 µm`), **all 6 macros in uniform `N` orientation** |
| Magic DRC / KLayout DRC | `0` / `0` |
| KLayout XOR / Netgen LVS | `0` / `0` |
| Antenna / Route DRC | `0` / `0` |
| STA Setup WS / Hold WS (all 9 corners) | `+68.84 ns` / `+0.30 ns` (`0` violations) |
| Max Slew / Max Cap (all 9 corners) | `0` / `0` |
| Calibrated Static IR Drop (`VDD_BB` / `VSS`) | `20.87 mV` worst (`2.42 mV` avg) / `19.02 mV` worst (`2.62 mV` avg) |
| On-Chip Decap (`fillcap_*`) | `89.2 pF` (`fillcap_*`) |
| Post-PnR SPEF (`nom.spef`) | Audio DAC `ua[5]`: `34.3 Ω / 0.007 pF` (`drv 9.0–33.9 Ω`); Needle `ua[4]`: **`38.3 Ω / 0.009 pF`**; CV ADCs `ua[0..3]`: **`26.1–26.2 Ω / 0.007–0.009 pF`** |
| Formal & Mixed-Signal Verification | Kepler LEC + PDR SEC + Verilator/Icarus/SDF GL + 6/6 Magic PEX `cocotbext-ams` + 13/13 Eurorack `ngspice d_cosim` |

---

## 6. Silicon Bring-Up Notes (Default Boot, `V_M` Offset & Zero-MCU Bias)

- **Default power-up (`ena=1`, `rst_n=1`, all other inputs floating/low):** Because `adc_en` and `needle_en` both have internal `PD=vdd_bb_hi_s` pull-downs, both default to `0`. All 5 ADCs stay clamped to `0 V`, `needle_8b` is bypassed (`active_track = base_track = 0`), and `DEFAULT_PARAMS_24` are used — so **every die deterministically boots on Track 0 (`the 42 melody`)** across all PVT corners.
- **`aoi21_1` comparator `V_M` offset (`needle_en=1` / `adc_en=1`):**
  - **Never apply negative voltages** to `ua[5:0]` (`0..5 V` only — `asig_5p0` ESD diodes clamp below `VSS - 0.3 V`).
  - The 8-bit ADC has `0.25%` 1V/Oct slope accuracy (`19.48 mV/LSB`, `max|INL| = 0.17 LSB`), so `+83.33 mV` steps by exactly `+1` track across `0..4.82 V`.
  - Because `aoi21_1` switches at `V_M = 2.416 V` at `typical` (`0.483 × VDD_BB`), `Vtrip = 2·V_M - V_dac` starts at `-0.150 V`. With **`needle_en = 1`** and `ua[4] = 0.000 V`, a `typical` die reads code `~8` (**Track 2**), and `sf`/`fs` wafer skew can shift that zero-volt offset by up to `±6.5` semitones (`±550 mV`).
  - Because `0..5 V` spans `60` semitones (`2.5` wrapped copies of all 24 tracks), **every track `0..23` appears at least twice inside `0.8–4.2 V` on every PVT corner** (e.g., on `typical`, Track 0 lands at `1.85 V` and `3.85 V`). Tap `track_up`/`track_down` to align `C0` (`0 V`) to Track 0 when using a 1V/Oct sequencer.
  - Across temperature (`-40..+125 °C`) and supply (`4.5..5.5 V`), `V_M / VDD_BB` drifts `< 15 mV` (well inside the `±41.7 mV` semitone half-bin + 1-LSB digital hysteresis).
- **Zero-MCU, zero-op-amp single-track module strap:** Wire a ratiometric **`1 kΩ` trimpot (or 1% fixed divider calibrated once per wafer lot) + `1 µF` bypass cap** from `VDD_BB` to `VSS` into `ua[4]`, biasing in the **`1.5–3.5 V`** middle-octave sweet spot (cancels `VDD_BB` drift and keeps loading `< 6 mV` against the `~40 kΩ` average ADC input impedance).
