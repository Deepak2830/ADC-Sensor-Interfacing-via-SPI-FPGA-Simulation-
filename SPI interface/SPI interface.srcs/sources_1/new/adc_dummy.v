`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.09.2025 18:00:24
// Design Name: 
// Module Name: adc_dummy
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

module adc_dummy (
    input  wire cs,     // chip select
    input  wire sclk,   // SPI clock
    output reg  miso    // master in (slave out)
);
    reg [7:0] sensor_data = 8'b10110101; // pretend ADC output
    reg [3:0] bit_cnt;

    always @(negedge cs) begin
        bit_cnt <= 7;
    end

    always @(posedge sclk) begin
        if (!cs) begin
            miso <= sensor_data[bit_cnt];
            if (bit_cnt > 0)
                bit_cnt <= bit_cnt - 1;
        end
    end
endmodule

