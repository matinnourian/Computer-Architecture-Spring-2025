`timescale 1ns/1ns
module DATAPATH(clk,rst,pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,alu_control,push,pop,mem_read_data,pc_en,opcode,zero);

    input clk,rst,pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,push,pop,mem_read_data,pc_en;
    input[1:0]alu_control;
    output zero;

    output[2:0]opcode;

    wire[7:0] d_out_stack,mem_out,ir_out,d_in,alu_out,a,b;

    wire[4:0]tos_sub_1,tos_plus_1,selected_tos,tos,adr,pc,pc_plus_1,pc_next;


    mux_2_to_1_5b pc_mux(pc_src,ir_out[4:0] ,pc_plus_1 ,pc_next );

    PC_register pc_reg(clk,rst,pc_next,pc,pc_en);

    adder add(5'b00001,pc,pc_plus_1);

    mux_2_to_1_5b mem_mux(adr_src,ir_out[4:0]  ,pc,adr);

    mem memory(clk , rst , adr , mem_read_data , d_out_stack , mem_out , mem_write);

    register ir (clk,rst,mem_out,ir_out,ir_write);
  
    mux_2_to_1 stack_mux(stck_src,mem_out ,alu_out ,d_in );

    add_sub add_and_sub(tos,tos_plus_1,tos_sub_1);

    mux_2_to_1_5b tos_mux(tos_src,tos_sub_1 ,tos_plus_1 ,selected_tos );

    register_5b reg_tos (clk,rst,selected_tos,tos,en_tos);

    stack stck(clk , push , pop , rst , d_in  , d_out_stack,tos ,zero);

    register reg_a (clk,rst,d_out_stack,a,en_a);

    register reg_b (clk,rst,d_out_stack,b,en_b);

    ALU alu(alu_control , a, b  , alu_out);


    assign opcode=ir_out[7:5];

endmodule