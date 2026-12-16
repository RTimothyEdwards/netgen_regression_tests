set dir [file dirname [file normalize [info script]]]
lvs "$dir/nested1.spice top" "$dir/nested2.spice top" $dir/nested.tcl nested.out
