# Actividad: ALU MIPS 32 bits

## Descripción
Diseño modular de una Unidad Aritmético Lógica (ALU) de 32 bits basada en la arquitectura MIPS.

## Temas aplicados
- multiplexores
- operaciones aritmeticas de 32 bits
- operaciones logicas
- instruccion SLT

## Compilación
iverilog -o sim_alu ALUMIPS_tb.v ALUMIPS.v mux5a1.v Sum_32b.v Res_32b.v AND_32b.v OR_32b.v SLT_32bit.v

## Ejecución
vvp sim_alu
