# Read the verilog first, so that netgen makes placeholder cells for "mid"
# and "sub" (with the pins in the order of the verilog instances) before
# the SPICE definitions are read.
set dir [file dirname [file normalize [info script]]]
set c1 [readnet spice $dir/layout.spice]
set c2 [readnet verilog $dir/top.v]
readnet spice $dir/cells.spice $c2
lvs "$c1 top" "$c2 top" nosetup verilog_first.out
