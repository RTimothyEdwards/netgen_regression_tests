# Each pair gives the critical dimension and the additive dimension.
proc write_netlist {path pairs} {
    set f [open $path w]
    puts $f "* Property sorting"
    if {$::env(SORT_MODE) eq "parallel"} {
        puts $f ".subckt top d g s b"
        set i 0
        foreach pair $pairs {
            lassign $pair l w
            puts $f "X[incr i] d g s b unit l=$l w=$w"
        }
    } else {
        puts $f ".subckt top a b"
        set prev a
        set i 0
        foreach pair $pairs {
            lassign $pair w l
            incr i
            set next [expr {$i == [llength $pairs] ? "b" : "n$i"}]
            puts $f "X$i $prev $next unit w=$w l=$l"
            set prev $next
        }
    }
    puts $f ".ends top"
    close $f
}

set dir [file dirname [file normalize [info script]]]
write_netlist left.spice $::env(SORT_LEFT)
write_netlist right.spice $::env(SORT_RIGHT)
lvs {left.spice top} {right.spice top} $dir/setup.tcl comp.out
