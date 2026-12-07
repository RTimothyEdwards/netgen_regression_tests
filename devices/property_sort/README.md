# Series and parallel property ordering

Two devices have equal additive dimensions and critical dimensions of
0.300 and 0.305. Their symmetric relative difference is about 1.65%.
With a 1% tolerance, reversing these records must still pair 0.300
with 0.300 and 0.305 with 0.305. A sorter using half that difference
treats the two records as tied. The final property check then rejects
two identical circuits.

The parallel cases use length as the critical dimension and add widths.
The series cases use width as the critical dimension and add lengths.
Both use small synthetic devices and need no PDK.

The controls include an actual dimension change, secondary ordering
inside tolerance, the same comparison at zero tolerance, and three
values whose neighbors are close but whose endpoints differ by more
than the tolerance. The split parallel case also checks that addition
combines the correct widths. Moving width to the wrong length group
must still produce property errors even when the total stays the same.

The overlap case needs a valid pairing even though the primary values
fall into different tolerance groups on each side. In the reassignment
case, 0.302 can match either right record while 0.300 can only match
0.300. A choice that consumes 0.300 too soon must be reversible. The
negative control gives both left records only one compatible partner.
