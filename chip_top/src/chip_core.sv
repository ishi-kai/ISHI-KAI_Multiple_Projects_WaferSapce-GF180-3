// SPDX-FileCopyrightText: © 2026 GNSS AFE Authors
// SPDX-License-Identifier: Apache-2.0
//
// GNSS AFE rev.5 hybrid (GPS L1 C/A + Galileo E1) - digital core for the wafer.space gf180mcu 0p5x0p5 template.
//
//   * SPI control word (standard cells): 24-bit frame, mode 0, MSB first; bit i of the frame lands in sr[i]
//     (sr[0] = last bit sent).  On the rising edge of CS_N the frame is copied to ctl.  Reset (rst_n pad): 24'h008000.
//       ctl[5:0]   IG1A IG1B IG2A IG2B IG3A IG3B   IF gain codes (used while ctl[22] = 1)
//       ctl[7:6]   B0 B1                           VCO band      (used while ctl[23] = 1)
//       ctl[15:8]  AFC0..7                         AFC DAC (reset: mid scale)
//       ctl[16]    ICP2                            charge pump x 2 (used while ctl[23] = 1)
//       ctl[18:17] SC filter BW trim               00 = nominal (15u, BWK=1, BWN=0), 01 = wide (18u, BWK=0, BWN=0),
//                                                  10 = narrow (12u, BWK=1, BWN=1), 11 = nominal (BWK=1, BWN=0)
//       ctl[21:19] test select (2026-11-30; 000 after reset = normal operation)
//                    code  IF test bus (ATI / ATQ pads, probe pads)   DC mux (AMUX pad)
//                    000   off                                        VCM_BG (TIA common mode, 0.80 V)
//                    001   TIA output                                 VCM_BG
//                    010   off (no CBPF tap: its wiring unbalanced I / Q)  VTN (filter tuning voltage)
//                    011   VGA output (ADC input)                     VCM_GM (common mode of the Gm cells, 0.549 VDD)
//                    100   off                                        VTN
//                    101   off                                        VCM_GM
//                    110   off                                        VCO control voltage (as the VCTRL pad)
//                    111   quiet: IF taps off, FB / REFCK test clock pads disabled, AMUX clamped to VCM_BG (AM0=1)
//       ctl[22]    1 = IF gain from ctl[5:0],                 0 = AGC (automatic)
//       ctl[23]    1 = VCO band / ICP2 from ctl[7:6], ctl[16], 0 = selected from the control voltage (automatic)
//     After reset everything is automatic (continuous SC gm-C auto-tuner active in nominal 15-unit mode).
//   * Automatic adjustments, clocked by the ADC clock of the macro (CLKOUT, 16.368 MHz), one step per tick
//     (16383 clock periods = 1.0009 ms, from a 14-bit LFSR so that the logic has no activity at a fixed fraction of fs):
//       AGC      counts the MAG bits of I and Q during a tick; below 19.5 % the gain index goes up one step, above
//                46.9 % down one step (target 33 %; the window of 5.1 dB is wider than the largest gain step).
//                Gain index 0..9 -> codes (G1, G2, G3) = 000 100 200 300 310 320 330 331 332 333.
//       VCO      VC_HI / VC_LO of the macro (control voltage above / below the window), the same in two
//                ticks in a row: HI -> next band, or ICP2 = 1 in band 3; LO -> band before.  ICP2 = 0 when not HI.
//   * SPI readback (SDO): while CS_N is low, SDO shifts out, MSB first, the values in use:
//       [5:0] gain codes, [7:6] band, [15:8] AFC, [16] ICP2, [18:17] SC BW trim, [20:19] 00,
//       [21] 1 (continuous SC auto-tuner active), [22] AGC settled, [23] VCO control voltage in window.
//   * gnss_afe_analog_r5: the rev.5 hybrid analog hard macro (NC-LNA, complementary RF Gm, 25% passive sub-harmonic
//     mixer + I/Q TIA, 4th-order complex polyphase gm-C BPF with continuous SC master auto-tuner, I/Q VGA+DCOC,
//     4-stage Maneatis VCO + cross-coupled 50%-duty LO buffers, PLL, 2-bit preamp-StrongARM ADCs, 3x3 PNP BGR,
//     unit R-2R AFC DAC, window comparators, DNWELL triple-well isolation).

`default_nettype none

module chip_core #(
    parameter NUM_INPUT_PADS,
    parameter NUM_BIDIR_PADS,
    parameter NUM_ANALOG_PADS,
    parameter TRK_W = 8
    )(
    `ifdef USE_POWER_PINS
    inout  wire VDD,
    inout  wire VSS,
    inout  wire VDDA,      // analog supply (VDDA pads)
    inout  wire VDDV,      // VCO supply (VDDV pad)
    `endif

    input  wire clk,       // SCLK
    input  wire rst_n,     // reset (active low)

    input  wire [NUM_INPUT_PADS-1:0] input_in,
    output wire [NUM_INPUT_PADS-1:0] input_pu,
    output wire [NUM_INPUT_PADS-1:0] input_pd,

    input  wire [NUM_BIDIR_PADS-1:0] bidir_in,
    output wire [NUM_BIDIR_PADS-1:0] bidir_out,
    output wire [NUM_BIDIR_PADS-1:0] bidir_oe,
    output wire [NUM_BIDIR_PADS-1:0] bidir_cs,
    output wire [NUM_BIDIR_PADS-1:0] bidir_sl,
    output wire [NUM_BIDIR_PADS-1:0] bidir_ie,
    output wire [NUM_BIDIR_PADS-1:0] bidir_pu,
    output wire [NUM_BIDIR_PADS-1:0] bidir_pd,

    inout  wire [NUM_ANALOG_PADS-1:0] analog,
    inout  wire rfin                       // RF input (analog pad block)
);

    // ------------------------------------------------------------ pads
    // inputs: CS_N pulled up so that an open pin keeps the registers latched
    assign input_pu = 2'b10;
    assign input_pd = 2'b00;

    // bidir[4:0] are outputs, bidir[5] is SDO (driven while CS_N is low),
    // bidir[7:6] are the test clock outputs FB / REFCK (on except in the quiet test code)
    localparam NOUT = 5;
    localparam NTCK = NUM_BIDIR_PADS - NOUT - 1;      // 2
    wire sdo, sdo_oe, tck_oe;
    assign bidir_oe = {{NTCK{tck_oe}}, sdo_oe, {NOUT{1'b1}}};
    assign bidir_cs = '0;
    assign bidir_sl = '1;                              // slow slew on every output (less ground bounce)
    // SDO pad: input buffer off and pull-down always on (constants, so that only OE follows CS_N); the same on the
    // test clock pads (a disabled pad rests at 0)
    assign bidir_ie = '0;
    assign bidir_pu = '0;
    assign bidir_pd = {{(NTCK+1){1'b1}}, {NOUT{1'b0}}};

    wire sdi  = input_in[0];
    wire cs_n = input_in[1];

    // ------------------------------------------------------------ SPI registers
    logic [23:0] sr;          // shift stages
    logic [23:0] ctl;         // control word (see the header)

    logic _unused;
    assign _unused = &{bidir_in};

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            sr <= '0;
        else if (!cs_n)
            sr <= {sr[22:0], sdi};
    end

    always_ff @(posedge cs_n or negedge rst_n) begin
        if (!rst_n)
            ctl <= 24'h00_8000;   // AFC7 = 1, everything automatic, SC filter nominal (BWK=1, BWN=0)
        else
            ctl <= sr;
    end

    wire man_agc = ctl[22];
    wire man_vco = ctl[23];
    // test select (see the header): one-hot selects of the IF test bus taps and of the DC mux
    wire [2:0] tsel = ctl[21:19];
    wire ta_tia  = (tsel == 3'b001);
    wire ta_cbpf = 1'b0;      // spare select of the macro (TA1): there is no CBPF tap
    wire ta_vga  = (tsel == 3'b011);
    wire am_vcm  = (tsel == 3'b000) | (tsel == 3'b001) | (tsel == 3'b111);   // rev.5b: clamp AMUX to VCM_BG in quiet mode (111) so AMUX never floats
    wire am_vtn  = (tsel == 3'b010) | (tsel == 3'b100);
    wire am_vgm  = (tsel == 3'b011) | (tsel == 3'b101);
    wire am_vco  = (tsel == 3'b110);
    assign tck_oe = ~(tsel == 3'b111);
    // Continuous SC gm_master_r5 bandwidth trim: 00->(1,0) nominal 15u, 01->(0,0) wide 18u, 10->(1,1) narrow 12u, 11->(1,0) nominal
    wire bwk_use = ~(ctl[17] & ~ctl[18]);
    wire bwn_use = ctl[18] & ~ctl[17];

    // ------------------------------------------------------------ macro signals
    wire clkout, fb_t, ref_t;
    wire vc_hi;
    // Large gate receivers on VC_LO & ADC outputs (antenna-ratio guard for long macro Metal3 runs, kept by RSZ_DONT_TOUCH_* in config.yaml)
    wire vc_lo_m, vc_lo_n;
    wire i_sign_m, i_sign_n, i_mag_m, i_mag_n, q_sign_m, q_sign_n, q_mag_m, q_mag_n;
`ifdef SYNTHESIS
    (* keep *) gf180mcu_fd_sc_mcu7t5v0__inv_8 u_vc_lo_in  (.I(vc_lo_m),  .ZN(vc_lo_n));
    (* keep *) gf180mcu_fd_sc_mcu7t5v0__inv_8 u_isign_in  (.I(i_sign_m), .ZN(i_sign_n));
    (* keep *) gf180mcu_fd_sc_mcu7t5v0__inv_8 u_imag_in   (.I(i_mag_m),  .ZN(i_mag_n));
    (* keep *) gf180mcu_fd_sc_mcu7t5v0__inv_8 u_qsign_in  (.I(q_sign_m), .ZN(q_sign_n));
    (* keep *) gf180mcu_fd_sc_mcu7t5v0__inv_8 u_qmag_in   (.I(q_mag_m),  .ZN(q_mag_n));
`else
    assign vc_lo_n  = ~vc_lo_m;
    assign i_sign_n = ~i_sign_m;
    assign i_mag_n  = ~i_mag_m;
    assign q_sign_n = ~q_sign_m;
    assign q_mag_n  = ~q_mag_m;
`endif
    wire vc_lo  = ~vc_lo_n;
    wire i_sign = ~i_sign_n;
    wire i_mag  = ~i_mag_n;
    wire q_sign = ~q_sign_n;
    wire q_mag  = ~q_mag_n;
    wire fs = clkout;         // clock of the automatic adjustments

    // reset released synchronously to fs
    logic [1:0] frst;
    always_ff @(posedge fs or negedge rst_n) begin
        if (!rst_n) frst <= '0;
        else        frst <= {frst[0], 1'b1};
    end
    wire frst_n = frst[1];

    // synchronizers into the fs domain
    logic [4:0] sy0, sy1;
    always_ff @(posedge fs or negedge frst_n) begin
        if (!frst_n) begin
            sy0 <= '0; sy1 <= '0;
        end else begin
            sy0 <= {cs_n, man_vco, man_agc, vc_lo, vc_hi};
            sy1 <= sy0;
        end
    end
    wire hi_s = sy1[0], lo_s = sy1[1];
    wire man_agc_s = sy1[2], man_vco_s = sy1[3], csn_s = sy1[4];

    // ------------------------------------------------------------ tick (16383 periods)
    logic [13:0] lfsr;        // x^14 + x^13 + x^12 + x^2 + 1
    wire         tick = (lfsr == 14'h0001);

    always_ff @(posedge fs or negedge frst_n) begin
        if (!frst_n)
            lfsr <= 14'h0002;
        else
            lfsr <= {lfsr[12:0], lfsr[13] ^ lfsr[12] ^ lfsr[11] ^ lfsr[1]};
    end

    // ------------------------------------------------------------ AGC
    localparam logic [15:0] AGC_UP = 16'd6400;     // 19.5 % of 2 x 16383
    localparam logic [15:0] AGC_DN = 16'd15360;    // 46.9 %
    logic [1:0]  mag_n;       // MAG bits taken in the middle of the ADC period
    logic [15:0] acc;
    logic [3:0]  gi;          // gain index 0 .. 9
    logic        agc_ok;

    always_ff @(negedge fs) mag_n <= {q_mag, i_mag};

    always_ff @(posedge fs or negedge frst_n) begin
        if (!frst_n) begin
            acc <= '0; gi <= 4'd3; agc_ok <= 1'b0;
        end else if (tick) begin
            acc <= '0;
            if (man_agc_s)
                agc_ok <= 1'b0;
            else if (acc < AGC_UP && gi != 4'd9) begin
                gi <= gi + 4'd1; agc_ok <= 1'b0;
            end else if (acc > AGC_DN && gi != 4'd0) begin
                gi <= gi - 4'd1; agc_ok <= 1'b0;
            end else
                agc_ok <= 1'b1;
        end else
            acc <= acc + {14'd0, mag_n[0]} + {14'd0, mag_n[1]};
    end

    logic [5:0] g_auto;       // {IG3B, IG3A, IG2B, IG2A, IG1B, IG1A}
    always_comb begin
        case (gi)
            4'd0:    g_auto = 6'b00_00_00;
            4'd1:    g_auto = 6'b00_00_01;
            4'd2:    g_auto = 6'b00_00_10;
            4'd3:    g_auto = 6'b00_00_11;
            4'd4:    g_auto = 6'b00_01_11;
            4'd5:    g_auto = 6'b00_10_11;
            4'd6:    g_auto = 6'b00_11_11;
            4'd7:    g_auto = 6'b01_11_11;
            4'd8:    g_auto = 6'b10_11_11;
            default: g_auto = 6'b11_11_11;
        endcase
    end

    // ------------------------------------------------------------ VCO band and charge pump
    logic [1:0] band;
    logic       icp, hi_d, lo_d, inwin;

    always_ff @(posedge fs or negedge frst_n) begin
        if (!frst_n) begin
            band <= '0; icp <= 1'b0; hi_d <= 1'b0; lo_d <= 1'b0; inwin <= 1'b0;
        end else if (tick) begin
            hi_d  <= hi_s;
            lo_d  <= lo_s;
            inwin <= ~(hi_s | lo_s | hi_d | lo_d);
            if (!man_vco_s) begin
                if (hi_s && hi_d) begin
                    hi_d <= 1'b0;                       // two new ticks before the next step
                    if (band != 2'd3)
                        band <= band + 2'd1;
                    else
                        icp <= 1'b1;
                end else if (lo_s && lo_d) begin
                    lo_d <= 1'b0;
                    if (band != 2'd0)
                        band <= band - 2'd1;
                end
                if (!hi_s && !hi_d) icp <= 1'b0;
            end
        end
    end

    // ------------------------------------------------------------ values in use
    wire [5:0] g_use   = man_agc ? ctl[5:0] : g_auto;
    wire [1:0] b_use   = man_vco ? ctl[7:6] : band;
    wire       icp_use = man_vco ? ctl[16]  : icp;

    // ------------------------------------------------------------ readback
    // the automatic values are copied while CS_N is high and held during a frame
    logic [12:0] snap;        // vc_hi, vc_lo, inwin, agc_ok, icp, band, g_auto
    always_ff @(posedge fs or negedge frst_n) begin
        if (!frst_n)
            snap <= {2'b00, 2'b00, 1'b0, 2'b00, 6'b00_00_11};
        else if (csn_s)
            snap <= {hi_s, lo_s, inwin, agc_ok, icp, band, g_auto};
    end

    wire [23:0] rd = {snap[10:9],
                      1'b1,               // bit 21: continuous SC auto-tuner active
                      snap[12:11],        // bits 20:19: window comparator outputs VC_HI, VC_LO (2026-11-30, were 00)
                      ctl[18:17],         // bits 18:17 SC BW trim
                      man_vco ? ctl[16]  : snap[8],
                      ctl[15:8],
                      man_vco ? ctl[7:6] : snap[7:6],
                      man_agc ? ctl[5:0] : snap[5:0]};

    // bit counter cleared while CS_N is high, advanced on the falling edge of SCLK
    logic [4:0]  cnt;
    wire         cnt_rst_n = rst_n & ~cs_n;

    always_ff @(negedge clk or negedge cnt_rst_n) begin
        if (!cnt_rst_n)
            cnt <= '0;
        else if (cnt != 5'd24)
            cnt <= cnt + 5'd1;
    end

    assign sdo    = (cnt < 5'd24) ? rd[5'd23 - cnt] : 1'b0;
`ifdef SYNTHESIS
    // Strong driver for SDO pad OE (cs_n is a clock root so resizer skips sizing the OE inverter)
    (* keep *) gf180mcu_fd_sc_mcu7t5v0__inv_8 u_sdo_oe_inv (.I(cs_n), .ZN(sdo_oe));
`else
    assign sdo_oe = ~cs_n;
`endif

    // ------------------------------------------------------------ rev.5 analog macro
    gnss_afe_analog_r5 i_afe (
        `ifdef USE_POWER_PINS
        .VDDA   (VDDA),
        .VDDV   (VDDV),
        .VSS    (VSS),
        `endif
        .RFIN   (rfin),
        .REFIN  (analog[0]),
        .IG1A   (g_use[0]), .IG1B (g_use[1]),
        .IG2A   (g_use[2]), .IG2B (g_use[3]),
        .IG3A   (g_use[4]), .IG3B (g_use[5]),
        .B0     (b_use[0]), .B1   (b_use[1]),
        .AFC0   (ctl[8]),  .AFC1 (ctl[9]),  .AFC2 (ctl[10]), .AFC3 (ctl[11]),
        .AFC4   (ctl[12]), .AFC5 (ctl[13]), .AFC6 (ctl[14]), .AFC7 (ctl[15]),
        .ICP2   (icp_use),
        .BWK    (bwk_use), .BWN  (bwn_use),
        .TA0    (ta_tia),  .TA1  (ta_cbpf), .TA2  (ta_vga),
        .AM0    (am_vcm),  .AM1  (am_vtn),  .AM2  (am_vgm),  .AM3  (am_vco),
        .VC_HI  (vc_hi),   .VC_LO  (vc_lo_m),
        .I_SIGN (i_sign_m),
        .I_MAG  (i_mag_m),
        .Q_SIGN (q_sign_m),
        .Q_MAG  (q_mag_m),
        .CLKOUT (clkout),
        .AFCOUT (analog[1]),
        .VCTRL  (analog[2]),
        // test pads (2026-11-30): IF test bus I+ / Q+, DC mux, band gap, unit current; test clocks
        .ATI    (analog[3]),
        .ATQ    (analog[4]),
        .AMUX   (analog[5]),
        .VBGT   (analog[6]),
        .IBIAS  (analog[7]),
        .FBT    (fb_t),
        .REFT   (ref_t)
    );

    // bidir[6] = REFCK (west), bidir[7] = FB (east); both are inverted copies (one inverter in the macro)
    assign bidir_out = {fb_t, ref_t, sdo, clkout, q_mag, q_sign, i_mag, i_sign};

endmodule

`default_nettype wire
