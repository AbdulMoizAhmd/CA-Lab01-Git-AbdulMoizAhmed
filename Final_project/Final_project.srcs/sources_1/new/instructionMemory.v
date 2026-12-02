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
        // Fill unused memory with zero
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 8'h00;

        // 0x00: addi x2, x0, 252       (sp = 0xFC, top of Data Memory) -> 0x0FC00113
        memory[0]   = 8'h13; 
        memory[1]   = 8'h01; 
        memory[2]   = 8'hC0; 
        memory[3]   = 8'h0F;

        // 0x04: addi x10, x0, 256      (x10 = 0x100, LEDs address) -> 0x10000513
        memory[4]   = 8'h13; 
        memory[5]   = 8'h05; 
        memory[6]   = 8'h00; 
        memory[7]   = 8'h10;

        // 0x08: addi x11, x0, 512      (x11 = 0x200, Switches address) -> 0x20000593
        memory[8]   = 8'h93; 
        memory[9]   = 8'h05; 
        memory[10]  = 8'h00; 
        memory[11]  = 8'h20;

        // 0x0C (wait_in): lw x5, 0(x11) (Read switches into x5) -> 0x0005A283
        memory[12]  = 8'h83; 
        memory[13]  = 8'hA2; 
        memory[14]  = 8'h05; 
        memory[15]  = 8'h00;

        // 0x10: beq x5, x0, -4         (Stay here if switches == 0) -> 0xFE028EE3
        memory[16]  = 8'hE3; 
        memory[17]  = 8'h8E; 
        memory[18]  = 8'h02; 
        memory[19]  = 8'hFE;

        // 0x14: addi x8, x0, 0         (x8 = step counter = 0) -> 0x00000413
        memory[20]  = 8'h13; 
        memory[21]  = 8'h04; 
        memory[22]  = 8'h00; 
        memory[23]  = 8'h00;

        // 0x18: addi x7, x0, 2         (x7 = 2, for BLT base case) -> 0x00200393
        memory[24]  = 8'h93; 
        memory[25]  = 8'h03; 
        memory[26]  = 8'h20; 
        memory[27]  = 8'h00;

        // 0x1C: addi x9, x0, 1         (x9 = 1, for SRL divide by 2) -> 0x00100493
        memory[28]  = 8'h93; 
        memory[29]  = 8'h04; 
        memory[30]  = 8'h10; 
        memory[31]  = 8'h00;

        // 0x20 (collatz_loop): sw x5, 0(x10) (Display current n on LEDs) -> 0x00552023
        memory[32]  = 8'h23; 
        memory[33]  = 8'h20; 
        memory[34]  = 8'h55; 
        memory[35]  = 8'h00;

        // 0x24: addi x12, x0, 4        (Delay count: 4 for sim; use 2000 for FPGA) -> 0x00400613
        memory[36]  = 8'h13; 
        memory[37]  = 8'h06; 
        memory[38]  = 8'h40; 
        memory[39]  = 8'h00;

        // 0x28 (delay): addi x12, x12, -1 -> 0xFFF60613
        memory[40]  = 8'h13; 
        memory[41]  = 8'h06; 
        memory[42]  = 8'hF6; 
        memory[43]  = 8'hFF;

        // 0x2C: bne x12, x0, -4        (Loop delay) -> 0xFE061EE3
        memory[44]  = 8'hE3; 
        memory[45]  = 8'h1E; 
        memory[46]  = 8'h06; 
        memory[47]  = 8'hFE;

        // 0x30: blt x5, x7, +48        (NEW #1 BLT: if n < 2, jump to done) -> 0x0272C863
        memory[48]  = 8'h63; 
        memory[49]  = 8'hC8; 
        memory[50]  = 8'h72; 
        memory[51]  = 8'h02;

        // 0x34: addi x2, x2, -4        (Push n onto stack: sp = sp - 4) -> 0xFFC10113
        memory[52]  = 8'h13; 
        memory[53]  = 8'h01; 
        memory[54]  = 8'hC1; 
        memory[55]  = 8'hFF;

        // 0x38: sw x5, 0(x2)           (Store n at 0(sp)) -> 0x00512023
        memory[56]  = 8'h23; 
        memory[57]  = 8'h20; 
        memory[58]  = 8'h51; 
        memory[59]  = 8'h00;

        // 0x3C: andi x6, x5, 1         (NEW #2 ANDI: check odd/even) -> 0x0012F313
        memory[60]  = 8'h13; 
        memory[61]  = 8'hF3; 
        memory[62]  = 8'h12; 
        memory[63]  = 8'h00;

        // 0x40: beq x6, x0, +20        (If even, jump to is_even) -> 0x00030A63
        memory[64]  = 8'h63; 
        memory[65]  = 8'h0A; 
        memory[66]  = 8'h03; 
        memory[67]  = 8'h00;

        // 0x44 (is_odd): add x13, x5, x5   (x13 = 2n) -> 0x005286B3
        memory[68]  = 8'hB3; 
        memory[69]  = 8'h86; 
        memory[70]  = 8'h52; 
        memory[71]  = 8'h00;

        // 0x48: add x13, x13, x5           (x13 = 3n) -> 0x005686B3
        memory[72]  = 8'hB3; 
        memory[73]  = 8'h86; 
        memory[74]  = 8'h56; 
        memory[75]  = 8'h00;

        // 0x4C: addi x5, x13, 1            (n = 3n + 1) -> 0x00168293
        memory[76]  = 8'h93; 
        memory[77]  = 8'h82; 
        memory[78]  = 8'h16; 
        memory[79]  = 8'h00;

        // 0x50: beq x0, x0, +8             (Jump to step_inc) -> 0x00000463
        memory[80]  = 8'h63;
         memory[81]  = 8'h04;
          memory[82]  = 8'h00; 
          memory[83]  = 8'h00;

        // 0x54 (is_even): srl x5, x5, x9   (n = n >> 1) -> 0x0092D2B3
        memory[84]  = 8'hB3; 
        memory[85]  = 8'hD2; 
        memory[86]  = 8'h92; 
        memory[87]  = 8'h00;

        // 0x58 (step_inc): addi x8, x8, 1  (steps++) -> 0x00140413
        memory[88]  = 8'h13; 
        memory[89]  = 8'h04; 
        memory[90]  = 8'h14; 
        memory[91]  = 8'h00;

        // 0x5C: beq x0, x0, -60            (Loop back to collatz_loop) -> 0xFC0002E3
        memory[92]  = 8'hE3; 
        memory[93]  = 8'h02; 
        memory[94]  = 8'h00; 
        memory[95]  = 8'hFC;

        // 0x60 (done): addi x14, x0, 252   (x14 = 252, stack base) -> 0x0FC00713
        memory[96]  = 8'h13; 
        memory[97]  = 8'h07; 
        memory[98]  = 8'hC0; 
        memory[99]  = 8'h0F;

        // 0x64 (pop_loop): beq x2, x14, +16 (If sp == 252, jump to show_done) -> 0x00E10863
        memory[100] = 8'h63; 
        memory[101] = 8'h08; 
        memory[102] = 8'hE1; 
        memory[103] = 8'h00;

        // 0x68: lw x15, 0(x2)              (Pop saved n from stack) -> 0x00012783
        memory[104] = 8'h83; 
        memory[105] = 8'h27; 
        memory[106] = 8'h01; 
        memory[107] = 8'h00;

        // 0x6C: addi x2, x2, 4             (sp = sp + 4) -> 0x00410113
        memory[108] = 8'h13; 
        memory[109] = 8'h01; 
        memory[110] = 8'h41; 
        memory[111] = 8'h00;

        // 0x70: beq x0, x0, -12            (Loop back to pop_loop) -> 0xFE000AE3
        memory[112] = 8'hE3; 
        memory[113] = 8'h0A; 
        memory[114] = 8'h00; 
        memory[115] = 8'hFE;

        // 0x74 (show_done): ori x8, x8, 256 (NEW #3 ORI: set LED[8] DONE flag) -> 0x10046413
        memory[116] = 8'h13; 
        memory[117] = 8'h64; 
        memory[118] = 8'h04; 
        memory[119] = 8'h10;

        // 0x78: sw x8, 0(x10)              (Display DONE + steps on LEDs) -> 0x00852023
        memory[120] = 8'h23; 
        memory[121] = 8'h20; 
        memory[122] = 8'h85; 
        memory[123] = 8'h00;

        // 0x7C (wait_zero): lw x6, 0(x11)  (Read switches) -> 0x0005A303
        memory[124] = 8'h03; 
        memory[125] = 8'hA3; 
        memory[126] = 8'h05; 
        memory[127] = 8'h00;

        // 0x80: bne x6, x0, -4             (Wait until switches return to 0) -> 0xFE031EE3
        memory[128] = 8'hE3; 
        memory[129] = 8'h1E; 
        memory[130] = 8'h03; 
        memory[131] = 8'hFE;

        // 0x84: sw x0, 0(x10)              (Clear LEDs) -> 0x00052023
        memory[132] = 8'h23; 
        memory[133] = 8'h20; 
        memory[134] = 8'h05; 
        memory[135] = 8'h00;

        // 0x88: beq x0, x0, -124           (Restart at wait_in) -> 0xF80002E3
        memory[136] = 8'hE3; 
        memory[137] = 8'h02; 
        memory[138] = 8'h00; 
        memory[139] = 8'hF8;
    end

    // Combine four bytes into one 32-bit instruction
    always @(*) begin
        instruction = {
            memory[instAddress + 3],
            memory[instAddress + 2],
            memory[instAddress + 1],
            memory[instAddress]
        };
    end

endmodule