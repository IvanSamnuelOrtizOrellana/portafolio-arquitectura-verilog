module mux5a1(
    input [31:0] suma,
    input [31:0] resta,
    input [31:0] _or,
    input [31:0] _and,
    input [31:0] slt,
    input [3:0]  ALUctl,
    output reg [31:0] Resultado
);
    always @(*) begin
        case (ALUctl)
            4'b0000: Resultado = suma;
            4'b0001: Resultado = resta;
            4'b0010: Resultado = _or;
            4'b0110: Resultado = _and;
            4'b0111: Resultado = slt;
            default: Resultado = 32'b0;
        endcase
    end
endmodule