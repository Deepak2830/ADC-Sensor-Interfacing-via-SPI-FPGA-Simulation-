`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.09.2025 18:01:52
// Design Name: 
// Module Name: tb_spi
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module tb_spi;

    reg clk, rst_n, start;
    wire cs, sclk, mosi, miso;
    wire [7:0] data_out;
    wire done;

    // Instantiate SPI master
    spi_master uut (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .cs(cs),
        .sclk(sclk),
        .mosi(mosi),
        .miso(miso),
        .data_out(data_out),
        .done(done)
    );

    // Instantiate dummy ADC
    adc_dummy slave (
        .cs(cs),
        .sclk(sclk),
        .miso(miso)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("spi.vcd"); // for GTKWave (optional)
        $dumpvars(0, tb_spi);

        clk = 0; rst_n = 0; start = 0;
        #20 rst_n = 1;

        // start transaction
        #20 start = 1;
        #10 start = 0;

        // wait for transfer complete
        wait(done);

        #20 $display("Received Data = %b", data_out);
        #20 $finish;
    end
endmodule
