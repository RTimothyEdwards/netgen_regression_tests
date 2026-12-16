property default
foreach side {1 2} {
    property "-circuit$side unit" tolerance {l 0.01} {w 0.01}
}
