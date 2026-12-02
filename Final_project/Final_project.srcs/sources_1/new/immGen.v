`timescale 1ns / 1ps

module immGen (
    input wire [31:0] instruction,
    output reg [31:0] immediate
);

    wire [6:0] opcode;

    assign opcode = instruction[6:0];

    always @(*) begin

        //default 
        immediate = 32'd0;

        case (opcode)

            //I type ADDI, LW, LH, LB and Immediate = instruction[31:20]
            7'b0010011,
            7'b0000011: begin
                immediate = {
                    {20{instruction[31]}},
                    instruction[31:20]
                };
            end


            //S type SW, SH, SB
            //Immediate is split in two places [31:25] and [11:7]
            7'b0100011: begin
                immediate = {
                    {20{instruction[31]}},
                    instruction[31:25],
                    instruction[11:7]
                };
            end


            //B type BEQ
            //The encoded branch immediate is collected here without the final zero bit
            //branchAdder performs << 1 later
            7'b1100011: begin
                immediate = {
                    {20{instruction[31]}},
                    instruction[31],
                    instruction[7],
                    instruction[30:25],
                    instruction[11:8]
                };
            end


            default: begin
                immediate = 32'd0;
            end

        endcase

    end

endmodule