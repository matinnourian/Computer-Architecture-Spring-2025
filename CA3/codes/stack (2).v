`timescale 1ns/1ns
module stack(clk , push , pop , rst , d_in , d_out,stack_ptr,zero);
    input clk , push , pop , rst  ;
    input [7:0] d_in;
    input [4:0]stack_ptr;
    output zero;
    output reg [7:0] d_out;
    reg [7:0] stack_mem [0:31];
    integer i;
    always@(posedge clk or posedge rst)

    begin
        if(rst)
        begin
            
                for (i = 0 ; i < 256 ; i = i + 1)
                    begin
                        stack_mem[i] = 8'bxxxxxxxx;
                    end

        end
        else if(push)
        begin 
            stack_mem[stack_ptr] = d_in;
        end
        else if(pop)
        begin
            if(stack_ptr >= 1)
            begin
                d_out = stack_mem[stack_ptr - 1 ] ;
                stack_mem[stack_ptr - 1 ] = 8'bxxxxxxxx;
            end
        end
        
    end


assign zero=(stack_mem[stack_ptr - 1]==8'b00000000)?1:0;



endmodule