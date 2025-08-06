module control_unit (
		input wire [1:0] ALUOP,
		input wire [2:0] funct3,
		input wire [1:0] op_funct,
		output reg [2:0] ALUcontrol
	);

always @(*) begin
	case(ALUOP) 
	2'b00: ALUcontrol = 3'b000;
	2'b01: begin
			case(funct3)
			3'b000: ALUcontrol = 3'b010 ;
			3'b001: ALUcontrol = 3'b010 ;
			3'b100: ALUcontrol = 3'b010 ;
			default: ALUcontrol = 3'b000 ;
			endcase 
		end
	2'b10: begin 
			case(funct3)
			3'b000: ALUcontrol = (op_funct==2'b11) ? 3'b010 : 3'b000;
			3'b001: ALUcontrol = 3'b001 ;
			3'b100: ALUcontrol = 3'b100 ;
			3'b101: ALUcontrol = 3'b101 ;
			3'b110: ALUcontrol = 3'b110 ;
			3'b111: ALUcontrol = 3'b111 ;
			default: ALUcontrol = 3'b000 ;
			endcase
		end
	endcase
end
endmodule
