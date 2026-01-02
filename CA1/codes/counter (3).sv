module COUNTER(rst,clk,up,down,count,load);

    input rst,up,down,clk,load;
    output reg[3:0]count;

    always @(posedge clk or posedge rst) begin
        if(rst)begin 
            count=0;
        end
        else begin

        if(load)
            count=0;

        else if (up )
            count=count+1;

        else if (down)
            count=count-1; 
        end   
    end

endmodule