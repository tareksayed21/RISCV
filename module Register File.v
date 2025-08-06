module register_file (
    input wire clk, rst_n, WE3,
    input wire [4:0] A1,
    input wire [4:0] A2,
    input wire [4:0] A3,
    input wire [31:0] WD3,
    output wire [31:0] RD1,
    output wire [31:0] RD2
);

    reg [31:0] mem [0:31];
    
    assign RD1 = (A1 == 5'b0) ? 32'b0 : mem[A1];
    assign RD2 = (A2 == 5'b0) ? 32'b0 : mem[A2];
    integer i;

    
    always @(posedge clk ) begin
       
        if (WE3 && A3!= 5'd0 ) begin
            mem[A3] <= WD3;
        end
    end
    
    

endmodule
