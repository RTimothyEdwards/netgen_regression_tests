set dir [file dirname [file normalize [info script]]]
lvs "$dir/circuit1.spice top" "$dir/circuit2.spice top" $dir/setup.tcl comp.out
