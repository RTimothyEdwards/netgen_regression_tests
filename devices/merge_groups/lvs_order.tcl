set dir [file dirname [file normalize [info script]]]
lvs "$dir/order1.spice top" "$dir/order2.spice top" $dir/order.tcl order.out
lvs "$dir/swap1.spice top" "$dir/swap2.spice top" $dir/order.tcl swap.out
foreach n {2 3 4} {
    lvs "$dir/reduce1.spice top" "$dir/reduce$n.spice top" $dir/order.tcl reduce$n.out
}
