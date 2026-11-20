`timescale 1ns / 1ps

module MainControl (
    input wire [6:0] opcode,

    output reg RegWrite,
    output reg ALUSrc,

    output reg MemRead,
    output reg MemWrite,

    output reg MemtoReg,
    output reg Branch,

    output reg [1:0] ALUOp
);

    always @(*) begin

        // Safe defaults
        RegWrite = 1'b0;
        ALUSrc   = 1'b0;

        MemRead  = 1'b0;
        MemWrite = 1'b0;

        MemtoReg = 1'b0;
        Branch   = 1'b0;

        ALUOp    = 2'b00;


        case (opcode)

            //R type
            //ADD, SUB, SLL, SRL, AND, OR, XOR

            7'b0110011: begin

                RegWrite = 1'b1;
                ALUSrc   = 1'b0;

                MemRead  = 1'b0;
                MemWrite = 1'b0;

                MemtoReg = 1'b0;
                Branch   = 1'b0;

                ALUOp    = 2'b10;

            end


            //ADDI

            7'b0010011: begin

                RegWrite = 1'b1;
                ALUSrc   = 1'b1;

                MemRead  = 1'b0;
                MemWrite = 1'b0;

                MemtoReg = 1'b0;
                Branch   = 1'b0;

                ALUOp    = 2'b11;

            end


            //Loads LW, LH, LB

            7'b0000011: begin

                RegWrite = 1'b1;
                ALUSrc   = 1'b1;

                MemRead  = 1'b1;
                MemWrite = 1'b0;

                MemtoReg = 1'b1;
                Branch   = 1'b0;

                ALUOp    = 2'b00;

            end


            //stores SW, SH, SB
            7'b0100011: begin

                RegWrite = 1'b0;
                ALUSrc   = 1'b1;

                MemRead  = 1'b0;
                MemWrite = 1'b1;

                MemtoReg = 1'b0;
                Branch   = 1'b0;

                ALUOp    = 2'b00;

            end


            // BEQ
            7'b1100011: begin

                RegWrite = 1'b0;
                ALUSrc   = 1'b0;

                MemRead  = 1'b0;
                MemWrite = 1'b0;

                MemtoReg = 1'b0;
                Branch   = 1'b1;

                ALUOp    = 2'b01;

            end


            default: begin
                //keep safe defaults
            end

        endcase

    end

endmodule