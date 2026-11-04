`timescale 1ns / 1ps

module instructionMemory #(
    parameter OPERAND_LENGTH = 31
)(
    input  wire [OPERAND_LENGTH:0] instAddress,
    output reg  [31:0] instruction
);

    //256 byte instruction memory
    reg [7:0] memory [0:255];

    initial begin

        //0x00: addi x20, x0, 0x100
        //Machine code = 0x10000A13
        memory[0] = 8'h13;
        memory[1] = 8'h0A;
        memory[2] = 8'h00;
        memory[3] = 8'h10;

        //0x04: addi x21, x0, 0x200
        //Machine code = 0x20000A93
        memory[4] = 8'h93;
        memory[5] = 8'h0A;
        memory[6] = 8'h00;
        memory[7] = 8'h20;

        //0x08: addi x22, x0, 0x300
        //Machine code = 0x30000B13
        memory[8]  = 8'h13;
        memory[9]  = 8'h0B;
        memory[10] = 8'h00;
        memory[11] = 8'h30;

        //0x0C: addi x2, x0, 0x0F0
        //Machine code = 0x0F000113
        memory[12] = 8'h13;
        memory[13] = 8'h01;
        memory[14] = 8'h00;
        memory[15] = 8'h0F;

        // input_wait

        //0x10: lw x5, 0(x21)
        //Machine code = 0x000AA283
        memory[16] = 8'h83;
        memory[17] = 8'hA2;
        memory[18] = 8'h0A;
        memory[19] = 8'h00;

        //0x14: beq x5, x0, input_wait
        //Machine code = 0xFE028EE3
        memory[20] = 8'hE3;
        memory[21] = 8'h8E;
        memory[22] = 8'h02;
        memory[23] = 8'hFE;

        //0x18: addi x10, x5, 0
        //Machine code = 0x00028513
        memory[24] = 8'h13;
        memory[25] = 8'h85;
        memory[26] = 8'h02;
        memory[27] = 8'h00;

        //0x1C: jal x1, countdown
        //Machine code = 0x008000EF
        memory[28] = 8'hEF;
        memory[29] = 8'h00;
        memory[30] = 8'h80;
        memory[31] = 8'h00;

        //0x20: beq x0, x0, input_wait
        //Machine code = 0xFE0008E3
        memory[32] = 8'hE3;
        memory[33] = 8'h08;
        memory[34] = 8'h00;
        memory[35] = 8'hFE;

        // countdown:

        //0x24: addi x2, x2, -8
        //Machine code = 0xFF810113
        memory[36] = 8'h13;
        memory[37] = 8'h01;
        memory[38] = 8'h81;
        memory[39] = 8'hFF;

        //0x28: sw x1, 4(x2)
        //Machine code = 0x00112223
        memory[40] = 8'h23;
        memory[41] = 8'h22;
        memory[42] = 8'h11;
        memory[43] = 8'h00;

        //0x2C: sw x18, 0(x2)
        //Machine code = 0x01212023
        memory[44] = 8'h23;
        memory[45] = 8'h20;
        memory[46] = 8'h21;
        memory[47] = 8'h01;

        //0x30: addi x18, x10, 0
        //Machine code = 0x00050913
        memory[48] = 8'h13;
        memory[49] = 8'h09;
        memory[50] = 8'h05;
        memory[51] = 8'h00;

        // count_loop:

        //0x34: lw x6, 0(x22)
        //Machine code = 0x000B2303
        memory[52] = 8'h03;
        memory[53] = 8'h23;
        memory[54] = 8'h0B;
        memory[55] = 8'h00;

        //0x38: bne x6, x0, reset_fsm
        //Machine code = 0x00031A63
        memory[56] = 8'h63;
        memory[57] = 8'h1A;
        memory[58] = 8'h03;
        memory[59] = 8'h00;

        //0x3C: sw x18, 0(x20)
        //Machine code = 0x012A2023
        memory[60] = 8'h23;
        memory[61] = 8'h20;
        memory[62] = 8'h2A;
        memory[63] = 8'h01;

        //0x40: beq x18, x0, countdown done
        //Machine code = 0x00090C63
        memory[64] = 8'h63;
        memory[65] = 8'h0C;
        memory[66] = 8'h09;
        memory[67] = 8'h00;

        //0x44: addi x18, x18, -1
        //Machine code = 0xFFF90913
        memory[68] = 8'h13;
        memory[69] = 8'h09;
        memory[70] = 8'hF9;
        memory[71] = 8'hFF;

        //0x48: beq x0, x0, count_loop
        //Machine code = 0xFE0006E3
        memory[72] = 8'hE3;
        memory[73] = 8'h06;
        memory[74] = 8'h00;
        memory[75] = 8'hFE;

        // reset fsm:

        //0x4C: sw x0, 0(x20)
        //machine code = 0x000A2023
        memory[76] = 8'h23;
        memory[77] = 8'h20;
        memory[78] = 8'h0A;
        memory[79] = 8'h00;

        //0x50: addi x18, x0, 0
        //Machine code = 0x00000913
        memory[80] = 8'h13;
        memory[81] = 8'h09;
        memory[82] = 8'h00;
        memory[83] = 8'h00;

        //0x54: beq x0, x0, countdown_done
        //Machine code = 0x00000263
        memory[84] = 8'h63;
        memory[85] = 8'h02;
        memory[86] = 8'h00;
        memory[87] = 8'h00;

        // countdown done:

        //0x58: sw x0, 0(x20)
        //Machine code = 0x000A2023
        memory[88] = 8'h23;
        memory[89] = 8'h20;
        memory[90] = 8'h0A;
        memory[91] = 8'h00;

        //0x5C: lw x18, 0(x2)
        //Machine code = 0x00012903
        memory[92] = 8'h03;
        memory[93] = 8'h29;
        memory[94] = 8'h01;
        memory[95] = 8'h00;

        //0x60: lw x1, 4(x2)
        //Machine code = 0x00412083
        memory[96] = 8'h83;
        memory[97] = 8'h20;
        memory[98] = 8'h41;
        memory[99] = 8'h00;

        //0x64: addi x2, x2, 8
        //Machine code = 0x00810113
        memory[100] = 8'h13;
        memory[101] = 8'h01;
        memory[102] = 8'h81;
        memory[103] = 8'h00;

        //0x68: jalr x0, 0(x1)
        //Machine code = 0x00008067
        memory[104] = 8'h67;
        memory[105] = 8'h80;
        memory[106] = 8'h00;
        memory[107] = 8'h00;

    end


    //Read 1 32 bit instruction using the PC addres
    always @(*) begin
        instruction = {
            memory[instAddress + 3],
            memory[instAddress + 2],
            memory[instAddress + 1],
            memory[instAddress]
        };
    end

endmodule