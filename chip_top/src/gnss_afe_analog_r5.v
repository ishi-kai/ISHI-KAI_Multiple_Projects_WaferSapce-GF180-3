// Black-box view of the rev.5 hybrid analog hard macro (layout: ../../layout/gds/gnss_afe_analog_r5.gds).
`default_nettype none
(* blackbox *)
module gnss_afe_analog_r5 (
    `ifdef USE_POWER_PINS
    inout  wire VDDA,       // analog supply (named VDDA so that the global VDD hook leaves it alone)
    inout  wire VDDV,       // VCO supply (own pad, external low-noise LDO)
    inout  wire VSS,
    `endif
    inout  wire RFIN,
    inout  wire REFIN,
    input  wire IG1A, input wire IG1B, input wire IG2A, input wire IG2B,
    input  wire IG3A, input wire IG3B, input wire B0, input wire B1,
    input  wire AFC0, input wire AFC1, input wire AFC2, input wire AFC3,
    input  wire AFC4, input wire AFC5, input wire AFC6, input wire AFC7,
    input  wire ICP2,
    input  wire BWK, input wire BWN,                                           // continuous SC gm_master_r5 bandwidth trim (10=nom 15u, 00=wide 18u, 11=narrow 12u)
    output wire VC_HI, output wire VC_LO,                                      // VCO control voltage above / below the window
    output wire I_SIGN,
    output wire I_MAG,
    output wire Q_SIGN,
    output wire Q_MAG,
    output wire CLKOUT,
    inout  wire AFCOUT,
    inout  wire VCTRL,
    // test ports (2026-11-30): one-hot selects of the IF test bus (TIA / CBPF / VGA tap) and of the DC mux
    // (VCM_BG / VTN / VCM_GM / VCO control voltage); analog test outputs for the bond pads; test clocks (inverted)
    input  wire TA0, input wire TA1, input wire TA2,
    input  wire AM0, input wire AM1, input wire AM2, input wire AM3,
    inout  wire ATI, inout wire ATQ, inout wire AMUX, inout wire VBGT, inout wire IBIAS,
    output wire FBT, output wire REFT
);
endmodule
`default_nettype wire
