module ALU_Top(
    input  [31:0] A,        
    input  [31:0] B,        
    input         cin,      
    input         bin,      
    input  [3:0]  ALUctl,   
    output [31:0] ALUout,   
    output        cout,     
    output        bout      
);

    // 1. Cables internos para conectar las salidas de los módulos al MUX
    wire [31:0] w_suma;
    wire [31:0] w_resta;
    wire [31:0] w_and;
    wire [31:0] w_or;
    wire [31:0] w_slt;

    // 2. Instanciación de tus módulos (respetando tus nombres de puertos)
    
    Sum_32b inst_suma (
        .A(A), .B(B), .cin(cin), .S(w_suma), .cout(cout)
    );

    Res_32b inst_resta (
        .A(A), .B(B), .bin(bin), .S(w_resta), .bout(bout)
    );

    AND_32bit inst_and (
        .A(A), .B(B), .AND(w_and)
    );

    OR_32bit inst_or (
        .A(A), .B(B), .OR(w_or)
    );

    // 3. Lógica para el SLT (Set On Less Than)
    
    assign w_slt = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;

    // 4. Instanciación de tu Mux 5 a 1
   
    mux5a1 inst_mux (
        .suma(w_suma),
        .resta(w_resta),
        ._or(w_or),
        ._and(w_and),
        .slt(w_slt),
        .ALUctl(ALUctl),
        .Resultado(ALUout)
    );

endmodule