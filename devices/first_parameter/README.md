# first_parameter

The first parameter of a resistor, capacitor, inductor, or transmission
line must be kept when it directly follows the value, or the nodes if there
is no value, as in the usual CDL order:

    R1 a b 10 w=1 l=2 $[rm]

The cases:

- `same`:  the same devices with the model name first in one netlist and
  last in the other (must match).  One device has its first parameter on a
  continuation line.
- `changed`:  a different first parameter for each device (must be property
  errors).  For one capacitor this is `M`, the number of devices.
- `nomodel`:  the same for devices that have no model name.
- `novalue`:  the layout has `w` and `l` but no value.  The value in the
  schematic is ignored by using `property <device> delete value` in the
  setup file, and `w` and `l` are still compared.

Netgen used to check whether the token in that position was a model name,
and skip it if it was not, so the parameter was lost without any message.
Two netlists written in this order would match even if the parameter was
different.  Fixed in netgen 1.5.337.
