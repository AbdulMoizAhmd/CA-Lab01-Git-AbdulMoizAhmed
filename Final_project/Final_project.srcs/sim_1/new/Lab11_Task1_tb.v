`timescale 1ns / 1ps

module Lab11_Task1_tb;

    reg clk;
    reg rst;
    reg PCSrc;

    reg [31:0] instruction;

    wire [31:0] immediate;

    wire [31:0] currentPC;
    wire [31:0] pcPlus4;
    wire [31:0] branchTarget;
    wire [31:0] nextPC;


 

    ProgramCounter pc (
        .clk(clk),
        .rst(rst),
        .nextPC(nextPC),
        .currentPC(currentPC)
    );

    pcAdder pc_add (
        .currentPC(currentPC),
        .pcPlus4(pcPlus4)
    );

    immGen immediate_generator (
        .instruction(instruction),
        .immediate(immediate)
    );

    branchAdder branch_add (
        .currentPC(currentPC),
        .immediate(immediate),
        .branchTarget(branchTarget)
    );

    mux2 next_pc_mux (
        .in0(pcPlus4),
        .in1(branchTarget),
        .sel(PCSrc),
        .out(nextPC)
    );


    //100 MHz simulation clock
    always #5 clk = ~clk;


    initial begin

        clk = 0;
        rst = 1;
        PCSrc = 0;
        instruction = 32'd0;


        //reset test
        #12;
        rst = 0;

        //first normal PC update
        #4;

        if (currentPC == 32'd4)
            $display("PASS: PC incremented to 4");
        else
            $display("FAIL: PC expected 4, got %h", currentPC);


        //second normal PC update
        #10;

        if (currentPC == 32'd8)
            $display("PASS: PC incremented to 8");
        else
            $display("FAIL: PC expected 8, got %h", currentPC);


        //I type positive immediate test
        //addi x1, x0, 12

        instruction = 32'h00C00093;
        #1;

        if (immediate == 32'd12)
            $display("PASS: I-type immediate = 12");
        else
            $display("FAIL: I-type immediate");


        //I type negative immediate test
        //immediate= -4

        instruction = 32'hFFC00093;
        #1;

        if (immediate == 32'hFFFFFFFC)
            $display("PASS: Negative I-type sign extension");
        else
            $display("FAIL: Negative I-type sign extension");


        //S type immediate test
        //sw x1, 20(x0)

        instruction = 32'h00102A23;
        #1;

        if (immediate == 32'd20)
            $display("PASS: S-type immediate = 20");
        else
            $display("FAIL: S-type immediate");


        //B type branch
        //beq x0, x0, +8
        //immGen gives 4 anmd branchAdder shifts 4 left -> 8
        //current PC is 8 so target becomes 16

        instruction = 32'h00000463;
        PCSrc = 1;
        #1;

        if (immediate == 32'd4)
            $display("PASS: B-type immediate generated correctly");
        else
            $display("FAIL: B-type immediate");


        if (branchTarget == 32'd16)
            $display("PASS: Branch target = 16");
        else
            $display("FAIL: Branch target expected 16, got %h",
                     branchTarget);


        //allow next rising edge to load branch target
        #9;

        if (currentPC == 32'd16)
            $display("PASS: PC selected branch target");
        else
            $display("FAIL: PC branch update");


        $display("Task 1 test complete");

        $finish;

    end

endmodule