// SPDX-FileCopyrightText: © 2025 Project Template Contributors
// SPDX-License-Identifier: Apache-2.0

`default_nettype none

`include "generated_defines.svh"
`include "slot_defines.svh"

`ifdef SRAM_gf180mcu_ocd_ip_sram
`define gf180mcu_xxx_ip_sram__sram512x8m8wm1 gf180mcu_ocd_ip_sram__sram512x8m8wm1
`else
`define gf180mcu_xxx_ip_sram__sram512x8m8wm1 gf180mcu_fd_ip_sram__sram512x8m8wm1
`endif

`ifdef PAD_gf180mcu_ocd_io
`define gf180mcu_xxx_io__vdd gf180mcu_ocd_io__vdd
`define gf180mcu_xxx_io__vss gf180mcu_ocd_io__vss
`define gf180mcu_xxx_io__dvdd gf180mcu_ocd_io__dvdd
`define gf180mcu_xxx_io__dvss gf180mcu_ocd_io__dvss
`define gf180mcu_xxx_io__in_s gf180mcu_ocd_io__in_s
`define gf180mcu_xxx_io__in_c gf180mcu_ocd_io__in_c
`define gf180mcu_xxx_io__bi_24t gf180mcu_ocd_io__bi_24t
`define gf180mcu_xxx_io__asig_5p0 gf180mcu_ocd_io__asig_5p0
`else
`define gf180mcu_xxx_io__vdd gf180mcu_fd_io__dvdd
`define gf180mcu_xxx_io__vss gf180mcu_fd_io__dvss
`define gf180mcu_xxx_io__dvdd gf180mcu_fd_io__dvdd
`define gf180mcu_xxx_io__dvss gf180mcu_fd_io__dvss
`define gf180mcu_xxx_io__in_s gf180mcu_fd_io__in_s
`define gf180mcu_xxx_io__in_c gf180mcu_fd_io__in_c
`define gf180mcu_xxx_io__bi_24t gf180mcu_fd_io__bi_24t
`define gf180mcu_xxx_io__asig_5p0 gf180mcu_fd_io__asig_5p0
`endif

module chip_top #(
    // Power/ground pads for I/O
    parameter NUM_DVDD_PADS = `NUM_DVDD_PADS,
    parameter NUM_DVSS_PADS = `NUM_DVSS_PADS,

    // Power/ground pads for core
    parameter NUM_VDD_PADS = `NUM_VDD_PADS,
    parameter NUM_VSS_PADS = `NUM_VSS_PADS,

    // Signal pads
    parameter NUM_INPUT_PADS = `NUM_INPUT_PADS,
    parameter NUM_BIDIR_PADS = `NUM_BIDIR_PADS,
    parameter NUM_ANALOG_PADS = `NUM_ANALOG_PADS,
    parameter NUM_NC_PADS = `NUM_NC_PADS
    )(
    `ifdef USE_POWER_PINS
    inout  wire VDD,
    inout  wire VSS,
    inout  wire VDDA,       // isolated GNSS analog supply (VDDA pad + VDD ring breaks)
    inout  wire VDDV,       // isolated GNSS VCO supply (VDDV pad, its own ring section)
    inout  wire DVDD,
    inout  wire DVSS,
    `ifdef SLOT_0P5X1
    inout  wire VDD_BB,     // isolated supply for ttgf-megabytebeat (ishikai-run3-rc5)
    inout  wire VDD_555,    // isolated supply for NE555 timer
    `endif
    `endif

    inout  wire clk_PAD,
    inout  wire rst_n_PAD,

    inout  wire [NUM_INPUT_PADS-1:0] input_PAD,
    inout  wire [NUM_BIDIR_PADS-1:0] bidir_PAD,

    inout  wire [NUM_ANALOG_PADS-1:0] analog_PAD,
    inout  wire rf_PAD      // GNSS RF input (50 ohm)
`ifdef SLOT_0P5X1
    ,
    // Project 1: ttgf-megabytebeat (ishikai-run3-rc5)
    inout  wire bb_clk_PAD,
    inout  wire bb_rst_n_PAD,
    inout  wire bb_ena_PAD,
    inout  wire bb_step_in_PAD,
    inout  wire bb_step_mode_PAD,
    inout  wire bb_t_reset_PAD,
    inout  wire bb_grain_up_PAD,
    inout  wire bb_grain_down_PAD,
    inout  wire bb_adc_en_PAD,
    inout  wire bb_needle_en_PAD,
    inout  wire bb_track_up_PAD,
    inout  wire bb_track_down_PAD,
    inout  wire [5:0] bb_ua_PAD,

    // Project 2: NE555 ([0]=reset, [1]=out, [2]=trig, [3]=disch, [4]=thresh, [5]=ctrl)
    inout  wire [5:0] n555_sig_PAD,

    // Project 3: Inductor TEG teg7p_L9_open_short_gr_open (3x ESD-free pad_noEMC)
    inout  wire ind_p1_PAD,
    inout  wire ind_p2_PAD,
    inout  wire ind_vss_PAD
`else
    ,
    inout  wire [NUM_NC_PADS-1:0] nc_PAD
`endif
);

    wire clk_PAD2CORE;
    wire rst_n_PAD2CORE;

    wire [NUM_INPUT_PADS-1:0] input_PAD2CORE;
    wire [NUM_INPUT_PADS-1:0] input_CORE2PAD_PU;
    wire [NUM_INPUT_PADS-1:0] input_CORE2PAD_PD;

    wire [NUM_BIDIR_PADS-1:0] bidir_PAD2CORE;
    wire [NUM_BIDIR_PADS-1:0] bidir_CORE2PAD;
    wire [NUM_BIDIR_PADS-1:0] bidir_CORE2PAD_OE;
    wire [NUM_BIDIR_PADS-1:0] bidir_CORE2PAD_CS;
    wire [NUM_BIDIR_PADS-1:0] bidir_CORE2PAD_SL;
    wire [NUM_BIDIR_PADS-1:0] bidir_CORE2PAD_IE;
    wire [NUM_BIDIR_PADS-1:0] bidir_CORE2PAD_PU;
    wire [NUM_BIDIR_PADS-1:0] bidir_CORE2PAD_PD;

    // In the foundry pads, the I/O and core voltage domains are shorted
    `ifdef USE_POWER_PINS
    `ifdef PAD_gf180mcu_fd_io
    assign VDD = DVDD;
    assign VSS = DVSS;
    `endif
    `endif

    // GNSS Power/ground pad instances
    generate
    for (genvar i=0; i<NUM_DVDD_PADS; i++) begin : dvdd_pads
        (* keep *)
        `gf180mcu_xxx_io__dvdd pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS)
            `endif
        );
    end
    for (genvar i=0; i<NUM_DVSS_PADS; i++) begin : dvss_pads
        (* keep *)
        `gf180mcu_xxx_io__dvss pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS)
            `endif
        );
    end
    for (genvar i=0; i<NUM_VDD_PADS; i++) begin : vdd_pads
        (* keep *)
        `gf180mcu_xxx_io__vdd pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS)
            `endif
        );
    end
    for (genvar i=0; i<NUM_VSS_PADS; i++) begin : vss_pads
        (* keep *)
        `gf180mcu_xxx_io__vss pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS)
            `endif
        );
    end
    endgenerate

    // GNSS Signal IO pad instances

    // Schmitt trigger
    `gf180mcu_xxx_io__in_s clk_pad (
        `ifdef USE_POWER_PINS
        .DVDD   (DVDD),
        .DVSS   (DVSS),
        .VDD    (VDD),
        .VSS    (VSS),
        `endif
        .Y      (clk_PAD2CORE),
        .PAD    (clk_PAD),
        .PU     (1'b0),
        .PD     (1'b0)
    );

    // Normal input
    `gf180mcu_xxx_io__in_c rst_n_pad (
        `ifdef USE_POWER_PINS
        .DVDD   (DVDD),
        .DVSS   (DVSS),
        .VDD    (VDD),
        .VSS    (VSS),
        `endif
        .Y      (rst_n_PAD2CORE),
        .PAD    (rst_n_PAD),
        .PU     (1'b0),
        .PD     (1'b0)
    );

    generate
    for (genvar i=0; i<NUM_INPUT_PADS; i++) begin : inputs
        (* keep *)
        `gf180mcu_xxx_io__in_c pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS),
            `endif
            .Y      (input_PAD2CORE[i]),
            .PAD    (input_PAD[i]),
            .PU     (input_CORE2PAD_PU[i]),
            .PD     (input_CORE2PAD_PD[i])
        );
    end
    endgenerate

    generate
    for (genvar i=0; i<NUM_BIDIR_PADS; i++) begin : bidir
        (* keep *)
        `gf180mcu_xxx_io__bi_24t pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS),
            `endif
            .A      (bidir_CORE2PAD[i]),
            .OE     (bidir_CORE2PAD_OE[i]),
            .Y      (bidir_PAD2CORE[i]),
            .PAD    (bidir_PAD[i]),
            .CS     (bidir_CORE2PAD_CS[i]),
            .SL     (bidir_CORE2PAD_SL[i]),
            .IE     (bidir_CORE2PAD_IE[i]),
            .PU     (bidir_CORE2PAD_PU[i]),
            .PD     (bidir_CORE2PAD_PD[i])
        );
    end
    endgenerate

`ifndef SLOT_0P5X1
    generate
    for (genvar i=0; i<NUM_NC_PADS; i++) begin : nc
        (* keep *)
        `gf180mcu_xxx_io__asig_5p0 pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS),
            `endif
            .ASIG5V (nc_PAD[i])
        );
    end
    endgenerate
`endif

`ifdef SLOT_0P5X1
    // =========================================================================
    // NORTH HALF: GNSS AFE rev.5c (UNCHANGED + East #22 VSS VDD isolation)
    // =========================================================================
    (* keep *)
    fill10_noVDD brk_w (
        `ifdef USE_POWER_PINS
        .DVSS   (DVSS),
        .VSS    (VSS)
        `endif
    );
    (* keep *)
    fill10_noVDD brk_e (
        `ifdef USE_POWER_PINS
        .DVSS   (DVSS),
        .VSS    (VSS)
        `endif
    );

    wire [`NUM_COBVDD_PADS-1:0] cob_vdd;
    wire cob_vdd_n;
    (* keep *)
    gf180mcu_gnss_io__afe_n afe_n_pad (
        `ifdef USE_POWER_PINS
        .VDDA   (VDDA),
        .VDDV   (VDDV),
        .VSS    (VSS),
        `endif
        .VDDC   (cob_vdd_n),
        .REFIN  (analog_PAD[0]),
        .AFCOUT (analog_PAD[1]),
        .RF     (rf_PAD)
    );
    generate
    for (genvar i=0; i<`NUM_COBVDD_PADS; i++) begin : cobvdd
        (* keep *)
        gf180mcu_gnss_io__vddx pad (
            `ifdef USE_POWER_PINS
            .VSS    (VSS),
            `endif
            .VDDX   (cob_vdd[i])
        );
        (* keep *)
        fill10_noVDD brk_a (
            `ifdef USE_POWER_PINS
            .DVSS   (DVSS),
            .VSS    (VSS)
            `endif
        );
        (* keep *)
        fill10_noVDD brk_b (
            `ifdef USE_POWER_PINS
            .DVSS   (DVSS),
            .VSS    (VSS)
            `endif
        );
    end
    endgenerate

    (* keep *)
    fill10_noVDD zone_brk_w (
        `ifdef USE_POWER_PINS
        .DVSS   (DVSS),
        .VSS    (VSS)
        `endif
    );
    (* keep *)
    fill10_noVDD zone_brk_e (
        `ifdef USE_POWER_PINS
        .DVSS   (DVSS),
        .VSS    (VSS)
        `endif
    );

    // GNSS southmost East VSS pad (#22, y=2485): isolated from south NE555 VDD_555 by gnss_south_brk_e (y=2430.5)
    // and fed on BOTH VDD and DVDD from GNSS VDD core ring via sup_vdd_es (y=2562.5) + sup_dvdd_es (y=2572.5)
    (* keep *)
    `gf180mcu_xxx_io__dvss gnss_dvss_e_s (
        `ifdef USE_POWER_PINS
        .DVDD   (DVDD),
        .DVSS   (DVSS),
        .VDD    (VDD),
        .VSS    (VSS)
        `endif
    );
    (* keep *)
    fill10_noVDD gnss_south_brk_e (
        `ifdef USE_POWER_PINS
        .DVSS   (DVSS),
        .VSS    (VSS)
        `endif
    );

    // GNSS supply fills: 5 segments (wa, wb, ea, eb, es), each supplying VDD and DVDD separately
    (* keep *) fill10_supplyVDD  sup_vdd_wa  (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_vdd_wb  (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_vdd_ea  (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_vdd_eb  (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_vdd_es  (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);

    (* keep *) fill10_supplyDVDD sup_dvdd_wa (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_dvdd_wb (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_dvdd_ea (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_dvdd_eb (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_dvdd_es (`ifdef USE_POWER_PINS .VDD(VDD), .DVDD(DVDD), .DVSS(DVSS), .VSS(VSS) `endif);

    (* keep *)
    `gf180mcu_xxx_io__asig_5p0 vctrl_pad (
        `ifdef USE_POWER_PINS
        .DVDD   (DVDD),
        .DVSS   (DVSS),
        .VDD    (VDD),
        .VSS    (VSS),
        `endif
        .ASIG5V (analog_PAD[2])
    );

    generate
    for (genvar i=0; i<5; i++) begin : tpad
        (* keep *)
        `gf180mcu_xxx_io__asig_5p0 pad (
            `ifdef USE_POWER_PINS
            .DVDD   (DVDD),
            .DVSS   (DVSS),
            .VDD    (VDD),
            .VSS    (VSS),
            `endif
            .ASIG5V (analog_PAD[3+i])
        );
    end
    endgenerate

    // =========================================================================
    // PROJECT 1 (South): ttgf-megabytebeat (ishikai-run3-rc5), isolated VDD_BB
    // =========================================================================
    wire bb_clk_c, bb_rst_n_c, bb_ena_c;
    wire bb_step_in_c, bb_step_mode_c, bb_t_reset_c;
    wire bb_grain_up_c, bb_grain_down_c;
    wire bb_adc_en_c, bb_needle_en_c, bb_track_up_c, bb_track_down_c;
    wire bb_vdd_hi, bb_vss_lo;

    // VDD_BB supply pad (#72 West y=509) and SW common GND pads (#4 South x=899, #69 West y=965)
    (* keep *) `gf180mcu_xxx_io__dvdd bb_dvdd_pad (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS) `endif);
    (* keep *) `gf180mcu_xxx_io__dvss bb_dvss_s   (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS) `endif);
    (* keep *) `gf180mcu_xxx_io__dvss bb_dvss_w   (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS) `endif);

    // 4 isolated VDD_BB ring segments (sw, mw, se, me), each with fill10_supplyVDD + fill10_supplyDVDD
    (* keep *) fill10_supplyVDD  sup_bb_vdd_sw  (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_bb_dvdd_sw (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_bb_vdd_mw  (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_bb_dvdd_mw (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_bb_vdd_se  (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_bb_dvdd_se (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_bb_vdd_me  (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_bb_dvdd_me (`ifdef USE_POWER_PINS .VDD(VDD_BB), .DVDD(VDD_BB), .DVSS(DVSS), .VSS(VSS) `endif);

    // Ring breaks separating VDD_BB from inductor TEG (West), SE GND #11 (East), and NE555 (East)
    (* keep *) fill10_noVDD bb_top_brk_w    (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_noVDD bb_se_vss_brk_e (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_noVDD bb_555_brk_e    (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS) `endif);

    // 6 analog DAC/audio/probe pads on South (#1..#3 = ua[5..3], #6..#8 = ua[2..0])
    generate
    for (genvar i=0; i<6; i++) begin : bb_ua
        (* keep *)
        `gf180mcu_xxx_io__asig_5p0 pad (
            `ifdef USE_POWER_PINS
            .DVDD   (VDD_BB),
            .DVSS   (DVSS),
            .VDD    (VDD_BB),
            .VSS    (VSS),
            `endif
            .ASIG5V (bb_ua_PAD[i])
        );
    end
    endgenerate

    // 12 digital input pads (all in VDD_BB domain; PU/PD driven strictly by macro's own vdd_bb_hi_s / vss_lo_s)
    // 2026-12-14: clk / rst_n also pulled down (PD=vdd_bb_hi_s) per megabytebeat handoff rev3 INT-P1-3
    (* keep *) `gf180mcu_xxx_io__in_s bb_clk_pad        (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_clk_c),        .PAD(bb_clk_PAD),        .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_rst_n_pad      (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_rst_n_c),      .PAD(bb_rst_n_PAD),      .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_ena_pad        (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_ena_c),        .PAD(bb_ena_PAD),        .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_step_in_pad    (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_step_in_c),    .PAD(bb_step_in_PAD),    .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_step_mode_pad  (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_step_mode_c),  .PAD(bb_step_mode_PAD),  .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_t_reset_pad    (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_t_reset_c),    .PAD(bb_t_reset_PAD),    .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_grain_up_pad   (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_grain_up_c),   .PAD(bb_grain_up_PAD),   .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_grain_down_pad (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_grain_down_c), .PAD(bb_grain_down_PAD), .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_adc_en_pad     (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_adc_en_c),     .PAD(bb_adc_en_PAD),     .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_needle_en_pad  (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_needle_en_c),  .PAD(bb_needle_en_PAD),  .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_track_up_pad   (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_track_up_c),   .PAD(bb_track_up_PAD),   .PU(bb_vss_lo), .PD(bb_vdd_hi));
    (* keep *) `gf180mcu_xxx_io__in_c bb_track_down_pad (`ifdef USE_POWER_PINS .DVDD(VDD_BB), .DVSS(DVSS), .VDD(VDD_BB), .VSS(VSS), `endif .Y(bb_track_down_c), .PAD(bb_track_down_PAD), .PU(bb_vss_lo), .PD(bb_vdd_hi));

    (* keep *)
    megabytebeat_macro i_megabytebeat (
        `ifdef USE_POWER_PINS
        .VDD_BB      (VDD_BB),
        .VSS         (VSS),
        `endif
        .clk         (bb_clk_c),
        .rst_n       (bb_rst_n_c),
        .ena         (bb_ena_c),
        .adc_en      (bb_adc_en_c),
        .needle_en   (bb_needle_en_c),
        .track_up    (bb_track_up_c),
        .track_down  (bb_track_down_c),
        .step_in     (bb_step_in_c),
        .step_mode   (bb_step_mode_c),
        .t_reset     (bb_t_reset_c),
        .grain_up    (bb_grain_up_c),
        .grain_down  (bb_grain_down_c),
        .ua          (bb_ua_PAD),
        .vdd_bb_hi_s (bb_vdd_hi),
        .vss_lo_s    (bb_vss_lo)
    );

    // =========================================================================
    // PROJECT 2 (Mid-East, above megabytebeat): NE555 timer, isolated VDD_555
    // =========================================================================
    // SE common GND pad (#11 East y=813): VDD/DVDD isolated from VDD_BB and fed from VDD_555!
    (* keep *) `gf180mcu_xxx_io__dvss n555_dvss_se  (`ifdef USE_POWER_PINS .DVDD(VDD_555), .DVSS(DVSS), .VDD(VDD_555), .VSS(VSS) `endif);
    (* keep *) `gf180mcu_xxx_io__dvdd n555_dvdd_pad (`ifdef USE_POWER_PINS .DVDD(VDD_555), .DVSS(DVSS), .VDD(VDD_555), .VSS(VSS) `endif);

    (* keep *) fill10_supplyVDD  sup_555_vdd_se  (`ifdef USE_POWER_PINS .VDD(VDD_555), .DVDD(VDD_555), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_555_dvdd_se (`ifdef USE_POWER_PINS .VDD(VDD_555), .DVDD(VDD_555), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyVDD  sup_555_vdd_e   (`ifdef USE_POWER_PINS .VDD(VDD_555), .DVDD(VDD_555), .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_supplyDVDD sup_555_dvdd_e  (`ifdef USE_POWER_PINS .VDD(VDD_555), .DVDD(VDD_555), .DVSS(DVSS), .VSS(VSS) `endif);

    generate
    for (genvar i=0; i<6; i++) begin : n555_sig
        (* keep *)
        `gf180mcu_xxx_io__asig_5p0 pad (
            `ifdef USE_POWER_PINS
            .DVDD   (VDD_555),
            .DVSS   (DVSS),
            .VDD    (VDD_555),
            .VSS    (VSS),
            `endif
            .ASIG5V (n555_sig_PAD[i])
        );
    end
    endgenerate

    (* keep *)
    ne555_core i_ne555 (
        `ifdef USE_POWER_PINS
        .vdd    (VDD_555),
        .vss    (VSS),
        `endif
        .reset  (n555_sig_PAD[0]),
        .out    (n555_sig_PAD[1]),
        .trig   (n555_sig_PAD[2]),
        .disch  (n555_sig_PAD[3]),
        .thresh (n555_sig_PAD[4]),
        .ctrl   (n555_sig_PAD[5])
    );

    // =========================================================================
    // PROJECT 3 (Center-West): Inductor TEG teg7p_L9_open_short_gr_open
    //   3x ESD-free pad_noEMC on West #61 (L9_P2), #60 (L9_P1), #59 (Kelvin VSS)
    // =========================================================================
    (* keep *) pad_noEMC ind_p2_pad  (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS), `endif .ASIG5V(ind_p2_PAD));
    (* keep *) pad_noEMC ind_p1_pad  (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS), `endif .ASIG5V(ind_p1_PAD));
    (* keep *) pad_noEMC ind_vss_pad (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS), `endif .ASIG5V(ind_vss_PAD));

    (* keep *)
    teg7p_L9_open_short_gr_open i_ind_teg (
        .VSS   (ind_vss_PAD),
        .L9_P1 (ind_p1_PAD),
        .L9_P2 (ind_p2_PAD)
    );

    // =========================================================================
    // TASK 4 (Center): 4 Silicon Arts (full-size, centered at x=968 um)
    // =========================================================================
    (* keep *) MA_KYUNGTAE art_ma_kyungtae ();
    (* keep *) PROPPY      art_proppy ();
    (* keep *) NORITSUNA   art_noritsuna ();
    (* keep *) ISHI        art_ishi ();

`else
    // Slot 0p5x0p5 fallback (unchanged)
    (* keep *) fill10_noVDD brk_aux_w (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_noVDD brk_aux_e (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *)
    gf180mcu_gnss_io__afe_aux afe_aux_pad (
        `ifdef USE_POWER_PINS
        .VDDA   (VDDA),
        .VDDV   (VDDV),
        .VSS    (VSS),
        `endif
        .REFIN  (analog_PAD[0]),
        .AFCOUT (analog_PAD[1])
    );
    (* keep *) fill10_noVDD brk_w (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *) fill10_noVDD brk_e (`ifdef USE_POWER_PINS .DVSS(DVSS), .VSS(VSS) `endif);
    (* keep *)
    gf180mcu_gnss_io__afe_rf afe_rf_pad (
        `ifdef USE_POWER_PINS
        .VDDA   (VDDA),
        .VDDV   (VDDV),
        .VSS    (VSS),
        `endif
        .VCTRL  (analog_PAD[2]),
        .RF     (rf_PAD)
    );
`endif

    // GNSS Core design
    chip_core #(
        .NUM_INPUT_PADS  (NUM_INPUT_PADS),
        .NUM_BIDIR_PADS  (NUM_BIDIR_PADS),
        .NUM_ANALOG_PADS (NUM_ANALOG_PADS)
    ) i_chip_core (
        `ifdef USE_POWER_PINS
        .VDD        (VDD),
        .VSS        (VSS),
        .VDDA       (VDDA),
        .VDDV       (VDDV),
        `endif
        .clk        (clk_PAD2CORE),
        .rst_n      (rst_n_PAD2CORE),
        .input_in   (input_PAD2CORE),
        .input_pu   (input_CORE2PAD_PU),
        .input_pd   (input_CORE2PAD_PD),
        .bidir_in   (bidir_PAD2CORE),
        .bidir_out  (bidir_CORE2PAD),
        .bidir_oe   (bidir_CORE2PAD_OE),
        .bidir_cs   (bidir_CORE2PAD_CS),
        .bidir_sl   (bidir_CORE2PAD_SL),
        .bidir_ie   (bidir_CORE2PAD_IE),
        .bidir_pu   (bidir_CORE2PAD_PU),
        .bidir_pd   (bidir_CORE2PAD_PD),
        .analog     (analog_PAD),
        .rfin       (rf_PAD)
    );

    // Do not remove, necessary for tapeout
    (* keep *) gf180mcu_ws_ip__qrcode_id qrcode_id ();
    (* keep *) gf180mcu_ws_ip__shuttle_id shuttle_id ();
    (* keep *) gf180mcu_ws_ip__project_id project_id ();
    (* keep *) gf180mcu_ws_ip__marker marker ();
    (* keep *) gf180mcu_ws_ip__logo wafer_space_logo ();

endmodule

`default_nettype wire
