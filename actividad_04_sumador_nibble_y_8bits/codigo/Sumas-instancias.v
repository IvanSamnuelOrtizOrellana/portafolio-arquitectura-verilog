module HA (
    input a, b,
    output suma, carry
);
    assign suma = a ^ b;    
    assign carry = a & b;   
endmodule

module FA (
    input a, b, cin,
    output suma, cout
);
    wire s1, c1, c2;

    
    HA u1 (.a(a), .b(b), .suma(s1), .carry(c1));
   
    HA u2 (.a(s1), .b(cin), .suma(suma), .carry(c2));

    assign cout = c1 | c2; 
endmodule

module Sum_instancia4b (
    input [3:0] A, B,
    input Cin,
    output [3:0] Suma,
    output Cout
);
    wire c1, c2, c3;

    
    FA bit0 (.a(A[0]), .b(B[0]), .cin(Cin), .suma(Suma[0]), .cout(c1));
    FA bit1 (.a(A[1]), .b(B[1]), .cin(c1),  .suma(Suma[1]), .cout(c2));
    FA bit2 (.a(A[2]), .b(B[2]), .cin(c2),  .suma(Suma[2]), .cout(c3));
    FA bit3 (.a(A[3]), .b(B[3]), .cin(c3),  .suma(Suma[3]), .cout(Cout));
endmodule

module Sum_instancia8b (
    input [7:0] A, B,
    input Cin,
    output [7:0] Suma,
    output Cout
);
    wire [6:0] c; 

    FA bit0 (.a(A[0]), .b(B[0]), .cin(Cin), .suma(Suma[0]), .cout(c[0]));
    FA bit1 (.a(A[1]), .b(B[1]), .cin(c[0]), .suma(Suma[1]), .cout(c[1]));
    FA bit2 (.a(A[2]), .b(B[2]), .cin(c[1]), .suma(Suma[2]), .cout(c[2]));
    FA bit3 (.a(A[3]), .b(B[3]), .cin(c[2]), .suma(Suma[3]), .cout(c[3]));
    FA bit4 (.a(A[4]), .b(B[4]), .cin(c[3]), .suma(Suma[4]), .cout(c[4]));
    FA bit5 (.a(A[5]), .b(B[5]), .cin(c[4]), .suma(Suma[5]), .cout(c[5]));
    FA bit6 (.a(A[6]), .b(B[6]), .cin(c[5]), .suma(Suma[6]), .cout(c[6]));
    FA bit7 (.a(A[7]), .b(B[7]), .cin(c[6]), .suma(Suma[7]), .cout(Cout));
endmodule
