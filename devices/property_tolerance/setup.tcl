# Tolerances given as integers for properties that are type double:
# "1" (100%) for unit_int and "0" (exact) for unit_zero.
permute default
property default
foreach side {1 2} {
    property "-circuit$side unit_int" tolerance {w 1}
    property "-circuit$side unit_zero" tolerance {w 0}
    foreach dev {unit_neg unit_ratio unit_zpar unit_znz} {
	property "-circuit$side $dev" tolerance {w 0.01}
    }
}
