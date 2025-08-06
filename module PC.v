module PC (
	input wire clk,
	input wire rst_n,
	input wire load,
	input wire PCSrc,
	input wire [31:0] ImmExt,
	output reg [31:0] PC
);
always @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		PC <= 32'b0;
	end
	else if (load) begin
		PC <= PCSrc? (PC + ImmExt):(PC + 4) ;
	end
 end 

endmodule
