module BranchLogic(
    input wire zero,
    input wire sign,
    input wire [2:0] funct3,
    input wire Branch,
    output wire PCSrc
);
    wire beq, bne, blt;
    
    assign beq = (funct3 == 3'b000) & zero;
    assign bne = (funct3 == 3'b001) & ~zero;
    assign blt = (funct3 == 3'b100) & sign;
    
    assign PCSrc = Branch & (beq | bne | blt);
endmodule