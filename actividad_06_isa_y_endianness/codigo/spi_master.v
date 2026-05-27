module spi_master (
    input clk,           
    input start,         
    input [7:0] data_in, 
    output [7:0] data_out,
    output busy,         
    

    output sclk,         
    output mosi,         
    output cs,           
    input miso           
);
endmodule
