# same.spice, changed.spice, and ac.spice are made by run.sh in the work directory.
set dir [file dirname [file normalize [info script]]]
lvs "$dir/input.spice top" "same.spice top" nosetup same.out
lvs "$dir/input.spice top" "changed.spice top" nosetup changed.out
lvs "$dir/input.spice top" "ac.spice top" nosetup ac.out
