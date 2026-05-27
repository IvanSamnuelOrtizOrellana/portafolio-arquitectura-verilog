module OR_32bit(
    input  [31:0] A,
    input  [31:0] B,
    output [31:0] OR
);
    assign OR = A | B;
endmodule