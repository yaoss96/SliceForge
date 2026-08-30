# =====================================================================
# DNNWeaver2 systolic array with a swapped multiplier.
#   vivado -mode batch -source vivado_accel.tcl -tclargs <run_dir> <part>
#          <period_ns> <src1> [src2 ...]
# Writes metrics.json and place.csv (per-cell placement tagged by PE).
# =====================================================================
set run_dir  [lindex $argv 0]
set part     [lindex $argv 1]
set period   [lindex $argv 2]
set srcs     [lrange $argv 3 end]

file mkdir $run_dir
create_project -in_memory -part $part

foreach s $srcs {
    if {[string match "*.vhd" $s] || [string match "*.vhdl" $s]} {
        read_vhdl $s
    } else {
        read_verilog $s
    }
}

set xdc $run_dir/timing.xdc
set fh [open $xdc w]
puts $fh "create_clock -period $period -name clk \[get_ports clk\]"
puts $fh "set_false_path -from \[get_ports -filter {DIRECTION == IN && NAME != clk}\]"
puts $fh "set_false_path -to \[all_outputs\]"
close $fh
read_xdc $xdc

# no DSP blocks: the point of the study is the soft multiplier
synth_design -top accel_top -part $part -max_dsp 0 -flatten_hierarchy none
opt_design
place_design
phys_opt_design
route_design
write_checkpoint -force $run_dir/post_route.dcp

proc count_prims {pattern} {
    return [llength [get_cells -hier -filter "REF_NAME =~ $pattern"]]
}
set n_carry [count_prims "CARRY4*"]
set n_ff    [count_prims "FD*"]
set n_dsp   [count_prims "DSP48*"]

set lut_sites {}
foreach c [get_cells -hier -filter {REF_NAME =~ LUT*}] {
    set bel [get_property BEL $c]
    set loc [get_property LOC $c]
    if {$bel eq "" || $loc eq ""} { continue }
    set pos [string range [lindex [split $bel "."] 1] 0 0]
    lappend lut_sites "$loc/$pos"
}
set n_lut [llength [lsort -unique $lut_sites]]

set sites_logic {}
foreach c [get_cells -hier -filter {REF_NAME =~ LUT* || REF_NAME =~ CARRY4* || REF_NAME =~ MUXF*}] {
    set loc [get_property LOC $c]
    if {[string match "SLICE_*" $loc]} { lappend sites_logic $loc }
}
set n_slice [llength [lsort -unique $sites_logic]]

set rr [get_timing_paths -delay_type max -max_paths 1 -nworst 1 \
            -from [all_registers] -to [all_registers]]
set wns [get_property SLACK $rr]
if {$wns eq ""} { set wns 0.0 }
set cpd [expr {$period - $wns}]
set levels [get_property LOGIC_LEVELS $rr]
if {$levels eq ""} { set levels 0 }

# ---- per-cell placement, tagged with the PE that owns it -------------
set fc [open $run_dir/place.csv w]
puts $fc "x,y,pe_m,pe_n,part"
foreach c [get_cells -hier -filter {REF_NAME =~ LUT* || REF_NAME =~ CARRY4* || REF_NAME =~ FD*}] {
    set loc [get_property LOC $c]
    if {![string match "SLICE_*" $loc]} { continue }
    regexp {SLICE_X(\d+)Y(\d+)} $loc -> xx yy
    set nm [get_property NAME $c]
    set m -1
    set n -1
    if {[regexp {LOOP_INPUT_FORWARD\[(\d+)\]\.LOOP_OUTPUT_FORWARD\[(\d+)\]} $nm -> mm nn]} {
        set m $mm
        set n $nn
    }
    if {[string match "*u_mult*" $nm]} {
        set part_tag mult
    } elseif {$m >= 0} {
        set part_tag pe
    } else {
        set part_tag glue
    }
    puts $fc "$xx,$yy,$m,$n,$part_tag"
}
close $fc

report_utilization -file $run_dir/utilization.rpt

set fj [open $run_dir/metrics.json w]
puts $fj "{"
puts $fj "  \"part\": \"$part\","
puts $fj "  \"period_ns\": $period,"
puts $fj "  \"lut\": $n_lut,"
puts $fj "  \"carry4\": $n_carry,"
puts $fj "  \"ff\": $n_ff,"
puts $fj "  \"dsp\": $n_dsp,"
puts $fj "  \"slice_logic\": $n_slice,"
puts $fj "  \"wns_ns\": $wns,"
puts $fj "  \"cpd_ns\": $cpd,"
puts $fj "  \"logic_levels\": $levels"
puts $fj "}"
close $fj
puts "SF_ACCEL lut=$n_lut carry4=$n_carry slice=$n_slice cpd=$cpd dsp=$n_dsp"
