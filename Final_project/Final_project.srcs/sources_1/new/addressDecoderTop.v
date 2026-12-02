`timescale 1ns / 1ps

module addressDecoderTop (
    input wire clk,
    input wire rst,

    input wire [31:0] address,

    input wire readEnable,
    input wire writeEnable,

    input wire [31:0] writeData,

    input wire [15:0] switches,

    output wire [31:0] readData,
    output wire [15:0] leds
);

    //decoder signals
    wire DataMemWrite;
    wire DataMemRead;

    wire LEDWrite;
    wire SwitchReadEnable;


    //read outputs
    wire [31:0] dataMemoryReadData;
    wire [31:0] switchReadData;


    //ADDRESS DECODER

    AddressDecoder decoder (
        .address(address),

        .readEnable(readEnable),
        .writeEnable(writeEnable),

        .DataMemWrite(DataMemWrite),
        .DataMemRead(DataMemRead),

        .LEDWrite(LEDWrite),
        .SwitchReadEnable(SwitchReadEnable)
    );


    //DATA MEMORY

    DataMemory data_memory (
        .clk(clk),

        .MemWrite(DataMemWrite),
        .MemRead(DataMemRead),

        .address(address),
        .write_data(writeData),

        .read_data(dataMemoryReadData)
    );


    //SWITCH INPUT INTERFACE

    leds switch_interface (
        .clk(clk),
        .rst(rst),

        .btns(16'd0),

        .writeData(32'd0),

        .writeEnable(1'b0),
        .readEnable(SwitchReadEnable),

        .memAddress(address[31:2]),

        .switches(switches),

        .readData(switchReadData)
    );


    //LED OUTPUT INTERFACE

    switches led_interface (
        .clk(clk),
        .rst(rst),

        .writeData(writeData),

        .writeEnable(LEDWrite),
        .readEnable(1'b0),

        .memAddress(address[31:2]),

        .readData(),
        .leds(leds)
    );


    //CPU READ DATA MUX

    assign readData =
        DataMemRead ?
            dataMemoryReadData :

        SwitchReadEnable ?
            switchReadData :

            32'd0;

endmodule