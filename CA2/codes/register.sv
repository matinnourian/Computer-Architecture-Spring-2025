`timescale 1ns/1ns
module PC_register(input clk,rst,[31:0]PCNext,output reg [31:0]PC);
    always @(posedge clk or posedge rst) begin
        if(rst)
            PC<=32'd0;
        else
            PC <= PCNext;
    end  
endmodule
