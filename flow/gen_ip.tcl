# Generate a Vivado Multiplier LogiCORE (mult_gen) instance built from LUTs only.
#   vivado -mode batch -source gen_ip.tcl -tclargs <out_dir> <part> <W> <goal>
# goal is Speed or Area.  PipeStages 0 keeps it combinational so it drops into
# the same registered wrapper every other design under test uses.
set out_dir [lindex $argv 0]
set part    [lindex $argv 1]
set W       [lindex $argv 2]
set goal    [lindex $argv 3]
set name    "mult_ip_${goal}_${W}"

file mkdir $out_dir
create_project -force ipprj $out_dir/prj -part $part
create_ip -name mult_gen -vendor xilinx.com -library ip -version 12.0 \
          -module_name $name -dir $out_dir

set_property -dict [list \
    CONFIG.PortAType {Unsigned} \
    CONFIG.PortAWidth $W \
    CONFIG.PortBType {Unsigned} \
    CONFIG.PortBWidth $W \
    CONFIG.Multiplier_Construction {Use_LUTs} \
    CONFIG.OptGoal $goal \
    CONFIG.Use_Custom_Output_Width {false} \
    CONFIG.PipeStages {0} \
    CONFIG.ClockEnable {false} \
] [get_ips $name]

generate_target {synthesis instantiation_template} [get_ips $name]
puts "SF_IP_XCI [get_property IP_FILE [get_ips $name]]"
puts "SF_IP_DONE"
