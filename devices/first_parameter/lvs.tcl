# The copies of the netlists with changed values are made by run.sh in the
# work directory.
set dir [file dirname [file normalize [info script]]]
lvs "$dir/layout.spice top" "$dir/schematic.spice top" nosetup same.out
lvs "$dir/layout.spice top" "changed.spice top" nosetup changed.out
lvs "$dir/nomodel.spice top" "nomodel_changed.spice top" nosetup nomodel.out
lvs "novalue.spice top" "$dir/schematic.spice top" $dir/value.tcl novalue.out
