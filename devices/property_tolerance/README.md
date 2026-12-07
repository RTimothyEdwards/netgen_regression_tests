# property_tolerance

Checks of the tolerance used when comparing device properties.  Each
device class in `circuit1.spice` and `circuit2.spice` checks one case:

- `unit_int`:  a tolerance given as an integer ("1", meaning 100%) for a
  property of type double.  Netgen set only the integer value of the
  tolerance, so the double value used for the comparison was not
  initialized.  W=1 and W=1.5 (difference 40%) must match.
- `unit_zero`:  the same with a tolerance of "0" (exact match).  W=1 and
  W=1.001 must not match, and the cutoff must be reported as 0%.
- `unit_neg`:  negative values.  The relative difference was divided by
  the sum of the values without taking its absolute value, so it was
  negative for two negative values, and any two negative values matched.
  W=-1 and W=-2 must not match within 1%.
- `unit_ratio`:  the report of a property difference.  Besides the
  symmetric relative difference used for the comparison ("delta"), which
  does not depend on which circuit is which, the value in circuit 2 is
  reported relative to circuit 1.  W=1 and W=2 are reported as
  "circuit2 = 200% of circuit1; delta=66.7%".
- `unit_zpar`:  two parallel devices with W=0 in circuit 1, and one with
  W=0 and M=2 in circuit 2.  The relative difference of two values of
  zero was 0/0 (not a number), so the two devices were not merged, and
  the circuits did not match.  Two values of zero are now equal.
- `unit_znz`:  W=0 and W=0.5 must not match (a difference of 200%).

Fixed in netgen 1.5.336.
