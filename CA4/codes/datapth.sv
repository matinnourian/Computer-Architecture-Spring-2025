`timescale 1ns/1ns
module data_path( clk , rst  ,alu_control_d ,immsrc_d, zero_e , opcode , func3 ,func7,stall_f,stall_d,flush_d ,flush_e,forward_a_e,forward_b_e,
                   rs1_d,rs2_d,rs1_e,rs2_e,rd_e,rd_m,rd_w,   reg_write_d,result_src_d,mem_write_d,jump_d,branch_d,alu_src_d ,pcsrc_e,reg_write_m,result_src_e,result_src_m,result_src_w,reg_write_w);


    input clk,rst,stall_f,stall_d,flush_d ,flush_e,reg_write_d,mem_write_d,alu_src_d;
    input[1:0] result_src_d,branch_d,forward_a_e,forward_b_e,jump_d;
    input[2:0] alu_control_d;
    
    input[2:0]immsrc_d;
    output reg zero_e,reg_write_m;
    output [6:0] opcode,func7 ;
    output [2:0] func3;
    output reg[4:0]rs1_e,rs2_e,rd_e,rd_m,rd_w; 

    output [4:0]rs1_d,rs2_d;






    reg[31:0]pc_plus_4_f,pc_target_e,alu_result_e, pc_f_prime,pc_f,pc_d,inst_r_f,inst_r_d,rd1_d,rd2_d,ext_imm_d,pc_plus_4_d;

    reg reg_write_e,mem_write_e,alu_src_e,mem_write_m ;

    output reg[1:0]result_src_e,result_src_m,result_src_w;
    output reg reg_write_w;

    reg[2:0]alu_control_e;
    reg[1:0]branch_e;

    reg[31:0]result_w,src_a_e,src_b_e,write_data_e,rd1_e,rd2_e,pc_e,ext_imm_e,pc_plus_4_e;

    reg[31:0]alu_result_m,write_data_m,pc_plus_4_m;

    reg[31:0]read_data_w,pc_plus_4_w,alu_result_w,read_data_m;  

    reg[1:0]jump_e;
    output reg[1:0] pcsrc_e;


    BranchController BC(branch_e, jump_e,  zero_e, pcsrc_e);

    mux_3_to_1 MUX1(pcsrc_e, pc_plus_4_f ,pc_target_e ,alu_result_e ,pc_f_prime );

     PC_register PC(clk,rst,~stall_f,pc_f_prime,pc_f);

    instruction_mem INST_MEM(pc_f,inst_r_f);

    adder ADDER_4(pc_f , 32'd4 , pc_plus_4_f);

    IF_ID REG_ID_IF(clk,rst,~stall_d,flush_d,inst_r_f,inst_r_d,pc_f,pc_d,pc_plus_4_f,pc_plus_4_d);

    regfile REG_FILE( clk,rst, reg_write_w, inst_r_d[19:15], inst_r_d[24:20],rd_w,result_w, rd1_d,rd2_d);

    


    ext_unit EXTEND(inst_r_d, immsrc_d, ext_imm_d);


    ID_EX  REG_ID_EX(clk,,rst,reg_write_d,result_src_d,mem_write_d,jump_d,branch_d,alu_control_d,alu_src_d ,rd1_d,rd2_d,pc_d,rs1_d,rs2_d,inst_r_d[11:7],ext_imm_d,pc_plus_4_d,flush_e, 
             reg_write_e,result_src_e,mem_write_e,jump_e,branch_e,alu_control_e,alu_src_e,rd1_e,rd2_e,pc_e,rs1_e,rs2_e,rd_e,ext_imm_e,pc_plus_4_e);

 
    mux_3_to_1 MUX2(forward_a_e,rd1_e ,result_w ,alu_result_m ,src_a_e );

    mux_3_to_1 MUX3(forward_b_e,rd2_e ,result_w ,alu_result_m ,write_data_e );

    mux_2_to_1 MUX4(alu_src_e ,write_data_e ,ext_imm_e ,src_b_e );


    adder ADDER2(pc_e , ext_imm_e , pc_target_e);

    ALU ALU_INST(alu_control_e, src_a_e , src_b_e , zero_e , alu_result_e);

    EX_M EX_M_REG(clk,rst, reg_write_e,result_src_e,mem_write_e,alu_result_e,write_data_e,rd_e,pc_plus_4_e,
                    reg_write_m,result_src_m,mem_write_m,alu_result_m,write_data_m,rd_m,pc_plus_4_m);

    Data_mem DATA_MEM( clk, mem_write_m, alu_result_m,write_data_m ,read_data_m)  ;   


    M_WB M_WB_REG(clk,rst,reg_write_m,result_src_m,read_data_m,rd_m,pc_plus_4_m,alu_result_m
                    ,reg_write_w,result_src_w,read_data_w,rd_w,pc_plus_4_w,alu_result_w);   


    mux_4_to_1 MUX5(result_src_w,alu_result_w ,read_data_w ,pc_plus_4_w , ext_imm_e ,result_w )  ;                      



    assign opcode=inst_r_d[6:0];
    assign func3=inst_r_d[14:12];
    assign func7=inst_r_d[31:25];
    assign rs1_d=inst_r_d[19:15];
    assign rs2_d=inst_r_d[24:20];



endmodule
