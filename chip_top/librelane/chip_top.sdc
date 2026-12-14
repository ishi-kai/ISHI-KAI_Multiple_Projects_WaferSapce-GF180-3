current_design $::env(DESIGN_NAME)
set_units -time ns

set clock_port __VIRTUAL_CLK__
if { [info exists ::env(CLOCK_PORT)] } {
    set port_count [llength $::env(CLOCK_PORT)]

    if { $port_count == "0" } {
        puts "\[WARNING] No CLOCK_PORT found. A dummy clock will be used."
    } elseif { $port_count != "1" } {
        puts "\[WARNING] Multi-clock files are not currently supported by the base SDC file. Only the first clock will be constrained."
    }

    if { $port_count > "0" } {
        set ::clock_port [lindex $::env(CLOCK_PORT) 0]
    }
}

if { $::env(CLOCK_PORT) == $::env(CLOCK_NET) } {
    set port_args [get_ports $clock_port]
} else {
    # This should actually use CLOCK_PIN?
    set port_args [get_pins [lindex $::env(CLOCK_NET) 0]]
}

puts "\[INFO] Using clock $clock_port…"
create_clock {*}$port_args -name $clock_port -period $::env(CLOCK_PERIOD)

set input_delay_value [expr $::env(CLOCK_PERIOD) * $::env(IO_DELAY_CONSTRAINT) / 100]
set output_delay_value [expr $::env(CLOCK_PERIOD) * $::env(IO_DELAY_CONSTRAINT) / 100]
puts "\[INFO] Setting output delay to: $output_delay_value"
puts "\[INFO] Setting input delay to: $input_delay_value"

set_max_fanout $::env(MAX_FANOUT_CONSTRAINT) [current_design]
if { [info exists ::env(MAX_TRANSITION_CONSTRAINT)] } {
    set_max_transition $::env(MAX_TRANSITION_CONSTRAINT) [current_design]
}
if { [info exists ::env(MAX_CAPACITANCE_CONSTRAINT)] } {
    set_max_capacitance $::env(MAX_CAPACITANCE_CONSTRAINT) [current_design]
}

set clocks [get_clocks $clock_port]

# Bidirectional pads:
#   bidir_PAD[5]    = SDO (SPI readback, launched on falling edge of SCLK -> clk_PAD domain, multicycle 2/1)
#   bidir_PAD[0..4] = I_SIGN, I_MAG, Q_SIGN, Q_MAG, CLKOUT (analog macro fs_clk = 16.368 MHz domain -> constrained below)
set sdo_port [get_ports {bidir_PAD[5]}]
set_input_delay -min 0 -clock $clocks $sdo_port
set_input_delay -max $input_delay_value -clock $clocks $sdo_port
set_output_delay $output_delay_value -clock $clocks $sdo_port

# GNSS AFE: SDO (bidir_PAD[5]) is launched on the falling edge of SCLK and read by the SPI master
# on a later rising edge.  The readback is specified for SCLK <= 5 MHz (the chip runs at 3.3 V,
# below the 4.5 V of the slowest library corner), so the half-cycle check at CLOCK_PERIOD is
# relaxed by one period.
set_multicycle_path -setup 2 -to $sdo_port
set_multicycle_path -hold 1 -to $sdo_port

# Input-only pads
set clk_core_input_ports [get_ports { 
    rst_n_PAD
    input_PAD[*]
}] 

set_input_delay -min 0 -clock $clocks $clk_core_input_ports
set_input_delay -max $input_delay_value -clock $clocks $clk_core_input_ports

# GNSS AFE rev.5 (P2-4): CS_N rising edge latches the 24-bit SPI control word (ctl[23:0] in chip_core.sv).
# Define cs_n_clk explicitly (200 ns = 5 MHz max frame rate, async to clk_PAD and fs_clk) so ctl[23:0] and
# its clock net are properly constrained in STA.
set cs_pin [get_pins -quiet {inputs[1].pad/Y}]
if { [llength $cs_pin] } {
    create_clock $cs_pin -name cs_n_clk -period 200
    set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) [get_clocks cs_n_clk]
    set_clock_transition $::env(CLOCK_TRANSITION_CONSTRAINT) [get_clocks cs_n_clk]
} else {
    puts "\[WARNING] pin inputs[1].pad/Y not found: no cs_n_clk"
}

# GNSS AFE v2/rev.5: the automatic adjustments (AGC, VCO band) and IF output pads (bidir_PAD[0..4]) run on
# the ADC clock of the analog macro (CLKOUT, 16.368 MHz = 61.1 ns; 60 ns here).  Asynchronous to SCLK & CS_N.
set fs_pin [get_pins -quiet {i_chip_core.i_afe/CLKOUT}]
if { [llength $fs_pin] } {
    create_clock $fs_pin -name fs_clk -period 60
    if { [llength $cs_pin] } {
        set_clock_groups -asynchronous -group [get_clocks $clock_port] -group [get_clocks fs_clk] -group [get_clocks cs_n_clk]
    } else {
        set_clock_groups -asynchronous -group [get_clocks $clock_port] -group [get_clocks fs_clk]
    }
    set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) [get_clocks fs_clk]
    set_clock_transition $::env(CLOCK_TRANSITION_CONSTRAINT) [get_clocks fs_clk]
    # Constrain IF data & clock outputs (bidir_PAD[0..4]) relative to fs_clk (20% of 60 ns = 12 ns)
    set if_out_ports [get_ports {bidir_PAD[0] bidir_PAD[1] bidir_PAD[2] bidir_PAD[3] bidir_PAD[4]}]
    set_output_delay 12.0 -clock [get_clocks fs_clk] $if_out_ports
    set_input_delay -min 0 -clock [get_clocks fs_clk] $if_out_ports
    set_input_delay -max 12.0 -clock [get_clocks fs_clk] $if_out_ports
} else {
    puts "\[WARNING] pin i_chip_core.i_afe/CLKOUT not found: no fs_clk"
    if { [llength $cs_pin] } {
        set_clock_groups -asynchronous -group [get_clocks $clock_port] -group [get_clocks cs_n_clk]
    }
}

# Output load
set cap_load [expr $::env(OUTPUT_CAP_LOAD) / 1000.0]
puts "\[INFO] Setting load to: $cap_load"
set_load $cap_load [all_outputs]

puts "\[INFO] Setting clock uncertainty to: $::env(CLOCK_UNCERTAINTY_CONSTRAINT)"
set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) $clocks

puts "\[INFO] Setting clock transition to: $::env(CLOCK_TRANSITION_CONSTRAINT)"
set_clock_transition $::env(CLOCK_TRANSITION_CONSTRAINT) $clocks

puts "\[INFO] Setting timing derate to: $::env(TIME_DERATING_CONSTRAINT)%"
set_timing_derate -early [expr 1-[expr $::env(TIME_DERATING_CONSTRAINT) / 100]]
set_timing_derate -late [expr 1+[expr $::env(TIME_DERATING_CONSTRAINT) / 100]]

if { [info exists ::env(OPENLANE_SDC_IDEAL_CLOCKS)] && $::env(OPENLANE_SDC_IDEAL_CLOCKS) } {
    unset_propagated_clock [all_clocks]
} else {
    set_propagated_clock [all_clocks]
}

