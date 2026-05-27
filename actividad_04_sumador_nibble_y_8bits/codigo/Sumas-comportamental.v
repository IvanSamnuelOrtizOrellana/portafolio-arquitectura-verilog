
module Sum_com4b (
    input [3:0] A, B,
    input Cin,
    output [4:0]
);
    assign Resultado = A + B + Cin;
endmodule


module Sum_com8b (
    input [7:0] A, B,
    input Cin,
    output [8:0] Resultado // 8 bits + 1 de acarreo
);
    assign Resultado = A + B + Cin;
endmodule

`timescale 1ns / 1ps

module Tb_Sum4b();
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Suma;
    wire Cout;

    
    Sum_instancia4b uut (A, B, Cin, Suma, Cout);

    initial begin
        Cin = 0;
        // 1: 5 + 3 = 8
        A = 4'd5; B = 4'd3; #10;
        // 2: 10 + 2 = 12
        A = 4'd10; B = 4'd2; #10;
        // 3: 15 + 1 = 16 (Cout debe ser 1)
        A = 4'd15; B = 4'd1; #10;
        // 4: 7 + 7 = 14
        A = 4'd7; B = 4'd7; #10;
        // 5: 0 + 0 = 0
        A = 4'd0; B = 4'd0; #10;
        $finish;
    end
endmodule


`timescale 1ns / 1ps

module Tb_Sum8b();
    reg [7:0] A, B;
    reg Cin;
    wire [7:0] Suma;
    wire Cout;

    Sum_instancia8b uut (A, B, Cin, Suma, Cout);

    initial begin
        Cin = 0;
        // 1: 100 + 50 = 150
        A = 8'd100; B = 8'd50; #10;
        // 2: 200 + 55 = 255
        A = 8'd200; B = 8'd55; #10;
        // 3: 255 + 1 = 256 (Cout=1, Suma=0)
        A = 8'd255; B = 8'd1; #10;
        // 4: 128 + 128 = 256
        A = 8'd128; B = 8'd128; #10;
        // 5: 10 + 10 = 20
        A = 8'd10; B = 8'd10; #10;
        $finish;
    end
endmodule