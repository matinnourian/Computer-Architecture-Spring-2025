`timescale 1ns/1ns
module RISCV(input clk,rst);
    reg[2:0]func3,alu_control,immsrc;
    reg[6:0]func7,opcode;
    reg mem_write_d,alu_src_d,zero_e,stall_f,stall_d,flush_d,flush_e,reg_write_d,reg_write_m,reg_write_w;
    reg[1:0]pcsrc_e,result_src_d,branch_d,result_src_e,result_src_m,result_src_w,forward_a_e,forward_b_e,jump_d;

    reg[2:0]alu_control_d,immsrc_d;

    reg[4:0]rs1_d,rs2_d,rs1_e,rs2_e,rd_e,rd_m,rd_w;

    data_path DATAPATH( clk , rst  ,alu_control_d ,immsrc_d, zero_e , opcode , func3 ,func7,stall_f,stall_d,flush_d ,flush_e,forward_a_e,forward_b_e,
                   rs1_d,rs2_d,rs1_e,rs2_e,rd_e,rd_m,rd_w,   reg_write_d,result_src_d,mem_write_d,jump_d,branch_d,alu_src_d ,pcsrc_e,reg_write_m,result_src_e,result_src_m,result_src_w,reg_write_w);
    
    controller  CONTROLLER( zero_e ,func3,func7,opcode,reg_write_d ,mem_write_d,alu_src_d,result_src_d,branch_d,jump_d,alu_control_d,immsrc_d);




    hazard_unit HAZARD_DETECTION( reg_write_m,reg_write_w, result_src_e ,pcsrc_e,result_src_m,result_src_w , rs1_d,rs2_d,rs1_e,rs2_e,rd_e,rd_m,rd_w,
   stall_f,stall_d,flush_d,flush_e, forward_a_e,forward_b_e);


endmodule