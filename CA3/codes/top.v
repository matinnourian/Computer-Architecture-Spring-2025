`timescale 1ns/1ns
module multicycle(rst , clk);
    input rst , clk;
    wire pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,push,pop,mem_read_data , pc_en , zero;
    wire [1:0]alu_control ;
    wire [2:0]opcode;
    DATAPATH dp(clk,rst,pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,alu_control,push,pop,mem_read_data,pc_en,opcode,zero);
    Conroller controller(clk,rst,pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,alu_control,push,pop,mem_read_data,opcode ,pc_en,zero);

endmodule