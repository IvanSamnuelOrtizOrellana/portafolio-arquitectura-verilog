module SLT_32bit(
    input  [31:0] A,
    input  [31:0] B,
    output [31:0] outSLT
);
    assign outSLT = (A < B) ? 32'd1 : 32'd0;
endmodule