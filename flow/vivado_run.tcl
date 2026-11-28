# =====================================================================
# Generic OOC-free implementation flow for combinational multiplier DUTs.
#   vivado -mode batch -source vivado_run.tcl -tclargs <run_dir> <top> <part> <period_ns> <src1> [src2 ...]
# Writes <run_dir>/metrics.json
# =====================================================================
set run_dir  [lindex $argv 0]
set top      [lindex $argv 1]
set part     [lindex $argv 2]
set period   [lindex $argv 3]
set runidx   [lindex $argv 4]
set srcs     [lrange $argv 5 end]
# SF_RUN_DIRECTIVES: implementation runs, identical for every design
set dirs {
    {Default        Default}
    {Explore        Explore}
    {ExtraNetDelay_high  NoTimingRelaxation}
}
set pair [lindex $dirs [expr {$runidx % [llength $dirs]}]]
set place_dir [lindex $pair 0]
set route_dir [lindex $pair 1]

file mkdir $run_dir
create_project -in_memory -part $part

foreach s $srcs {
    if {[string match "*.xci" $s]} {
        read_ip $s
    } elseif {[string match "*.vhd" $s] || [string match "*.vhdl" $s]} {
        read_vhdl $s
    } else {
        read_verilog $s
    }
}

# IP cores ship encrypted HDL, so they are synthesised out of context first
# and linked in; nothing else about the flow changes.
if {[llength [get_ips]] > 0} {
    generate_target all [get_ips]
    synth_ip [get_ips]
}

# ---- constraints -----------------------------------------------------
set xdc $run_dir/timing.xdc
set fh [open $xdc w]
puts $fh "create_clock -period $period -name clk \[get_ports clk\]"
puts $fh "set_false_path -from \[get_ports -filter {DIRECTION == IN && NAME != clk}\]"
puts $fh "set_false_path -to \[all_outputs\]"
close $fh
read_xdc $xdc

synth_design -top $top -part $part -flatten_hierarchy rebuilt -directive Default
opt_design
place_design -directive $place_dir
phys_opt_design
route_design -directive $route_dir

write_checkpoint -force $run_dir/post_route.dcp

# ---- metrics ---------------------------------------------------------
proc count_prims {pattern} {
    return [llength [get_cells -hier -filter "REF_NAME =~ $pattern"]]
}

set n_lutcell [count_prims "LUT*"]
set n_carry   [expr {[count_prims "CARRY4*"] + [count_prims "CARRY8*"]}]
set n_ff      [count_prims "FD*"]
set n_mux     [count_prims "MUXF*"]

# A LUT6/LUT5 pair sharing one BEL site (O6/O5 of the same LUT) must count once,
# so LUT area is measured in occupied LUT sites, not in LUT cells.
set lut_sites {}
foreach c [get_cells -hier -filter {REF_NAME =~ LUT*}] {
    set bel [get_property BEL $c]
    set loc [get_property LOC $c]
    if {$bel eq "" || $loc eq ""} { continue }
    # BEL looks like SLICEL.A6LUT ; keep the A/B/C/D position only
    set pos [string range [lindex [split $bel "."] 1] 0 0]
    lappend lut_sites "$loc/$pos"
}
set n_lut [llength [lsort -unique $lut_sites]]

# occupied slices = distinct SLICE sites hosting a placed leaf cell
set sites_all {}
set sites_logic {}
foreach c [get_cells -hier -filter {REF_NAME =~ LUT* || REF_NAME =~ CARRY4* || REF_NAME =~ CARRY8* || REF_NAME =~ MUXF* || REF_NAME =~ FD*}] {
    set loc [get_property LOC $c]
    if {![string match "SLICE_*" $loc]} { continue }
    lappend sites_all $loc
    if {![string match "FD*" [get_property REF_NAME $c]]} { lappend sites_logic $loc }
}
set n_slice_all   [llength [lsort -unique $sites_all]]
set n_slice_logic [llength [lsort -unique $sites_logic]]

# bounding box of the logic, in slice columns/rows: how tightly the design
# actually sits on the array
set xs {}
set ys {}
foreach loc [lsort -unique $sites_logic] {
    if {[regexp {SLICE_X(\d+)Y(\d+)} $loc -> xx yy]} {
        lappend xs $xx
        lappend ys $yy
    }
}
set bbox 0
if {[llength $xs] > 0} {
    set xs [lsort -integer $xs]
    set ys [lsort -integer $ys]
    set w [expr {[lindex $xs end] - [lindex $xs 0] + 1}]
    set h [expr {[lindex $ys end] - [lindex $ys 0] + 1}]
    set bbox [expr {$w * $h}]
}

set rr [get_timing_paths -delay_type max -max_paths 1 -nworst 1             -from [all_registers] -to [all_registers]]
set wns [get_property SLACK $rr]
if {$wns eq ""} { set wns 0.0 }
set fmax [expr {1000.0 / ($period - $wns)}]

# critical-path logic levels
set levels [get_property LOGIC_LEVELS $rr]
if {$levels eq ""} { set levels 0 }

report_utilization -file $run_dir/utilization.rpt
report_timing_summary -file $run_dir/timing.rpt
report_design_analysis -congestion -file $run_dir/congestion.rpt

# routing / congestion digest
set nets [llength [get_nets -hier]]

set fj [open $run_dir/metrics.json w]
puts $fj "{"
puts $fj "  \"top\": \"$top\","
puts $fj "  \"part\": \"$part\","
puts $fj "  \"period_ns\": $period,"
puts $fj "  \"run_idx\": $runidx,"
puts $fj "  \"lut\": $n_lut,"
puts $fj "  \"lut_cells\": $n_lutcell,"
puts $fj "  \"carry4\": $n_carry,"
puts $fj "  \"ff\": $n_ff,"
puts $fj "  \"muxf\": $n_mux,"
puts $fj "  \"slice_all\": $n_slice_all,"
puts $fj "  \"slice_logic\": $n_slice_logic,"
puts $fj "  \"wns_ns\": $wns,"
puts $fj "  \"fmax_mhz\": $fmax,"
puts $fj "  \"logic_levels\": $levels,"
puts $fj "  \"nets\": $nets,"
puts $fj "  \"bbox_slices\": $bbox"
puts $fj "}"
close $fj

puts "SF_METRICS $top lut=$n_lut carry4=$n_carry slice_all=$n_slice_all slice_logic=$n_slice_logic fmax=$fmax"
