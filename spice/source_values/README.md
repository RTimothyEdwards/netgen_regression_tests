# source_values

The value and parameters of voltage (V), current (I), and voltage-controlled
voltage (E) sources are read and compared, including the first one after
the nodes.

The netlist is compared with an unchanged copy (`same`), with a copy in which each
value and first parameter is different (`changed`, must be property
errors), and with a copy in which only the AC values are different (`ac`).
Only the first number is the value of the source:  in `DC 1.8 AC 1` the
value is 1.8, and the AC value is ignored.

`E3` is controlled by nets that are not used earlier in the netlist.

Netgen used to skip the first token after the nodes, which is normally the
value for I and E sources, so a different value was not an error.  It read
the AC value as a second value, and did not create the control nets of an
E source, so they were left disconnected.  Fixed in netgen 1.5.337.
