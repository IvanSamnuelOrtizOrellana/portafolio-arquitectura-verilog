# Actividad 04: Sumador Nibble (4 bits) y Sumador de 8 bits

## Descripción
Diseño e implementación de un sumador completo de 4 bits (Nibble) y su posterior extensión a un sumador de 8 bits en Verilog. Se exploran y comparan dos enfoques fundamentales de diseño en lógica digital: el modelado comportamental y la instanciación estructural (conexión de submódulos).

## Temas aplicados
- Modelado Estructural (Instanciación de módulos sumadores de menor escala)
- Modelado Comportamental (Uso de bloques `always` y operadores aritméticos)
- Manejo de acarreos de entrada (`cin`) y salida (`cout`)
- Diseño jerárquico en HDL

## Estructura de la carpeta
- `codigo/`:
  - `S4Bcomp.v` y `S8B.v`: Módulos principales del sumador.
  - `S4Bcomp_tb.v`: Banco de pruebas (Testbench) para verificar las sumas.
  - `Sumas-comportamental.txt` / `Sumas-instancias.txt`: Archivos de código complementario y configuraciones de simulación.
- `documentacion/`: Reporte explicativo completo del comportamiento físico y lógico del circuito (`Actividad 04 - Sumador Nibble y Sumador 8 bits.pdf`).

## Simulación y Compilación
Para compilar y verificar el sumador usando herramientas abiertas:
```bash
iverilog -o sim_sumador S4Bcomp_tb.v S4Bcomp.v S8B.v
vvp sim_sumador
gtkwave waveforms.vcd
