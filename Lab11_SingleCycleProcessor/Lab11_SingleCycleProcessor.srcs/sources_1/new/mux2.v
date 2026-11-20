`timescale 1ns / 1ps

module mux2 (
    input wire [31:0] in0,
    input wire [31:0] in1,
    input wire sel,
    output wire [31:0] out
);

    //sel = 0 chooses in0
    //sel = 1 chooses in1
    assign out = sel ? in1 : in0;

endmodule