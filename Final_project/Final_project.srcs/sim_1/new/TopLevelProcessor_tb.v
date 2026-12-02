`timescale 1ns / 1ps

module TopLevelProcessor_tb;

    reg clk;
    reg rst;

    reg [15:0] switches;

    wire [15:0] leds;


    //instantiate the complete processor
    TopLevelProcessor dut (
        .clk(clk),
        .rst(rst),
        .switches(switches),
        .leds(leds)
    );


    //100 MHz clock
    //10 ns period
    always #5 clk = ~clk;


    initial begin

        //initial values
        clk = 0;
        rst = 1;
        switches = 16'd0;


        //keep reset active briefly
        #12;
        rst = 0;


        //allow enough time for the program to run
        #3000;

        //final program result should be 9 on LEDs
        if (leds == 16'd9)
            $display("PASS: Processor executed program correctly. LEDs = 9");
        else
            $display("FAIL: Expected LEDs = 9, got %d", leds);


        $finish;

    end

endmodule