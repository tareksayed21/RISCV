module main_decoder(
    input wire [6:0] opcode,
    output reg Branch,
    output reg ResultSrc,
    output reg MemWrite,
    output reg ALUSrc,
    output reg [1:0] ImmSrc,
    output reg RegWrite,
    output reg [1:0] ALUOP
);

always @(*) begin
    case (opcode)
        7'b0000011: begin // lw
            RegWrite  = 1;
            ImmSrc    = 2'b00;
            ALUSrc    = 1;
            MemWrite  = 0;
            ResultSrc = 1;
            Branch    = 0;
            ALUOP     = 2'b00;
        end

        7'b0100011: begin // sw
            RegWrite  = 0;
            ImmSrc    = 2'b01;
            ALUSrc    = 1;
            MemWrite  = 1;
            ResultSrc = 0;
            Branch    = 0;
            ALUOP     = 2'b00;
        end

        7'b0110011: begin // R-type
            RegWrite  = 1;
            ImmSrc    = 2'b00; // safe default, unused
            ALUSrc    = 0;
            MemWrite  = 0;
            ResultSrc = 0;
            Branch    = 0;
            ALUOP     = 2'b10;
        end

        7'b0010011: begin // I-type ALU
            RegWrite  = 1;
            ImmSrc    = 2'b00;
            ALUSrc    = 1;
            MemWrite  = 0;
            ResultSrc = 0;
            Branch    = 0;
            ALUOP     = 2'b10;
        end

        7'b1100011: begin // branch
            RegWrite  = 0;
            ImmSrc    = 2'b10;
            ALUSrc    = 0;
            MemWrite  = 0;
            ResultSrc = 0;
            Branch    = 1;
            ALUOP     = 2'b01;
        end

        default: begin
            RegWrite  = 0;
            ImmSrc    = 2'b00;
            ALUSrc    = 0;
            MemWrite  = 0;
            ResultSrc = 0;
            Branch    = 0;
            ALUOP     = 2'b00;
        end
    endcase
end

endmodule
