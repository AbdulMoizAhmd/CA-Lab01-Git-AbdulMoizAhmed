`timescale 1ns / 1ps

module pcAdder (
    input wire [31:0] currentPC,
    output wire [31:0] pcPlus4
);

    //normal next instruction
    assign pcPlus4 = currentPC + 32'd4;

endmodule