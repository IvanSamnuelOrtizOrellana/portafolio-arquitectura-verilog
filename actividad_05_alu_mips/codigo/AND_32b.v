module AND_32bit(
    input  [31:0] A,
    input  [31:0] B,
    output [31:0] outAND
);
    assign outAND = A & B;
endmodule