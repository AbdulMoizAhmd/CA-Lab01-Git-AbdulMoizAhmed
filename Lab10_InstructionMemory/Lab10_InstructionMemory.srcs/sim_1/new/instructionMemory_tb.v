`timescale 1ns / 1ps

module instructionMemory_tb;

    reg [31:0] instAddress;
    wire [31:0] instruction;

    instructionMemory uut (
        .instAddress(instAddress),
        .instruction(instruction)
    );

    task check_instruction;
        input [31:0] address;
        input [31:0] expected;
        begin
            instAddress = address;
            #10;

            if (instruction == expected)
                $display("PASS: Address = %h, Instruction = %h",
                         address, instruction);
            else
                $display("FAIL: Address = %h, Expected = %h, Got = %h",
                         address, expected, instruction);
        end
    endtask


    initial begin

        check_instruction(32'h00000000, 32'h10000A13);
        check_instruction(32'h00000004, 32'h20000A93);
        check_instruction(32'h00000008, 32'h30000B13);
        check_instruction(32'h0000000C, 32'h0F000113);

        check_instruction(32'h00000010, 32'h000AA283);
        check_instruction(32'h00000014, 32'hFE028EE3);
        check_instruction(32'h00000018, 32'h00028513);
        check_instruction(32'h0000001C, 32'h008000EF);

        check_instruction(32'h00000020, 32'hFE0008E3);
        check_instruction(32'h00000024, 32'hFF810113);
        check_instruction(32'h00000028, 32'h00112223);
        check_instruction(32'h0000002C, 32'h01212023);

        check_instruction(32'h00000030, 32'h00050913);
        check_instruction(32'h00000034, 32'h000B2303);
        check_instruction(32'h00000038, 32'h00031A63);
        check_instruction(32'h0000003C, 32'h012A2023);

        check_instruction(32'h00000040, 32'h00090C63);
        check_instruction(32'h00000044, 32'hFFF90913);
        check_instruction(32'h00000048, 32'hFE0006E3);
        check_instruction(32'h0000004C, 32'h000A2023);

        check_instruction(32'h00000050, 32'h00000913);
        check_instruction(32'h00000054, 32'h00000263);
        check_instruction(32'h00000058, 32'h000A2023);
        check_instruction(32'h0000005C, 32'h00012903);

        check_instruction(32'h00000060, 32'h00412083);
        check_instruction(32'h00000064, 32'h00810113);
        check_instruction(32'h00000068, 32'h00008067);

        $display("Instruction Memory Test Complete");

        $finish;

    end

endmodule