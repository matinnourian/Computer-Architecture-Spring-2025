`timescale 1ns/1ns
module stack(clk , push , pop , rst , run , data_in ,stk_ptr, data_out , move, index );
    input push , pop , rst , run , clk ;
    input [1:0] data_in ; 
    input [7:0]index;
    output reg [7:0]stk_ptr = 0;
    output reg [1:0]data_out , move;
    reg [1:0] stk_mem [0:255];


    always@(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            integer i;
                for (i = 0 ; i < stk_ptr ; i = i + 1)
                    begin
                        stk_mem[i] = 2'bxx;
                    end
                stk_ptr = 0 ;

        end
        else if(push)
        begin 
            stk_mem[stk_ptr] = data_in;
            stk_ptr = stk_ptr + 1;
        end

        else if(pop)
        begin
            if(stk_ptr >= 1)
            begin
                data_out = stk_mem[stk_ptr - 1] ;
                stk_mem[stk_ptr - 1 ] = 2'bxx;
                stk_ptr = stk_ptr - 1;
            end
        end

        else begin
            move=stk_mem[index];    
        end

    end

endmodule