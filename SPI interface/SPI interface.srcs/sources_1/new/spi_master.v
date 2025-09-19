`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.09.2025 17:48:28
// Design Name: 
// Module Name: spi_master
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

module spi_master (
    input  wire clk,        // system clock
    input  wire rst_n,      // active-low reset
    input  wire start,      // start SPI transaction
    output reg  cs,         // chip select
    output reg  sclk,       // SPI clock
    output reg  mosi,       // master out
    input  wire miso,       // master in
    output reg [7:0] data_out, // received data
    output reg done         // transaction complete
);

    reg [3:0] bit_cnt;
    reg [7:0] rx_shift;

    parameter IDLE = 0, TRANSFER = 1, DONE = 2;
    reg [1:0] state;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cs <= 1;
            sclk <= 0;
            mosi <= 0;
            bit_cnt <= 0;
            state <= IDLE;
            done <= 0;
            data_out <= 0;
        end else begin
            case(state)
                IDLE: begin
                    done <= 0;
                    sclk <= 0;
                    cs <= 1;
                    if (start) begin
                        cs <= 0;
                        bit_cnt <= 7;
                        state <= TRANSFER;
                    end
                end

                TRANSFER: begin
                    sclk <= ~sclk; // toggle clock
                    if (sclk) begin
                        // sample data on rising edge
                        rx_shift[bit_cnt] <= miso;
                        if (bit_cnt == 0) begin
                            state <= DONE;
                        end else begin
                            bit_cnt <= bit_cnt - 1;
                        end
                    end
                end

                DONE: begin
                    cs <= 1;
                    data_out <= rx_shift;
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule
