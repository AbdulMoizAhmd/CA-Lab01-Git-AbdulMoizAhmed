`timescale 1ns / 1ps

module instructionMemory #(
    parameter OPERAND_LENGTH = 31
)(
    input wire [OPERAND_LENGTH:0] instAddress,
    output reg [31:0] instruction
);

    reg [7:0] memory [0:255];

    integer i;


    initial begin

        //fill unused memory with zero first
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 8'h00;


        //addi x1, x0, 5
        //machine code = 0x00500093

        memory[0] = 8'h93;
        memory[1] = 8'h00;
        memory[2] = 8'h50;
        memory[3] = 8'h00;


        //addi x2, x0, 7
        //machine code = 0x00700113

        memory[4] = 8'h13;
        memory[5] = 8'h01;
        memory[6] = 8'h70;
        memory[7] = 8'h00;


        //add x3, x1, x2
        //x3 = 5 + 7 = 12
        //machine code = 0x002081B3

        memory[8]  = 8'hB3;
        memory[9]  = 8'h81;
        memory[10] = 8'h20;
        memory[11] = 8'h00;


        //sw x3, 0x100(x0)
        //write 12 to LEDs
        //machine code = 0x10302023

        memory[12] = 8'h23;
        memory[13] = 8'h20;
        memory[14] = 8'h30;
        memory[15] = 8'h10;


        //beq x3, x3, +8
        //always taken
        //dkips instruction at address 0x14
        //machine code = 0x00318463

        memory[16] = 8'h63;
        memory[17] = 8'h84;
        memory[18] = 8'h31;
        memory[19] = 8'h00;


        //addi x4, x0, 1
        //machine code = 0x00100213 (should be skipped)

        memory[20] = 8'h13;
        memory[21] = 8'h02;
        memory[22] = 8'h10;
        memory[23] = 8'h00;


        //addi x4, x0, 9
        //machine code = 0x00900213

        memory[24] = 8'h13;
        memory[25] = 8'h02;
        memory[26] = 8'h90;
        memory[27] = 8'h00;


        //sw x4, 0x100(x0)
        //final LEDs = 9
        //machine code = 0x10402023

        memory[28] = 8'h23;
        memory[29] = 8'h20;
        memory[30] = 8'h40;
        memory[31] = 8'h10;


        //beq x0, x0, 0
        //infinite stop loop
        //machine code = 0x00000063

        memory[32] = 8'h63;
        memory[33] = 8'h00;
        memory[34] = 8'h00;
        memory[35] = 8'h00;

    end


    //combine four bytes into one 32 bit instruction
    always @(*) begin

        instruction = {
            memory[instAddress + 3],
            memory[instAddress + 2],
            memory[instAddress + 1],
            memory[instAddress]
        };

    end

endmodule