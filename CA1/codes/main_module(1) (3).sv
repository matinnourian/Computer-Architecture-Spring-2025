module main_module(clk,rst,start,run,fail,done,move);

input clk,rst,start,run;
output fail,done;
output reg[1:0]move;

reg[3:0]X;
reg[3:0]Y;
reg D_in,D_out,WR,RD,up,right,left,down,pop,push,up_x,down_x,up_y,down_y,load_x,load_y,count_enable;
reg[7:0]stck_ptr;
reg[1:0]data_in,data_out;

controller controller(run,up,right,left,down,X,Y,stck_ptr,RD,WR,rst,pop,push,clk,D_out,start,D_in,fail,done,data_in,data_out,up_x,down_x,up_y,down_y,load_x,load_y,count_enable,move);

DATAPATH datapath(clk,run,rst,push,pop,data_in,stck_ptr,data_out,move,X,Y,up_x,down_x,up_y,down_y,load_x,load_y,count_enable);

map_memory maze(X,Y,D_in,D_out,RD,WR,clk,rst,up,right,left,down);



endmodule
