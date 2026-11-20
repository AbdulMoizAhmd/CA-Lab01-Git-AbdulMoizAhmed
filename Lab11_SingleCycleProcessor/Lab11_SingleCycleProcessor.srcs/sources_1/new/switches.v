`timescale 1ns / 1ps

module switches (
    input wire clk,
    input wire rst,

    input wire [31:0] writeData,

    input wire writeEnable,
    input wire readEnable,

    input wire [29:0] memAddress,

    output reg [31:0] readData,
    output reg [15:0] leds
);

    initial begin
        readData = 32'd0;
        leds = 16'd0;
    end


    //LEDs update on the rising clock edge
    always @(posedge clk) begin

        if (rst)
            leds <= 16'd0;

        else if (writeEnable)
            leds <= writeData[15:0];

    end

endmodule