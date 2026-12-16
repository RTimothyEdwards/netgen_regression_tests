# Devices merge in series and parallel, with a critical dimension for each
property default
foreach c {1 2} {
    property "-circuit$c unit" parallel enable
    property "-circuit$c unit" series enable
    property "-circuit$c unit" parallel {l critical}
    property "-circuit$c unit" parallel {w add}
    property "-circuit$c unit" series {w critical}
    property "-circuit$c unit" series {l add}
    property "-circuit$c unit" tolerance {l .01} {w .01}
    property "-circuit$c rm" series enable
    property "-circuit$c rm" parallel enable
}
