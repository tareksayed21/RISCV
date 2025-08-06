module data_memory (
    input wire clk, WE,
    input wire [31:0] A,
    input wire [31:0] WD,
    output wire [31:0] RD
);

    reg [31:0] memory [0:63];
    
    
    always @(posedge clk) begin
        if (WE) begin
            memory[A[31:2]] <= WD;
        end
    end
 assign  RD = memory[A[31:2]];

endmodule
