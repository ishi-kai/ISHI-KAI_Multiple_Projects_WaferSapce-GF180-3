// Simulation-only stand-in for the rev.5 hybrid analog hard macro.
`timescale 1ns/1ps
`default_nettype none
module gnss_afe_analog_r5 (
    `ifdef USE_POWER_PINS
    inout  wire VDDA,
    inout  wire VDDV,
    inout  wire VSS,
    `endif
    inout  wire RFIN,
    inout  wire REFIN,
    input  wire IG1A, input wire IG1B, input wire IG2A, input wire IG2B,
    input  wire IG3A, input wire IG3B, input wire B0, input wire B1,
    input  wire AFC0, input wire AFC1, input wire AFC2, input wire AFC3,
    input  wire AFC4, input wire AFC5, input wire AFC6, input wire AFC7,
    input  wire ICP2,
    input  wire BWK, input wire BWN,
    output wire VC_HI, output wire VC_LO,
    output wire I_SIGN,
    output wire I_MAG,
    output wire Q_SIGN,
    output wire Q_MAG,
    output wire CLKOUT,
    inout  wire AFCOUT,
    inout  wire VCTRL,
    // test ports (2026-11-30)
    input  wire TA0, input wire TA1, input wire TA2,
    input  wire AM0, input wire AM1, input wire AM2, input wire AM3,
    inout  wire ATI, inout wire ATQ, inout wire AMUX, inout wire VBGT, inout wire IBIAS,
    output wire FBT, output wire REFT
);
    // test clocks: inverted copies in the macro (here: the sample clock); the selects come back on the analog test pins
    // as logic levels so that the test bench can see the decode of ctl[21:19]
    assign ATI  = TA0;
    assign ATQ  = TA1 | TA2;
    assign AMUX = AM0;
    assign VBGT = AM1 | AM3;
    assign IBIAS = AM2;
    assign I_SIGN = AFC0;
    assign I_MAG  = AFC1;
    assign Q_SIGN = AFC2;
    assign Q_MAG  = AFC3;
    reg ck = 1'b0;
    always #30.548 ck = ~ck;
    assign CLKOUT = ck;
    assign FBT  = ~ck;
    assign REFT = ~ck;
    assign VC_HI  = AFC5;
    assign VC_LO  = AFC6;
endmodule
`default_nettype wire
