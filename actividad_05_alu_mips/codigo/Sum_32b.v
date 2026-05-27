module Sum_32b(
    input  [31:0] A,
    input  [31:0] B,
    input         cin,
    output [31:0] S,
    output        cout
);
    wire [32:0] suma;
    assign suma = A + B + cin;
    assign S = suma[31:0];
    assign cout = suma[32];
endmodule