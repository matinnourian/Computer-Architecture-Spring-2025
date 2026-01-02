module DATAPATH(clk,run,rst,push,pop,data_in,stck_ptr,data_out,move,X,Y,up_x,down_x,up_y,down_y,load_x,load_y,count_enable);

input clk,rst,push,pop,up_x,down_x,up_y,down_y,run,load_x,load_y,count_enable;
input[1:0]data_in;
output [7:0]stck_ptr;
output[1:0]data_out,move;
output[3:0]X,Y;

reg[7:0]index;

stack datapath(clk , push , pop , rst , run , data_in ,stck_ptr, data_out , move, index );

COUNTER x_counter(rst,clk,up_x,down_x,X,load_x);

COUNTER y_counter(rst,clk,up_y,down_y,Y,load_y);

INDEX_COUNTER index_counter(rst,clk,index,count_enable);

endmodule