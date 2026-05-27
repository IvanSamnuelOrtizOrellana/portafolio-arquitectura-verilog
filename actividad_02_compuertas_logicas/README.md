# Actividad: Compuertas Lógicas en Verilog

## Descripción
Diseño, descripción lógica y simulación de un módulo que implementa las compuertas lógicas fundamentales utilizando Verilog.

## Temas aplicados
- compuertas logicas
- asignaciones continuas
- testbenches

## Compilación
iverilog -o sim_gates logic_gates_tb.v logic_gates.v

## Ejecución
vvp sim_gates
gtkwave compuertas.vcd
