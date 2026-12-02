`timescale 1ns / 1ps

module RegisterFile (
    input wire clk,
    input wire rst,

    input wire WriteEnable,

    input wire [4:0] rs1,
    input wire [4:0] rs2,
    input wire [4:0] rd,

    input wire [31:0] WriteData,

    output wire [31:0] ReadData1,
    output wire [31:0] readData2
);

    //32 registers each 32 bits
    reg [31:0] regs [0:31];

    integer i;


    //synchronous write and reset
    always @(posedge clk) begin

        if (rst) begin

            for (i = 0; i < 32; i = i + 1)
                regs[i] <= 32'd0;

        end

        else begin

            //x0 must never be written
            if (WriteEnable && (rd != 5'd0))
                regs[rd] <= WriteData;

        end

    end


    //two asynchronous read ports
    //x0 always reads as zero
    assign ReadData1 =
        (rs1 == 5'd0) ? 32'd0 : regs[rs1];

    assign readData2 =
        (rs2 == 5'd0) ? 32'd0 : regs[rs2];

endmodule