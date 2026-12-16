set dir [file dirname [file normalize [info script]]]
lvs "$dir/layout.spice top" "$dir/schematic.spice top" $dir/setup.tcl errors.out -json
lvs "$dir/layout.spice top" "$dir/unmatched.spice top" $dir/setup.tcl unmatched.out
