# cdl_model_names

In a CDL netlist, the model name of a resistor, capacitor, or inductor may
be written as `$[model]`.  It means the same as a model name written
directly, and overrides any model name given earlier in the line.

Each netlist is compared with `plain.spice`, which gives the model names
directly:

- `wrapped`:  `$[model]` before the value.
- `value_first`:  `$[model]` after the value.
- `override`:  `$[model]` after the value, with a different model name
  before it.
- `other_r`, `other_c`, `other_l`:  a different model name for one device
  (must not match).
- `value_l`:  a different inductor value following `$[model]` (must be a
  property error).

Netgen used to read `$[model]` as a model name that included the `$[` and
`]` if it was the first thing after the nodes or the value, and did not
recognize it at all for inductors.  It also ignored an inductor value that
followed the model name.  Fixed in netgen 1.5.337.
