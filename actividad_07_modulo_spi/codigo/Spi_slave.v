module spi_slave (
   
    input sclk,          
    input cs,            
    input mosi,          
    output miso,         
    
    
    input [7:0] data_in, 
    output [7:0] data_out 
);
endmodule

module spi_top (
    input clk,                   
    input start,                 
    input [7:0] master_data_in,  
    input [7:0] slave_data_in,   
    output [7:0] master_data_out,
    output [7:0] slave_data_out, 
    output busy                  
);

  
    spi_master puppeter (
        .clk(clk),
        .start(start),
        .data_in(master_data_in),
        .data_out(master_data_out),
        .busy(busy),
        
        .sclk(w_sclk),
        .mosi(w_mosi),
        .cs(w_cs),
        .miso(w_miso)
    );

   
    spi_slave mupet (
        .sclk(w_sclk),
        .cs(w_cs),
        .mosi(w_mosi),
        .miso(w_miso),
        
        .data_in(slave_data_in),
        .data_out(slave_data_out)
    );

endmodule
