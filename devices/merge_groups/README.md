# merge_groups

Devices that are merged in series and parallel form a network, which must
be compared without regard to the order of the devices in each netlist.

- `count`:  three parallel devices have lengths 0.300, 0.302, and 0.304,
  with a tolerance of 1%, so the second is within tolerance of both of the
  others, but those two are not within tolerance of each other.  Netgen
  combined the second device with the first, and then also combined the
  third with the second, and reported four devices (`M circuit1: 4`).
- `nested`:  several groups of devices in series, which are all in
  parallel.  Netgen crashed when one of the groups was reduced to a single
  device.  The netlists are different, and only the completion of the
  comparison is checked.
- `order`:  the same circuit with the devices in a different order.  It
  includes two networks that can only be told apart by the values of their
  devices.
- `swap`:  3 and 5 in series, in parallel with 4, is not the same as 4 and
  3 in series, in parallel with 5.
- `reduce2`:  10 and 20 in series match a single resistor of 30, when both
  are in parallel with another resistor of 7.
- `reduce3`:  the same, but with 31 instead of 30.  This must be an error,
  although the total resistance of the network is within tolerance.
- `reduce4`:  10 and 20 in series, in parallel with 7, is not the same as
  10, 20, and 7 in parallel.

Netgen used to compare the devices of a network in the order of the
netlist without checking how they were connected to each other, and added
up values in series as if they were in parallel.  Fixed in netgen 1.5.337.
