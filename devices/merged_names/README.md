# merged_names

Devices in series or parallel are merged into one instance, which keeps
the name of one of them.  The names of all of the merged devices must be
kept, so that errors can be traced back to the devices in the netlist.

In `errors`, the layout has individual devices and the schematic has some
errors:

- The third of three parallel nmos devices has a different width.  The
  error must name that device (`nmos:3`), not the instance that the three
  were merged into (`nmos:1`).  The same applies to the third of three
  resistors in series.
- Ten identical pmos devices are combined into one with `M=10`.  The report
  lists the names of the first eight.
- Devices in a subcircuit that is flattened have the name of the
  subcircuit instance in front of their own.

With `-json`, the entry `merged` has, for each circuit, the instances that
devices were merged into and the complete list of device names.  Devices
that had their properties combined are grouped together.

In `unmatched`, the netlists do not match, and the list of unmatched
instances shows how many devices were merged into each one.

Netgen used to keep only the name of the instance that the devices were
merged into, and reported that name for an error in any of them.  Fixed in
netgen 1.5.337.
