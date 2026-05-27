`timescale 1ns / 1ps

module tb_alu();

    // 1. Declarar señales para conectar a la ALU
    // Los inputs son 'reg' porque les daremos valores
    reg [31:0] A_tb;
    reg [31:0] B_tb;
    reg        cin_tb;
    reg        bin_tb;
    reg [3:0]  ALUctl_tb;

    // Los outputs son 'wire'
    wire [31:0] ALUout_tb;
    wire        cout_tb;
    wire        bout_tb;

    // 2. Instanciar el módulo superior (ALU_Top)
    ALU_Top dut (
        .A(A_tb),
        .B(B_tb),
        .cin(cin_tb),
        .bin(bin_tb),
        .ALUctl(ALUctl_tb),
        .ALUout(ALUout_tb),
        .cout(cout_tb),
        .bout(bout_tb)
    );

    // 3. Proceso de prueba
    initial begin
        // Monitor para ver los cambios en la consola
        $monitor("Tiempo: %0t | Op: %b | A: %d | B: %d | Resultado: %d | C/B: %b", 
                 $time, ALUctl_tb, A_tb, B_tb, ALUout_tb, (ALUctl_tb == 4'b0000 ? cout_tb : bout_tb));

        // Inicializar señales
        A_tb = 0; B_tb = 0; cin_tb = 0; bin_tb = 0; ALUctl_tb = 0;
        #10;

        // --- PRUEBA DE SUMA (0000) ---
        A_tb = 32'd15; B_tb = 32'd10; cin_tb = 0; ALUctl_tb = 4'b0000;
        #10; // Debería dar 25

        // --- PRUEBA DE RESTA (0001) ---
        A_tb = 32'd20; B_tb = 32'd5; bin_tb = 0; ALUctl_tb = 4'b0001;
        #10; // Debería dar 15

        // --- PRUEBA DE OR (0010) ---
        A_tb = 32'hAAAA_AAAA; B_tb = 32'h5555_5555; ALUctl_tb = 4'b0010;
        #10; // Debería dar hFFFF_FFFF

        // --- PRUEBA DE AND (0110) ---
        A_tb = 32'hFFFF_0000; B_tb = 32'hAAAA_AAAA; ALUctl_tb = 4'b0110;
        #10; // Debería dar hAAAA_0000

        // --- PRUEBA DE SLT (0111) - Caso A < B ---
        A_tb = 32'd5; B_tb = 32'd10; ALUctl_tb = 4'b0111;
        #10; // Debería dar 1 (Verdad)

        // --- PRUEBA DE SLT (0111) - Caso A > B ---
        A_tb = 32'd100; B_tb = 32'd50; ALUctl_tb = 4'b0111;
        #10; // Debería dar 0 (Falso)

        // --- PRUEBA DE SLT (0111) - Números Negativos ---
        A_tb = -32'd5; B_tb = 32'd2; ALUctl_tb = 4'b0111;
        #10; // Debería dar 1 (Porque -5 es menor que 2)

        $finish; // Terminar simulación
    end

endmodule
