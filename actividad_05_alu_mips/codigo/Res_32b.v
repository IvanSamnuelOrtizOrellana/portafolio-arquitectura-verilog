module Res_32b(
    input  [31:0] A,
    input  [31:0] B,
    input         bin,
    output [31:0] S,
    output        bout
);
    wire [32:0] resta;
    assign resta = {1'b0, A} - {1'b0, B} - bin;
    assign S = resta[31:0];
    assign bout = resta[32];
endmodule