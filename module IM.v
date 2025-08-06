module IM (
		input wire [31:0] PC,
		output wire [31:0] Instr
	);
reg [31:0] mem [0:63];
initial begin
        $readmemh("program.txt", mem); 
    end
 assign Instr = mem[PC[31:2]];


endmodule    
