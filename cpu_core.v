module cpu_core (
    input  wire        clk,
    input  wire        reset,
    output wire [31:0] PC_out,
    output wire [31:0] ALUResult_out,
    output wire [31:0] WriteData_out,
    output wire [31:0] Instr_out
);
    wire [31:0] instr, ReadData, ALUResult, PC, WriteData;
    wire RegWrite, ALUSrc, MemWrite, isJALR, isJAL, isBEQ, Zero;
    wire [1:0] ResultSrc;
    wire [2:0] ImmSrc;
    wire [3:0] ALUCtrl;
 
    imem imem_inst (
        .addr(PC), .instr(instr)
    );
 
    Control_Unit cu (
        .op(instr[6:0]), .funct3(instr[14:12]), .funct7(instr[31:25]),
        .RegWrite(RegWrite), .ALUSrc(ALUSrc), .MemWrite(MemWrite),
        .ResultSrc(ResultSrc), .ImmSrc(ImmSrc), .ALUCtrl(ALUCtrl),
        .isBEQ(isBEQ), .isJAL(isJAL), .isJALR(isJALR)
    );
 
    datapath dp (
        .clk(clk), .reset(reset), .instr(instr),
        .RegWrite(RegWrite), .ALUSrc(ALUSrc), .ALUCtrl(ALUCtrl),
        .MemWrite(MemWrite), .ResultSrc(ResultSrc), .ImmSrc(ImmSrc),
        .isJALR(isJALR), .isJAL(isJAL), .isBEQ(isBEQ),
        .ReadData(ReadData), .WriteData(WriteData),
        .ALUResult(ALUResult), .PC(PC), .Zero(Zero)
    );
 
    dmem dmem_inst (
        .clk(clk), .we(MemWrite), .addr(ALUResult),
        .wd(WriteData), .rd(ReadData)
    );
 
    assign PC_out         = PC;
    assign ALUResult_out  = ALUResult;
    assign WriteData_out  = WriteData;
    assign Instr_out      = instr;
endmodule
 