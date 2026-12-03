# positional_placeholder

A verilog netlist instances cells `sub` and `mid` that are defined in a
SPICE netlist.  The verilog instances name the pins in a different order
than the SPICE definitions.  In the SPICE netlist, `mid` has an instance of
`sub` before `sub` is defined.

When the verilog is read first, netgen makes placeholder cells for `sub`
and `mid`, with the pins in the order of the verilog instances.  The SPICE
instance of `sub` in `mid` is then connected in order to the pins of the
placeholder, but its nets are in the order of the pins of the SPICE
definition.  When the definition of `sub` is read, netgen rearranges the
pins of the placeholder (and of its instances) by name to match the
definition, which is right for the verilog instance but scrambled the nets
of the SPICE instance.  Netgen now flags a SPICE instance of a verilog
placeholder, and keeps its nets in order when the definition is read.

The netlists are compared with the SPICE read first and with the verilog
read first;  both must match.  Fixed in netgen 1.5.335.
