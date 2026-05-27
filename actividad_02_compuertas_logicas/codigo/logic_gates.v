module Logic_gates(
input  a,
input b,
output y_and, //AND 
output y_nand, // NAND
output y_or, //OR
output y_nor, //nor
output y_xor, //xor
output y_xnor, //xnor
output y_not //not
);
assign y_and = a & b;//an
assign y_nand =~(a & b);
assign y_or =a | b;
assign y_nor =~(a | b);
assign y_xor =(a ^ b);
assign y_xnor =~(a ^ b);
assign y_not =~(a);
endmodule

