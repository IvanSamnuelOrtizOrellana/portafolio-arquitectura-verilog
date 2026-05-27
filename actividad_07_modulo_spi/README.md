# Actividad: Módulo SPI

## Descripción
Diseño y modelado en Verilog del protocolo de comunicación síncrona SPI (Master/Slave).

## Temas aplicados
- comunicacion serial sincrona
- maquinas de estados
- registros de desplazamiento

## Compilación
iverilog -o sim_spi spi_master_tb.v spi_master.v Spi_slave.v

## Ejecución
vvp sim_spi
