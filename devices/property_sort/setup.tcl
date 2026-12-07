permute default
property default
property parallel none

foreach side {1 2} {
    set dev "-circuit$side unit"
    if {$::env(SORT_MODE) eq "parallel"} {
        property $dev parallel {l critical}
        property $dev parallel {w add}
    } else {
        property $dev series {w critical}
        property $dev series {l add}
    }
    set tol $::env(SORT_TOL)
    property $dev tolerance [list l $tol] [list w $tol]
}
