`timescale 1ns / 1ps

module TopLevelProcessor (
    input wire clk,
    input wire rst,

    input wire [15:0] switches,
    output wire [15:0] leds
);

    // ==================================================
    // CLOCKING WIZARD
    // Basys 3 input clock = 100 MHz
    // Processor clock     = 10 MHz
    // ==================================================

    wire proc_clk;
    wire clk_locked;
    wire proc_rst;

    clk_wiz_0 clock_generator (
        .clk_in1(clk),
        .clk_out1(proc_clk),
        .reset(rst),
        .locked(clk_locked)
    );

    // Keep processor in reset until the generated
    // 10 MHz clock becomes stable.
    assign proc_rst = rst | ~clk_locked;


    // ==================================================
    // PROGRAM COUNTER SIGNALS
    // ==================================================

    wire [31:0] currentPC;
    wire [31:0] pcPlus4;
    wire [31:0] branchTarget;
    wire [31:0] nextPC;

    wire PCSrc;


    // ==================================================
    // INSTRUCTION SIGNALS
    // ==================================================

    wire [31:0] instruction;
    wire [31:0] immediate;


    // ==================================================
    // MAIN CONTROL SIGNALS
    // ==================================================

    wire RegWrite;
    wire ALUSrc;
    wire MemRead;
    wire MemWrite;
    wire MemtoReg;
    wire Branch;

    wire [1:0] ALUOp;


    // ==================================================
    // REGISTER FILE SIGNALS
    // ==================================================

    wire [31:0] readData1;
    wire [31:0] readData2;
    wire [31:0] writeBackData;


    // ==================================================
    // ALU SIGNALS
    // ==================================================

    wire [3:0] ALUControlSignal;

    wire [31:0] aluInputB;
    wire [31:0] aluResult;

    wire Zero;
    wire LessThan;


    // ==================================================
    // MEMORY SIGNALS
    // ==================================================

    wire [31:0] memoryReadData;


    // ==================================================
    // PROGRAM COUNTER
    // ==================================================

    ProgramCounter program_counter (
        .clk(proc_clk),
        .rst(proc_rst),
        .nextPC(nextPC),
        .currentPC(currentPC)
    );


    // ==================================================
    // INSTRUCTION MEMORY
    // ==================================================

    instructionMemory instruction_memory (
        .instAddress(currentPC),
        .instruction(instruction)
    );


    // ==================================================
    // MAIN CONTROL
    // ==================================================

    MainControl main_control (
        .opcode(instruction[6:0]),

        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .MemtoReg(MemtoReg),
        .Branch(Branch),

        .ALUOp(ALUOp)
    );


    // ==================================================
    // IMMEDIATE GENERATOR
    // ==================================================

    immGen immediate_generator (
        .instruction(instruction),
        .immediate(immediate)
    );


    // ==================================================
    // REGISTER FILE
    //
    // rs1 = instruction[19:15]
    // rs2 = instruction[24:20]
    // rd  = instruction[11:7]
    // ==================================================

    RegisterFile register_file (
        .clk(proc_clk),
        .rst(proc_rst),

        .WriteEnable(RegWrite),

        .rs1(instruction[19:15]),
        .rs2(instruction[24:20]),
        .rd(instruction[11:7]),

        .WriteData(writeBackData),

        .ReadData1(readData1),
        .readData2(readData2)
    );


    // ==================================================
    // ALU CONTROL
    // ==================================================

    ALUControl alu_control (
        .ALUOp(ALUOp),

        .funct3(instruction[14:12]),
        .funct7(instruction[31:25]),

        .ALUControl(ALUControlSignal)
    );


    // ==================================================
    // ALU SOURCE MUX
    //
    // ALUSrc = 0 -> register rs2
    // ALUSrc = 1 -> immediate
    // ==================================================

    mux2 alu_source_mux (
        .in0(readData2),
        .in1(immediate),
        .sel(ALUSrc),
        .out(aluInputB)
    );


    // ==================================================
    // ALU
    // ==================================================

    ALU alu (
        .A(readData1),
        .B(aluInputB),

        .ALUcontrol(ALUControlSignal),

        .ALUresult(aluResult),
        .Zero(Zero),
        .LessThan(LessThan)
    );


    // ==================================================
    // MEMORY SYSTEM
    //
    // Reuses Lab 8 memory-mapped I/O system.
    // ==================================================

    addressDecoderTop memory_system (
        .clk(proc_clk),
        .rst(proc_rst),

        .address(aluResult),

        .readEnable(MemRead),
        .writeEnable(MemWrite),

        .writeData(readData2),

        .switches(switches),

        .readData(memoryReadData),

        .leds(leds)
    );


    // ==================================================
    // WRITE-BACK MUX
    //
    // MemtoReg = 0 -> ALU result
    // MemtoReg = 1 -> memory data
    // ==================================================

    mux2 writeback_mux (
        .in0(aluResult),
        .in1(memoryReadData),

        .sel(MemtoReg),

        .out(writeBackData)
    );


    // ==================================================
    // PC + 4
    // ==================================================

    pcAdder normal_pc_adder (
        .currentPC(currentPC),
        .pcPlus4(pcPlus4)
    );


    // ==================================================
    // BRANCH TARGET
    // ==================================================

    branchAdder branch_pc_adder (
        .currentPC(currentPC),
        .immediate(immediate),
        .branchTarget(branchTarget)
    );


    // ==================================================
    // BRANCH DECISION
    //
    // ==================================================

    reg branch_taken;
    always @(*) begin
        if (Branch) begin
            case (instruction[14:12]) // funct3
                3'b000: branch_taken = Zero;      // BEQ
                3'b001: branch_taken = ~Zero;     // BNE
                3'b100: branch_taken = LessThan;  // BLT (NEW)
                default: branch_taken = 1'b0;
            endcase
        end else begin
            branch_taken = 1'b0;
        end
    end

    assign PCSrc = branch_taken;


    // ==================================================
    // NEXT PC MUX
    // ==================================================

    mux2 pc_mux (
        .in0(pcPlus4),
        .in1(branchTarget),

        .sel(PCSrc),

        .out(nextPC)
    );


endmodule