# Compare each netlist using CDL model names against the one using plain
# model names (no setup file).  The other netlists are copies made by
# run.sh in the work directory.
set dir [file dirname [file normalize [info script]]]
foreach name {wrapped value_first override} {
    lvs "$dir/plain.spice top" "$dir/$name.spice top" nosetup $name.out
}
foreach name {other_r other_c other_l value_l} {
    lvs "$dir/plain.spice top" "$name.spice top" nosetup $name.out
}
