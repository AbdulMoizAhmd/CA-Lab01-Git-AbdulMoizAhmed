`timescale 1ns / 1ps

module AddressDecoder (
    input wire [31:0] address,

    input wire readEnable,
    input wire writeEnable,

    output reg DataMemWrite,
    output reg DataMemRead,

    output reg LEDWrite,
    output reg SwitchReadEnable
);

    always @(*) begin

        //safe defaults
        DataMemWrite    = 1'b0;
        DataMemRead     = 1'b0;

        LEDWrite        = 1'b0;
        SwitchReadEnable = 1'b0;


        case (address[9:8])

            //00 = Data Memory

            2'b00: begin

                DataMemWrite = writeEnable;
                DataMemRead  = readEnable;

            end


            //01 = LEDs

            2'b01: begin

                LEDWrite = writeEnable;

            end


            //10 = switches

            2'b10: begin

                SwitchReadEnable = readEnable;

            end


            //11 = unused

            default: begin

                DataMemWrite     = 1'b0;
                DataMemRead      = 1'b0;
                LEDWrite         = 1'b0;
                SwitchReadEnable = 1'b0;

            end

        endcase

    end

endmodule