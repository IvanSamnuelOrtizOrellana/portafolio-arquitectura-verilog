module ALUMIPS(
    input [31:0] A,
    input [31:0] B,
    input [3:0] ALUctl,
    output [31:0] Resultado,
    output cout,
    output bout
);
    wire [31:0] w_suma, w_resta, w_or, w_and, w_slt;

    Sum_32b mod_sum (.A(A), .B(B), .cin(1'b0), .S(w_suma), .cout(cout));
    Res_32b mod_res (.A(A), .B(B), .bin(1'b0), .S(w_resta), .bout(bout));
    OR_32bit mod_or (.A(A), .B(B), .OR(w_or));
    AND_32bit mod_and (.A(A), .B(B), .outAND(w_and));
    SLT_32bit mod_slt (.A(A), .B(B), .outSLT(w_slt));

    mux5a1 selector (
        .suma(w_suma), .resta(w_resta), ._or(w_or), 
        ._and(w_and), .slt(w_slt), .ALUctl(ALUctl), 
        .Resultado(Resultado)
    );
endmodule