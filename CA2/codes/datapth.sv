`timescale 1ns/1ns
module data_path(input clk , rst, mem_write,alusrc,regwrite ,[1:0]pcsrc , [1:0]result_src ,[2:0]alu_control ,[2:0]immsrc,output reg zero , [6:0] opcode , [2:0] func3 , [6:0] func7);
    reg [31:0]alu_result , pc_target , pc_plus_4 ,pc_next ,result;
    reg [31:0] pc , inst , srcA , srcB , immext , RD2 ,read_data;
    mux_3_to_1 Mux_3_to_1(pcsrc,pc_plus_4 ,pc_target,alu_result ,pc_next);
    PC_register register(clk,rst,pc_next,pc);
    instruction_mem inst_mem(pc,inst);
    adder adder_1(pc , 32'd4 , pc_plus_4);
    regfile Reg_file(clk,rst, regwrite, inst[19:15], inst[24:20],inst[11:7], result, srcA, RD2);
    ext_unit extend(inst, immsrc, immext);
    mux_2_to_1 Mux_2_to_1(alusrc, RD2,immext ,srcB);
    adder adder_2(pc , immext , pc_target);
    ALU alu(alu_control , srcA , srcB , zero , alu_result);
    Data_mem data_mem( clk,mem_write, alu_result,RD2 ,read_data);
    mux_4_to_1 Mux_4_to_1(result_src,alu_result ,read_data ,pc_plus_4 , immext ,result );
    assign opcode=inst[6:0];
    assign func3=inst[14:12];
    assign func7=inst[31:25];
endmodule