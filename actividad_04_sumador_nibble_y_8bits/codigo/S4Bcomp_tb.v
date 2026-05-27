`timescale 1ns/1ps

module S4Bcomp_tb();
  // Señales de prueba
  reg [3:0] A, B;
  reg Cin;
  wire [3:0] Sum;
  wire Cout;

  // Instancia de la unidad bajo prueba (UUT)
  S4Bcomp uut (
    .A(A), 
    .B(B), 
    .Cin(Cin), 
    .Sum(Sum), 
    .Cout(Cout)
  );

  // Bloque de estímulos
  initial begin 
    $display("Iniciando simulacion de 4 bits...");
    
    // Prueba 1: 5 + 2
    A = 4'd5; B = 4'd2; Cin = 1'b0; 
    #100; // Retardo después de asignar
    
    // Prueba 2: 10 + 7
    A = 4'd10; B = 4'd7; Cin = 1'b0; 
    #100;
    
    // Prueba 3: F + 1 + Carry
    A = 4'hf; B = 4'h1; Cin = 1'b1; 
    #100;
    
    $display("Simulacion finalizada.");
    $finish;
  end

endmodule