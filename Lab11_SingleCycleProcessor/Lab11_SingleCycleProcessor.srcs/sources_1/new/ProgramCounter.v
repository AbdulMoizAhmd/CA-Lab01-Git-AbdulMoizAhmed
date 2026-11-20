`timescale 1ns / 1ps

module ProgramCounter (
    input wire clk,
    input wire rst,
    input wire [31:0] nextPC,
    output reg [31:0] currentPC
);

    //program counter chages once every risng clock edge nd reset starts execustion from address 0
    always @(posedge clk) begin
        if (rst)
            currentPC <= 32'd0;
        else
            currentPC <= nextPC;
    end

endmodule