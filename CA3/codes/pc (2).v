`timescale 1ns/1ns
module PC_register(clk,rst,PCNext,PC,pc_en);
    input clk,rst,pc_en;
    input [4:0]PCNext;
    output reg [4:0]PC;
    always @(posedge clk or posedge rst) begin
        if(rst)
            PC<=5'd0;
        else begin
            if(pc_en)
                PC <= PCNext;

        end
    end  
endmodule
