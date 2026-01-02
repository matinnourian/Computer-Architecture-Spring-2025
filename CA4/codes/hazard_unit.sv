
module hazard_unit( reg_write_m,reg_write_d, result_src_e,pcsrc,result_src_m,result_src_w , rs1_d,rs2_d,rs1_e,rs2_e,rd_e,rd_m,rd_w,
   stall_f,stall_d,flush_d,flush_e, forward_a_e,forward_b_e);


    input reg_write_m,reg_write_d;
    input[1:0] result_src_e,pcsrc,result_src_m,result_src_w ;
    input[4:0] rs1_d,rs2_d,rs1_e,rs2_e,rd_e,rd_m,rd_w;
    output stall_f,stall_d,flush_d,flush_e;
    output[1:0] forward_a_e,forward_b_e;


  wire lw_stall;
  wire dependency_1_2;

  assign forward_a_e=((rs1_e==rd_m && reg_write_m)&&rs1_e!=0)?2'b10:

       (((rs1_e==rd_w && reg_write_d)&&rs1_e!=0) || (rs1_e==rd_w && result_src_w==2'b11 && rs1_e!=0))?2'b01:
       
      (rs1_e==rd_m && result_src_m==2'b11 && rs1_e!=0)?2'b11:
       2'b00;



  assign forward_b_e=((rs2_e==rd_m && reg_write_m)&&rs2_e!=0)?2'b10:
      (((rs2_e==rd_w && reg_write_d)&&rs2_e!=0) || (rs2_e==rd_w && result_src_w==2'b11 && rs2_e!=0))?2'b01:
       (rs2_e==rd_m && result_src_m==2'b11 && rs2_e!=0)?2'b11:
       2'b00;   

  assign lw_stall=((rs1_d==rd_e)||(rs2_d==rd_e))&&result_src_e==2'b01;
  assign stall_f=lw_stall;
  assign stall_d=lw_stall;


  assign flush_e=lw_stall || (pcsrc==2'b01) || (pcsrc==2'b10);

  
  assign flush_d=(pcsrc==2'b01)?1:0;




  
endmodule
