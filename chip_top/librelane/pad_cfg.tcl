# Copyright 2025 LibreLane Contributors
# (LibreLane's default pad_cfg.tcl + the GNSS_RING_BREAKS block)
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

source $::env(SCRIPTS_DIR)/openroad/common/set_global_connections.tcl
set_global_connections

puts "\[INFO\] Generating padring…"

set block [ord::get_db_block]
set units [$block getDefUnits]

# Round a micrometer value to nanometer
proc round_um_nm {value} {
    return [expr double(round($value * 1000)) / 1000]
}

# Pad Placement Algorithm
#
# For all sides:
#
# 1. Sum up all pad widths for the side
# 2. If that value is larger than the side, throw an error
# 3. Subtract that value from the side width
# 4. Divide this value with the number of pads for this side + 1
# 5. Round this value to the minimum site width (this is the spacing between pads)
# 6. Multiply this value with the number of pads for this side minus one, subtract this value from the side width
# 7. Divide this value by two, this is the spacing from pads to corners
# 8. Throw an error if this spacing is not a multiple of the minimum site width

set DIE_HEIGHT [expr {[lindex $::env(DIE_AREA) 3] - [lindex $::env(DIE_AREA) 1]}]
set DIE_WIDTH [expr {[lindex $::env(DIE_AREA) 2] - [lindex $::env(DIE_AREA) 0]}]

# Get pad and corner site
set pad_site [pad::find_site $::env(PAD_SITE_NAME)]
set pad_corner_site [pad::find_site $::env(PAD_CORNER_SITE_NAME)]

if { $pad_site == "NULL" } {
    puts stderr "\[ERROR\] No pad site $::env(PAD_SITE_NAME) found."
    exit 1
}

if { $pad_corner_site == "NULL" } {
    puts stderr "\[ERROR\] No pad corner site $::env(PAD_CORNER_SITE_NAME) found."
    exit 1
}

if { [$pad_site getClass] != "PAD" } {
    puts stderr "\[ERROR\] Wrong class for pad site $::env(PAD_SITE_NAME): [$pad_site getClass] (expected PAD)."
    exit 1
}

if { [$pad_corner_site getClass] != "PAD" } {
    puts stderr "\[ERROR\] Wrong class for pad corner site $::env(PAD_CORNER_SITE_NAME): [$pad_corner_site getClass] (expected PAD)."
    exit 1
}

set pad_site_width [expr double([$pad_site getWidth]) / $units]
set pad_site_height [expr double([$pad_site getHeight]) / $units]

set pad_corner_site_width [expr double([$pad_corner_site getWidth]) / $units]
set pad_corner_site_height [expr double([$pad_corner_site getHeight]) / $units]

puts "\[INFO\] $::env(PAD_SITE_NAME): $pad_site_width μm by $pad_site_height μm"
puts "\[INFO\] $::env(PAD_CORNER_SITE_NAME): $pad_corner_site_width μm by $pad_corner_site_height μm"

# Make IO sites
make_io_sites \
    -horizontal_site $::env(PAD_SITE_NAME) \
    -vertical_site $::env(PAD_SITE_NAME) \
    -corner_site $::env(PAD_CORNER_SITE_NAME) \
    -offset $::env(PAD_EDGE_SPACING) \
    -rotation_horizontal $::env(PAD_ROTATION_HORIZONTAL) \
    -rotation_vertical $::env(PAD_ROTATION_VERTICAL) \
    -rotation_corner $::env(PAD_ROTATION_CORNER)

set sides {PAD_SOUTH PAD_EAST PAD_NORTH PAD_WEST}
set vertical_sides [list PAD_EAST PAD_WEST]
set horizontal_sides [list PAD_SOUTH PAD_NORTH]
set row_names [dict create PAD_SOUTH IO_SOUTH PAD_EAST IO_EAST PAD_NORTH IO_NORTH PAD_WEST IO_WEST]

foreach side $sides {
    puts "Placing pads for $side…"
    set sum_of_cell_widths 0
    
    foreach inst_name $::env($side) {
        if { [set inst [$block findInst $inst_name]] == "NULL" } {
            puts stderr "\[ERROR\] No instance $inst_name found."
            exit 1
        }
        set master_name [[$inst getMaster] getName]
        
        # Convert to micrometer
        set width  [expr [[$inst getMaster] getWidth] / $units]
        set height [expr [[$inst getMaster] getHeight] / $units]
        
        puts "$master_name: $width $height"
        incr sum_of_cell_widths $width
    }

    puts "The sum of cell widths for $side: $sum_of_cell_widths"
    
    # Get the available space for the side
    set side_width 0
    if {[lsearch -exact $horizontal_sides $side] >= 0} {
        set horizontal_side_width [expr ($DIE_WIDTH - $::env(PAD_EDGE_SPACING) * 2 - $pad_corner_site_width * 2)]
        puts "horizontal_side_width: $horizontal_side_width"
        set side_width $horizontal_side_width
    }
    if {[lsearch -exact $vertical_sides $side] >= 0} {
        set vertical_side_width [expr ($DIE_HEIGHT - $::env(PAD_EDGE_SPACING) * 2 - $pad_corner_site_height * 2)]
        puts "vertical_side_width: $vertical_side_width"
        set side_width $vertical_side_width
    }
    
    if {$sum_of_cell_widths > $side_width} {
        puts "\[Error\] Sum of cell widths for $side is larger than the width of this side."
        exit 1
    }

    set space_for_fill [expr $side_width - $sum_of_cell_widths]
    puts "space_for_fill: $space_for_fill"

    set space_between_pads [expr $space_for_fill / ([llength $::env($side)] + 1)]
    puts "space_between_pads: $space_between_pads"

    # Round to PAD_SPACING_MULTIPLE
    set space_between_pads_multiple [round_um_nm [expr floor($space_between_pads / $::env(PAD_SPACING_MULTIPLE)) * $::env(PAD_SPACING_MULTIPLE)]]
    # GNSS AFE rev.5 (P1-3): PAD_NORTH groups 11 COB pads into 4 items (afe_aux_pad[2] + dvss + dvdd + afe_rf_pad[7]);
    # lock inter-block gap to the exact 29.0 um Wafer.Space 0p5x0p5 template pitch (104 - 75 = 29 um) so all 11 north
    # bondpad centers stay at 0.000 um offset from the COB mask.
    if {$side eq "PAD_NORTH" && [llength $::env($side)] == 4 && [$block findInst afe_aux_pad] != "NULL"} {
        set space_between_pads_multiple 29.0
    }
    puts "space_between_pads_multiple: $space_between_pads_multiple"

    # The spacing for the pads on the side (the remaining space)
    set space_side [round_um_nm [expr ($space_for_fill - $space_between_pads_multiple * ([llength $::env($side)] - 1)) / 2]]
    
    if { $space_side != [round_um_nm [expr floor($space_side / $pad_site_width) * $pad_site_width]] } {
        puts "\[Error\] The remaining area for the pads on the side ($space_side) is not divisible by the minimum site width (minimum filler: $pad_site_width)."
        exit 1
    }
    
    # Get the start position for each side
    set cur_pos 0.0
    if {[lsearch -exact $horizontal_sides $side] >= 0} {
        set cur_pos [expr $cur_pos + $space_side + $::env(PAD_EDGE_SPACING) + $pad_corner_site_width]
    }
    if {[lsearch -exact $vertical_sides $side] >= 0} {
        set cur_pos [expr $cur_pos + $space_side + $::env(PAD_EDGE_SPACING) + $pad_corner_site_height]
    }
    
    # For all instances
    foreach inst_name $::env($side) {
        if { [set inst [$block findInst $inst_name]] == "NULL" } {
            puts stderr "\[ERROR\] No instance $inst_name found."
            exit 1
        }
        set master_name [[$inst getMaster] getName]
        
        # Convert to micrometer
        set width  [expr [[$inst getMaster] getWidth] / $units]
        set height [expr [[$inst getMaster] getHeight] / $units]
        
        # Place the pads        
        place_pad -row [dict get $row_names $side] -location $cur_pos $inst_name -master $master_name
        
        # Increment current position
        set cur_pos [expr $cur_pos + $space_between_pads_multiple + $width]
    }
}

# GNSS AFE: DVDD / VDD ring breaks at the ends of the analog pad blocks (afe_aux_pad & afe_rf_pad, north side),
# in the gaps beside them; the rest of the gaps gets the normal fillers below
foreach {blk_name w_brk e_brk} {afe_aux_pad brk_aux_w brk_aux_e afe_rf_pad brk_w brk_e afe_n_pad brk_w brk_e} {
    if { [set afe [$block findInst $blk_name]] != "NULL" } {
        set bb [$afe getBBox]
        foreach {inst_name loc} [list $w_brk [expr double([$bb xMin]) / $units - 10.0] $e_brk [expr double([$bb xMax]) / $units]] {
            if { [set inst [$block findInst $inst_name]] == "NULL" } {
                puts stderr "\[ERROR\] No instance $inst_name found."
                exit 1
            }
            puts "\[INFO\] Placing ring break $inst_name at $loc"
            place_pad -row IO_NORTH -location $loc $inst_name -master [[$inst getMaster] getName]
        }
    }
}

# GNSS AFE slot 0p5x1: COB supply-rail pads (cobvdd[i].pad, foundry dvdd cell with its ring pins renamed) are cut off the
# DVDD / VDD ring: one fill10_noVDD at each end (cobvdd[i].brk_a / brk_b)
set die_w [expr {[lindex $::env(DIE_AREA) 2] - [lindex $::env(DIE_AREA) 0]}]
for {set i 0} {$i < 64} {incr i} {
    set pad [$block findInst "cobvdd\\\[$i\\\].pad"]
    if { $pad == "NULL" } { break }
    set bb [$pad getBBox]
    set x0 [expr double([$bb xMin]) / $units]; set x1 [expr double([$bb xMax]) / $units]
    set y0 [expr double([$bb yMin]) / $units]; set y1 [expr double([$bb yMax]) / $units]
    if { $x0 < 100 } { set row IO_WEST; set lo $y0; set hi $y1
    } elseif { $x1 > $die_w - 100 } { set row IO_EAST; set lo $y0; set hi $y1
    } elseif { $y0 < 100 } { set row IO_SOUTH; set lo $x0; set hi $x1
    } else { set row IO_NORTH; set lo $x0; set hi $x1 }
    foreach {suffix loc} [list brk_a [expr $lo - 10.0] brk_b $hi] {
        set inst [$block findInst "cobvdd\\\[$i\\\].$suffix"]
        if { $inst == "NULL" } { puts stderr "\[ERROR\] No instance cobvdd\[$i\].$suffix found."; exit 1 }
        puts "\[INFO\] Placing ring break cobvdd\[$i\].$suffix on $row at $loc"
        place_pad -row $row -location $loc "cobvdd\\\[$i\\\].$suffix" -master [[$inst getMaster] getName]
    }
}

# GNSS AFE slot 0p5x1: ring break between the design and the south part, below the southernmost pad of the design
# on the west (bidir[6], test clock REFCK, y = 2789) and on the east side (bidir[7], test clock FB, y = 2789).
foreach {brk padname row} [list zone_brk_w "bidir\\\[6\\\].pad" IO_WEST zone_brk_e "bidir\\\[7\\\].pad" IO_EAST] {
    set inst [$block findInst $brk]
    if { $inst == "NULL" } { continue }
    set pad [$block findInst $padname]
    if { $pad == "NULL" } { puts stderr "\[ERROR\] No instance $padname found."; exit 1 }
    set loc [expr double([[$pad getBBox] yMin]) / $units - 10.0]
    puts "\[INFO\] Placing ring break $brk on $row at $loc"
    place_pad -row $row -location $loc $brk -master [[$inst getMaster] getName]
}

# GNSS southmost East VSS (#22, y=2485): ring break below it at y=2430.5 (exact user r5c edit: yMin - 17.0)
if { [set inst [$block findInst gnss_south_brk_e]] != "NULL" } {
    set pad [$block findInst gnss_dvss_e_s]
    if { $pad == "NULL" } { puts stderr "\[ERROR\] No instance gnss_dvss_e_s found."; exit 1 }
    set loc [expr double([[$pad getBBox] yMin]) / $units - 17.0]
    puts "\[INFO\] Placing ring break gnss_south_brk_e on IO_EAST at $loc"
    place_pad -row IO_EAST -location $loc gnss_south_brk_e -master [[$inst getMaster] getName]
}

# Multi-project slot 0p5x1: ring breaks isolating VDD_BB from inductor TEG (West, above bb_grain_down_pad),
# from SE GND #11 (East, above bb_needle_en_pad), and from NE555 (East, above bb_track_down_pad)
foreach {brk padname row} [list \
        bb_top_brk_w    bb_grain_down_pad IO_WEST \
        bb_se_vss_brk_e bb_needle_en_pad  IO_EAST \
        bb_555_brk_e    bb_track_down_pad IO_EAST] {
    set inst [$block findInst $brk]
    if { $inst == "NULL" } { continue }
    set pad [$block findInst $padname]
    if { $pad == "NULL" } { puts stderr "\[ERROR\] No instance $padname found."; exit 1 }
    set loc [expr double([[$pad getBBox] yMax]) / $units]
    puts "\[INFO\] Placing ring break $brk on $row at $loc"
    place_pad -row $row -location $loc $brk -master [[$inst getMaster] getName]
}

# Supply fills (fill10_supplyVDD + fill10_supplyDVDD): one pair in EVERY isolated ring piece!
#   - GNSS north (5 segments): wa, wb, ea, eb, and es (East #22 gnss_dvss_e_s at y=2562.5/2572.5, exact user r5c edit)
#   - megabytebeat VDD_BB (4 segments): sw, mw, se, me
#   - NE555 VDD_555 (2 segments): se (#11 SE GND) and e (#15..#21 main NE555)
foreach {sup padname row off} [list \
        sup_vdd_wa      "dvdd_pads\\\[0\\\].pad" IO_WEST   36.5 sup_dvdd_wa      "dvdd_pads\\\[0\\\].pad" IO_WEST   46.5 \
        sup_vdd_ea      "dvdd_pads\\\[1\\\].pad" IO_EAST   36.5 sup_dvdd_ea      "dvdd_pads\\\[1\\\].pad" IO_EAST   46.5 \
        sup_vdd_wb      "dvss_pads\\\[0\\\].pad" IO_WEST -119.5 sup_dvdd_wb      "dvss_pads\\\[0\\\].pad" IO_WEST -109.5 \
        sup_vdd_eb      "dvss_pads\\\[1\\\].pad" IO_EAST -119.5 sup_dvdd_eb      "dvss_pads\\\[1\\\].pad" IO_EAST -109.5 \
        sup_vdd_es      gnss_dvss_e_s            IO_EAST   40.0 sup_dvdd_es      gnss_dvss_e_s            IO_EAST   50.0 \
        sup_bb_vdd_sw   bb_dvdd_pad              IO_WEST   20.0 sup_bb_dvdd_sw   bb_dvdd_pad              IO_WEST   30.0 \
        sup_bb_vdd_mw   bb_ena_pad               IO_WEST -122.0 sup_bb_dvdd_mw   bb_ena_pad               IO_WEST -112.0 \
        sup_bb_vdd_se   bb_adc_en_pad            IO_EAST   20.0 sup_bb_dvdd_se   bb_adc_en_pad            IO_EAST   30.0 \
        sup_bb_vdd_me   bb_track_up_pad          IO_EAST -122.0 sup_bb_dvdd_me   bb_track_up_pad          IO_EAST -112.0 \
        sup_555_vdd_se  n555_dvss_se             IO_EAST   20.0 sup_555_dvdd_se  n555_dvss_se             IO_EAST   30.0 \
        sup_555_vdd_e   n555_dvdd_pad            IO_EAST   20.0 sup_555_dvdd_e   n555_dvdd_pad            IO_EAST   30.0] {
    set inst [$block findInst $sup]
    if { $inst == "NULL" } { continue }
    set pad [$block findInst $padname]
    if { $pad == "NULL" } { puts stderr "\[ERROR\] No instance $padname found."; exit 1 }
    set loc [expr double([[$pad getBBox] yMax]) / $units + $off]
    puts "\[INFO\] Placing supply fill $sup on $row at $loc"
    place_pad -row $row -location $loc $sup -master [[$inst getMaster] getName]
}

puts "\[INFO\] Placing corner cells…"

# Place corner cells
place_corners $::env(PAD_CORNER)

puts "\[INFO\] Placing filler cells…"

# Place filler cells
if {!$::env(PAD_TRIM_ROWS) || ($::env(PAD_NORTH) ne "")} { place_io_fill -row IO_NORTH {*}$::env(PAD_FILLERS) }
if {!$::env(PAD_TRIM_ROWS) || ($::env(PAD_SOUTH) ne "")} { place_io_fill -row IO_SOUTH {*}$::env(PAD_FILLERS) }
if {!$::env(PAD_TRIM_ROWS) || ($::env(PAD_WEST) ne "")} { place_io_fill -row IO_WEST {*}$::env(PAD_FILLERS) }
if {!$::env(PAD_TRIM_ROWS) || ($::env(PAD_EAST) ne "")} { place_io_fill -row IO_EAST {*}$::env(PAD_FILLERS) }

puts "\[INFO\] Deleting corner cells (if required)…"

# Delete corner cells if required
if {$::env(PAD_TRIM_ROWS) && ($::env(PAD_NORTH) eq "") && ($::env(PAD_WEST) eq "")} { odb::dbInst_destroy [$block findInst IO_CORNER_NORTH_WEST_INST] }
if {$::env(PAD_TRIM_ROWS) && ($::env(PAD_NORTH) eq "") && ($::env(PAD_EAST) eq "")} { odb::dbInst_destroy [$block findInst IO_CORNER_NORTH_EAST_INST] }
if {$::env(PAD_TRIM_ROWS) && ($::env(PAD_SOUTH) eq "") && ($::env(PAD_WEST) eq "")} { odb::dbInst_destroy [$block findInst IO_CORNER_SOUTH_WEST_INST] }
if {$::env(PAD_TRIM_ROWS) && ($::env(PAD_SOUTH) eq "") && ($::env(PAD_EAST) eq "")} { odb::dbInst_destroy [$block findInst IO_CORNER_SOUTH_EAST_INST] }

puts "\[INFO\] Connecting ring signals…"

# Connect the ring signals
connect_by_abutment

# Multi-project slot 0p5x1: PDN_ENABLE_GLOBAL_CONNECTIONS is False so 13-openroad-floorplan does not
# prematurely bind isolated VDD_BB / VDD_555 / ind_* pad pins to GNSS VDD before 16-odb-setpowerconnections.
# Now register global connections for GNSS core standard cells ONLY (preserving all south-half domains!).
if { !$::env(PDN_ENABLE_GLOBAL_CONNECTIONS) } {
    puts "\[INFO\] Registering GNSS core global power connections (preserving isolated south-half domains)…"
    foreach power_pin $::env(SCL_POWER_PINS) {
        add_global_connection -net $::env(VDD_NET) -inst_pattern {^(?!IO_FILL_|IO_CORNER_|bb_|n555_|ind_|sup_bb_|sup_555_|cobvdd|i_megabytebeat|i_ne555|i_ind_teg|art_).*$} -pin_pattern "^${power_pin}$" -power
    }
    foreach ground_pin $::env(SCL_GROUND_PINS) {
        add_global_connection -net $::env(GND_NET) -inst_pattern {^(?!IO_FILL_|IO_CORNER_|bb_|n555_|ind_|sup_bb_|sup_555_|cobvdd|i_megabytebeat|i_ne555|i_ind_teg|art_).*$} -pin_pattern "^${ground_pin}$" -ground
    }
    global_connect -verbose
}

# Place bondpads (if needed)
if { [info exists ::env(PAD_BONDPAD_NAME)] } {
    puts "\[INFO\] Placing bondpads…"
    
    foreach side $sides {
        foreach inst_name $::env($side) {
            if { [set inst [$block findInst $inst_name]] == "NULL" } {
                puts stderr "\[ERROR\] No instance $inst_name found."
                exit 1
            }
            set master_name [[$inst getMaster] getName]

            dict for {master_regex offset} $::env(PAD_BONDPAD_OFFSETS) {
                set offset_x [lindex $offset 0]
                set offset_y [lindex $offset 1]
                
                if {[regexp $master_regex $master_name match]} {
                    puts "\[INFO\] Placing bondpad $::env(PAD_BONDPAD_NAME) for $inst_name of type $master_name at offset ($offset_x, $offset_y)…"
                    place_bondpad -bond $::env(PAD_BONDPAD_NAME) $inst_name -offset [list $offset_x $offset_y]
                }
            }
        }
    }
}

# Place io terminals (if needed)
if { [info exists ::env(PAD_PLACE_IO_TERMINALS)] } {
    puts "\[INFO\] Placing I/O terminals…"
    
    foreach side $sides {
        foreach inst_name $::env($side) {
            if { [set inst [$block findInst $inst_name]] == "NULL" } {
                puts stderr "\[ERROR\] No instance $inst_name found."
                exit 1
            }
            set master_name [[$inst getMaster] getName]
    
            # Try to find the master in PAD_PLACE_IO_TERMINALS
            foreach master_pin $::env(PAD_PLACE_IO_TERMINALS) {
            
                # Split the master name and the pin name
                set parts [split $master_pin /]
                set check_master_name [lindex $parts 0]
                set pin_name [lindex $parts 1]
                
                # Found a match, place the terminal
                if {$master_name == $check_master_name} {
                    place_io_terminals $inst_name/$pin_name
                    break
                }
            }
        }
    }
}

# Remove io rows to avoid causing confusion with the other tools
puts "\[INFO\] Removing I/O rows…"
remove_io_rows

