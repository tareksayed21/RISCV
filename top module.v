module RISC_V (input clk, rst_n);
wire [31:0]SrcA,ALUResult,PC,instr,WriteData,ReadData,SrcB,ImmExt,Result;
wire [2:0]ALUControl;
wire [1:0] ImmSrc,op_funct,ALUOP;
wire zero,ALUSrc,sign,load,PCSrc,RegWrite,ResultSrc,Branch,MemWrite;

ALU ALU(
	.A(SrcA),
	.B(SrcB),
	.ALUControl(ALUControl),
	.ALUResult(ALUResult),
	.Zero_f(zero),
	.sign_f(sign)
	);
PC PC_top(
    .clk(clk),
    .rst_n(rst_n),
    .ImmExt(ImmExt),
    .load(1'b1),
    .PCSrc(PCSrc),
    .PC(PC)
);

IM Instr_mem(
    .PC(PC),
    .Instr(instr)
);

register_file Register_File(
    .A1(instr[19:15]),
    .A2(instr[24:20]),
    .A3(instr[11:7]),
    .WD3(Result),
    .WE3(RegWrite),
    .clk(clk),
    .rst_n(rst_n),
    .RD1(SrcA),
    .RD2(WriteData)
);

data_memory top_Data_mem(
    .A(ALUResult),
    .WD(WriteData),
    .WE(MemWrite),
    .clk(clk),
    .RD(ReadData)
);
control_unit top_CU(
	.ALUOP(ALUOP),
    .funct3(instr[14:12]),
    .op_funct({instr[5],instr[30]}),
    .ALUcontrol(ALUControl)
);
main_decoder decoder(
    .opcode(instr[6:0]),
    .ResultSrc(ResultSrc),
    .ALUSrc(ALUSrc),
    .MemWrite(MemWrite),
    .RegWrite(RegWrite),
    .ImmSrc(ImmSrc),
    .ALUOP(ALUOP),
    .Branch(Branch)
	);
sign_extend top_sign_Extender(
    .Inst(instr),
    .ImmSrc(ImmSrc),
    .ImmExt(ImmExt)
);
BranchLogic Branch_logic(
	.zero(zero),
	.sign(sign),
	.funct3(instr[14:12]),
	.Branch(Branch),
	.PCSrc(PCSrc)
	);

assign Result = ResultSrc ? ReadData : ALUResult;
assign SrcB = ALUSrc ? ImmExt : WriteData;
endmodule
