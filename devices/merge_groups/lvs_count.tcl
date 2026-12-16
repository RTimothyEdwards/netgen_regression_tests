set dir [file dirname [file normalize [info script]]]
lvs "$dir/count1.spice top" "$dir/count2.spice top" $dir/count.tcl count.out
