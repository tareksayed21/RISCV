module ALU (A,B,ALUControl,Zero_f,ALUResult,sign_f);
input wire[31:0] A,B;
input wire [2:0] ALUControl; 
output wire Zero_f,sign_f;
output reg [31:0] ALUResult ;
always @(*) begin
	case(ALUControl)
	    3'b000: ALUResult = A + B;       
            3'b001: ALUResult = A << B;       
            3'b010: ALUResult = A - B;          
            3'b100: ALUResult = A ^ B;           
            3'b101: ALUResult = A >> B; 
            3'b110: ALUResult = A | B;           
            3'b111: ALUResult = A & B;           
            default: ALUResult = 32'b0;   
    endcase 
end
assign Zero_f = (ALUResult == 32'b0);
assign sign_f = ALUResult[31];     
  endmodule
