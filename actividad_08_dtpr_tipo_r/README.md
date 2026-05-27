# Actividad: Datapath Instrucciones Tipo R (Fase 1)

## Descripción
Diseño, interconexión e implementación en Verilog del camino de datos (Datapath) multiciclo/monociclo para la ejecución de instrucciones Tipo R en un procesador MIPS. Esta actividad incluye los módulos correspondientes a la Fase 1 del proyecto, integrando la ALU, el banco de registros, memorias (datos e instrucciones), contador de programa (PC) y la unidad de control dentro de un módulo superior (`MIPS_Top.v`).

## Temas aplicados
- datapath de procesador MIPS
- unidad de control y decodificación
- banco de registros (Register File)
- memorias de datos e instrucciones (.mem)
- interconexión de módulos jerárquicos (Top Module)

## Compilación
iverilog -o sim_dtpr tb_MIPS.v MIPS_Top.v ALU.v ALUControl.v Adder.v Control.v DataMemory.v InstructionMemory.v Mux2.v PC.v RegisterFile.v SignExtend.v

## Ejecución
vvp sim_dtpr
