# property_sort

Devices in parallel (or in series) whose properties are within tolerance
must match regardless of the order in which they appear in each netlist.

Two devices have equal additive dimensions and critical dimensions of
0.300 and 0.305.  Their symmetric relative difference is about 1.65%, so
with a 1% tolerance they are different devices, and reversing their order
in one netlist must still pair 0.300 with 0.300 and 0.305 with 0.305.
Netgen sorted the records using half of that difference, so it treated the
two records as tied, and the final property check then rejected two
identical circuits.  The sorting routines also did not give qsort() a
consistent ordering, and because "within tolerance" is not transitive,
even a consistent sort of each netlist on its own can pair the wrong
records.  Netgen now first tries to pair the records one-to-one using the
normal property check, and the sort no longer compares with a tolerance.

The parallel cases use length as the critical dimension and add widths.
The series cases use width as the critical dimension and add lengths.
The netlists are written by `lvs.tcl` from the lists of dimensions given
in `run.sh`, using an undefined (black-box) device, so no PDK is needed.

The cases (all for both parallel and series, except the last two):

- `reversed`:  the two devices above, in opposite order.
- `unequal`:  an actual difference in dimension (must fail).
- `secondary`:  ordering by the additive dimension within tolerance.
- `exact`:  the same comparison with zero tolerance (must fail).
- `overlap`:  a valid pairing exists although the critical dimensions fall
  into different tolerance groups in each netlist.
- `reassign`:  0.302 can match either record in the other netlist, but
  0.300 can only match 0.300, so a choice that uses 0.300 too soon must
  be undone.
- `no_reuse`:  both records have only the same one compatible partner
  (must fail).
- `chain_equal`, `chain`:  three values whose neighbors are within
  tolerance but whose ends are not.
- `split` (parallel only):  widths are added within the correct length
  group.
- `redistributed` (parallel only):  width moved to the wrong length group
  must fail, even though the total width is the same.

Fixed in netgen 1.5.336.
