module S8B(
input [7:0] A,
input [7:0] B,
input Cin,
output[7:0] Sum,
output Cout
);
S4Bcomp nibble_bajo(
.A(A[3:0]),
.B(B[3:0]),
.Cin(Cin),
.Sum(Sum[3:0]),
.Cout(wire_carry)
);
// bits de 4 a 7
S4Bcomp nibble_alto(
.A(A[7:4]),
.B(B[7:4]),
.Cin(wire_carry),
.Sum(Sum[7:4]),
.Cout(Cout)
);
endmodule
 
