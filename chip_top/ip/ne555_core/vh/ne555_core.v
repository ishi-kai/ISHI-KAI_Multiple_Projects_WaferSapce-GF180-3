(* blackbox *)
module ne555_core (
`ifdef USE_POWER_PINS
    inout vdd,
    inout vss,
`endif
    inout thresh,
    inout trig,
    inout ctrl,
    inout reset,
    inout disch,
    inout out
);
endmodule
