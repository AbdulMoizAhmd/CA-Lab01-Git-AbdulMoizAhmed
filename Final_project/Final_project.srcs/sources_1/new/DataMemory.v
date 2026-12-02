`timescale 1ns / 1ps

module DataMemory (
    input wire clk,

    input wire MemWrite,
    input wire MemRead,

    input wire [31:0] address,
    input wire [31:0] write_data,

    output reg [31:0] read_data
);

    //512 words each 32 bits
    reg [31:0] memory [0:511];

    integer i;


    initial begin

        for (i = 0; i < 512; i = i + 1)
            memory[i] = 32'd0;

    end


    //synchronous write
    always @(posedge clk) begin

        if (MemWrite)
            memory[address[10:2]] <= write_data;

    end


    //combinational read
    always @(*) begin

        if (MemRead)
            read_data = memory[address[10:2]];
        else
            read_data = 32'd0;

    end

endmodule