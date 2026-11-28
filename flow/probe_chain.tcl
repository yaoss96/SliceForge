# Inspect how a routed checkpoint realises SliceForge chain sites: which
# slice pins carry the majority bits (O5) and the chain sums out of a slice.
#   vivado -mode batch -source probe_chain.tcl -tclargs <post_route.dcp> <out.txt>
set dcp [lindex $argv 0]
set out [lindex $argv 1]
open_checkpoint $dcp
set fh [open $out w]
puts $fh "LUT cells: [llength [get_cells -hier -filter {REF_NAME =~ LUT*}]]"
foreach pat {*ch*_m *sum*} {
    puts $fh "== nets $pat"
    foreach n [get_nets -hier -filter "NAME =~ $pat"] {
        set drv [get_pins -quiet -of $n -filter {DIRECTION == OUT && IS_LEAF}]
        set info ""
        if {$drv ne ""} {
            set dc [get_cells -of $drv]
            set info "[get_property REF_NAME $dc]:[get_property REF_PIN_NAME $drv]@[get_property LOC $dc]/[get_property BEL $dc]"
        }
        set sp [get_site_pins -quiet -of $n]
        set nl [llength [get_pins -quiet -of $n -filter {DIRECTION == IN && IS_LEAF}]]
        puts $fh "  $n drv=$info loads=$nl sitepins={$sp}"
    }
}
close $fh
