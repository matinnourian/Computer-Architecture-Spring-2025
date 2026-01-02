module INDEX_COUNTER(rst,clk,count,count_enable);

input rst,clk,count_enable;
output reg[7:0]  count;

always@(posedge clk or posedge rst)begin 

    if(rst)
        count=0;

    else if (count_enable)
        count=count+1;

end


endmodule