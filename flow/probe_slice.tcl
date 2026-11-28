# For every slice that hosts a carry primitive, list its occupied BELs and
# the nets on each of its output pins.
#   vivado -mode batch -source probe_slice.tcl -tclargs <post_route.dcp> <out.txt>
set dcp [lindex $argv 0]
set out [lindex $argv 1]
open_checkpoint $dcp
set fh [open $out w]
set sites [lsort -unique [get_property LOC [get_cells -hier -filter {REF_NAME =~ CARRY*}]]]
foreach st $sites {
    puts $fh "== $st"
    foreach c [lsort [get_cells -of [get_sites $st]]] {
        puts $fh "   cell [get_property BEL $c] [get_property REF_NAME $c] $c"
    }
    foreach sp [lsort [get_site_pins -of [get_sites $st] -filter {DIRECTION == OUT}]] {
        set n [get_nets -quiet -of $sp]
        if {$n ne ""} { puts $fh "   out [lindex [split $sp /] 1] -> $n" }
    }
    foreach sp [lsort [get_site_pins -of [get_sites $st] -filter {DIRECTION == IN}]] {
        set pn [lindex [split $sp /] 1]
        if {[regexp {^[A-H]X$} $pn]} {
            set n [get_nets -quiet -of $sp]
            if {$n ne ""} { puts $fh "   in  $pn <- $n" }
        }
    }
}
close $fh
