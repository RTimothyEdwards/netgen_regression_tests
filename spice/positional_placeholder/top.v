// Verilog instances of cells defined in SPICE (cells.spice).  The pins
// are named in a different order than in the SPICE definitions.

module top (input a, input b, input c, output y,
            input p, input q, input r, output s);
    sub u1 (.Y(y), .C(c), .B(b), .A(a));
    mid u2 (.S(s), .R(r), .Q(q), .P(p));
endmodule
