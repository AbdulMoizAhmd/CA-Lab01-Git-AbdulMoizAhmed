`timescale 1ns / 1ps

module ALU (
    input wire [31:0] A,
    input wire [31:0] B,
    input wire [3:0] ALUcontrol,

    output reg [31:0] ALUresult,
    output wire Zero, output LessThan
  
);

    localparam ADD = 4'b0000;
    localparam SUB = 4'b0001;
    localparam AND_OP = 4'b0010;
    localparam OR_OP  = 4'b0011;
    localparam XOR_OP = 4'b0100;
    localparam SLL = 4'b0101;
    localparam SRL = 4'b0110;
    localparam SRA = 4'b0111;
    localparam SLT = 4'b1000;


    always @(*) begin

        //safe default
        ALUresult = 32'd0;

        case (ALUcontrol)

            ADD:
                ALUresult = A + B;

            SUB:
                ALUresult = A - B;

            AND_OP:
                ALUresult = A & B;

            OR_OP:
                ALUresult = A | B;

            XOR_OP:
                ALUresult = A ^ B;

            SLL:
                ALUresult = A << B[4:0];

            SRL:
                ALUresult = A >> B[4:0];

            SRA:
                ALUresult = $signed(A) >>> B[4:0];

            SLT:
                ALUresult = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;

            default:
                ALUresult = 32'd0;

        endcase

    end


    //used for BEQ comparison
    assign Zero = (ALUresult == 32'd0);
    assign LessThan = ($signed(A) < $signed(B));

endmodule