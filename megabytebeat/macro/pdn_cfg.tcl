# Custom LibreLane PDN script for megabytebeat_macro (pure-passive R-2R macros).
# Identical to LibreLane's openroad/common/pdn_cfg.tcl except without the default
# `-macro` PDN grid: OpenROAD in LibreLane 3.1 skips creating the empty `macro`
# grid when every macro is pure-passive (no PG pins, [PDN-0231]) and then errors
# on `add_pdn_connect -grid macro` ([PDN-0217]).

source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
source $::env(SCRIPTS_DIR)/openroad/common/set_global_connections.tcl
set_global_connections

set secondary []
foreach vdd $::env(VDD_NETS) gnd $::env(GND_NETS) {
    if { $vdd != $::env(VDD_NET)} {
        lappend secondary $vdd

        set db_net [[ord::get_db_block] findNet $vdd]
        if {$db_net == "NULL"} {
            set net [odb::dbNet_create [ord::get_db_block] $vdd]
            $net setSpecial
            $net setSigType "POWER"
        }
    }

    if { $gnd != $::env(GND_NET)} {
        lappend secondary $gnd

        set db_net [[ord::get_db_block] findNet $gnd]
        if {$db_net == "NULL"} {
            set net [odb::dbNet_create [ord::get_db_block] $gnd]
            $net setSpecial
            $net setSigType "GROUND"
        }
    }
}

set_voltage_domain -name CORE -power $::env(VDD_NET) -ground $::env(GND_NET) \
    -secondary_power $secondary

set arg_list [list]
if { $::env(PDN_ENABLE_PINS) } {
    lappend arg_list -pins "$::env(PDN_VERTICAL_LAYER) $::env(PDN_HORIZONTAL_LAYER)"
}

define_pdn_grid \
    -name stdcell_grid \
    -starts_with POWER \
    -voltage_domain CORE \
    {*}$arg_list

set arg_list [list]
append_if_equals arg_list PDN_EXTEND_TO "core_ring" -extend_to_core_ring
append_if_equals arg_list PDN_EXTEND_TO "boundary" -extend_to_boundary

add_pdn_stripe \
    -grid stdcell_grid \
    -layer $::env(PDN_VERTICAL_LAYER) \
    -width $::env(PDN_VWIDTH) \
    -pitch $::env(PDN_VPITCH) \
    -offset $::env(PDN_VOFFSET) \
    -spacing $::env(PDN_VSPACING) \
    -starts_with POWER \
    {*}$arg_list

add_pdn_stripe \
    -grid stdcell_grid \
    -layer $::env(PDN_HORIZONTAL_LAYER) \
    -width $::env(PDN_HWIDTH) \
    -pitch $::env(PDN_HPITCH) \
    -offset $::env(PDN_HOFFSET) \
    -spacing $::env(PDN_HSPACING) \
    -starts_with POWER \
    {*}$arg_list

add_pdn_connect \
    -grid stdcell_grid \
    -layers "$::env(PDN_VERTICAL_LAYER) $::env(PDN_HORIZONTAL_LAYER)"

if { $::env(PDN_ENABLE_RAILS) == 1 } {
    add_pdn_stripe \
        -grid stdcell_grid \
        -layer $::env(PDN_RAIL_LAYER) \
        -width $::env(PDN_RAIL_WIDTH) \
        -followpins

    add_pdn_connect \
        -grid stdcell_grid \
        -layers "$::env(PDN_RAIL_LAYER) $::env(PDN_VERTICAL_LAYER)"
}

if { $::env(PDN_CORE_RING) == 1 } {
    set arg_list [list]
    append_if_flag arg_list PDN_CORE_RING_ALLOW_OUT_OF_DIE -allow_out_of_die
    append_if_flag arg_list PDN_CORE_RING_CONNECT_TO_PADS -connect_to_pads
    append_if_equals arg_list PDN_EXTEND_TO "boundary" -extend_to_boundary

    add_pdn_ring \
        -grid stdcell_grid \
        -layers "$::env(PDN_VERTICAL_LAYER) $::env(PDN_HORIZONTAL_LAYER)" \
        -widths "$::env(PDN_CORE_RING_VWIDTH) $::env(PDN_CORE_RING_HWIDTH)" \
        -spacings "$::env(PDN_CORE_RING_VSPACING) $::env(PDN_CORE_RING_HSPACING)" \
        -core_offset "$::env(PDN_CORE_RING_VOFFSET) $::env(PDN_CORE_RING_HOFFSET)" \
        {*}$arg_list
}

# Connect self-contained active ADC macros' horizontal Metal3 VDD/VSS stripes to the
# top-level vertical Metal4 PDN grid (leaving pure-passive r2r_ladder_8bit DACs untouched).
define_pdn_grid \
    -macro \
    -name adc_macro \
    -cells "sc_adc_ramp_1ch_8b" \
    -starts_with POWER \
    -halo "$::env(PDN_HORIZONTAL_HALO) $::env(PDN_VERTICAL_HALO)"

add_pdn_connect \
    -grid adc_macro \
    -layers "Metal3 $::env(PDN_VERTICAL_LAYER)"


# Pin pre-validated DAC clkbuf_20 driver stdcells as FIRM
# (after CutRows & TapEndcapInsertion, before GlobalPlacement / DetailedPlacement)
set _blk [ord::get_db_block]
set _dbu [$_blk getDefUnits]
set _pinned_cnt 0
foreach _entry {
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[7].u_buf 31.36 82.32 R180}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.u_term 31.36 90.16 R180}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[6].u_buf 31.36 98.0 R180}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[0].u_buf 50.96 86.24 MY}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[5].u_buf 31.36 105.84 R180}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[1].u_buf 31.36 113.68 R180}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[4].u_buf 50.96 101.92 MY}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[2].u_buf 70.56 82.32 R180}
    {u_megabytebeat.__dac__r2r_dac_8bit_map_r2r_dac_8bit_call_inst.gen_drv[3].u_buf 31.36 121.52 R180}
} {
    lassign $_entry _name _x _y _ori
    set _inst [$_blk findInst $_name]
    if {$_inst eq "NULL"} {
        regsub -all {([\[\]])} $_name {\\\1} _esc
        set _inst [$_blk findInst $_esc]
    }
    if {$_inst eq "NULL"} {
        error "Pinned stdcell instance not found: $_name"
    }
    $_inst setOrient $_ori
    $_inst setLocation [expr {int(round($_x * $_dbu))}] [expr {int(round($_y * $_dbu))}]
    $_inst setPlacementStatus "FIRM"
    incr _pinned_cnt
}
puts "\[INFO\] Pinned $_pinned_cnt analog stdcells as FIRM."
