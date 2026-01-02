`timescale 1ns/1ns
module RISCV(input clk,rst);
    reg[2:0]func3,alu_control,immsrc;
    reg[6:0]func7,opcode;
    reg regwrite,mem_write,alusrc,zero;
    reg[1:0]pc_src,result_src;
    controller controll( zero ,func3 , func7 , opcode ,  regwrite,mem_write,alusrc,pc_src,result_src,alu_control,immsrc);
    data_path datapath( clk , rst, mem_write , alusrc , regwrite ,pc_src , result_src , alu_control ,immsrc, zero ,  opcode , func3 ,  func7);

endmodule