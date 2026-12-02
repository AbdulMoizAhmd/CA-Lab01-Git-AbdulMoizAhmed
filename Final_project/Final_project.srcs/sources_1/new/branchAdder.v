`timescale 1ns / 1ps

module branchAdder (
    input wire [31:0] currentPC,
    input wire [31:0] immediate,
    output wire [31:0] branchTarget
);

    //branch displacement is shifted left once ebfore being added to current pc
    assign branchTarget = currentPC + (immediate << 1);

endmodule