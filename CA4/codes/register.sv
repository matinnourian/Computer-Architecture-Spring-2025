`timescale 1ns/1ns

module PC_register(input clk,rst,en,[31:0]PCNext,output reg [31:0]PC);
    always @(posedge clk or posedge rst) begin
        if(rst)
            PC=32'd0;
        else begin
           if(en) 
            PC = PCNext;
        end
    end  
endmodule


module IF_ID(clk,rst,en,clr,inst,out,pc_f,pc_d,pc_plus_4_f,pc_plus_4_d);

    input clk,rst,en,clr;
    input [31:0] inst,pc_f,pc_plus_4_f;

    output reg [31:0] out,pc_d,pc_plus_4_d;

    
    always @(posedge clk , posedge rst) begin
        if(rst ||  clr)begin
            out=32'd0;
            pc_d = 32'd0;
            pc_plus_4_d = 32'd0;
        end
        else begin
            if(en)begin
                out=inst;
                pc_d=pc_f;
                pc_plus_4_d=pc_plus_4_f;
            end
        end    
    end  


endmodule



module ID_EX(clk,clr,rst,reg_write_d,result_src_d,mem_write_d,jump_d,branch_d,alu_control_d,alu_src_d ,rd1,rd2,pc_d,rs1_d,rs2_d,rd_d,ext_imm_d,pc_plus_4_d,clr, 
             reg_write_e,rsult_src_e,mem_write_e,jump_e,branch_e,alu_control_e,alu_src_e,rd1_e,rd2_e,pc_e,rs1_e,rs2_e,rd_e,ext_imm_e,pc_plus_4_e);


    input clk,clr,rst,reg_write_d,mem_write_d,alu_src_d,clr;
    input[1:0]result_src_d,branch_d,jump_d;
    input[2:0]alu_control_d;
    input[31:0]rd1,rd2,ext_imm_d,pc_plus_4_d,pc_d;
    input[4:0]rs1_d,rs2_d,rd_d;

    output reg reg_write_e,mem_write_e,alu_src_e;
    output reg [1:0]rsult_src_e,jump_e,branch_e;
    output reg [2:0]alu_control_e;
    output reg [4:0]rs1_e,rs2_e,rd_e;
    output reg [31:0]rd1_e,rd2_e,ext_imm_e,pc_e,pc_plus_4_e;


    always @(posedge clk , posedge rst) begin

        if(rst || clr)begin
            reg_write_e=0;
            rsult_src_e=2'b00;
            mem_write_e=0;
            jump_e=2'd0;
            branch_e=2'd0;
            alu_control_e=3'b000;
            alu_src_e=0;
            rd1_e=32'd0;
            rd2_e=32'd0;
            pc_e=32'd0;
            rs1_e=5'd0;
            rs2_e=5'd0;
            ext_imm_e=32'd0;
            pc_plus_4_e=32'd0;
            rd_e = 5'd0;

        end

        else begin
            reg_write_e=reg_write_d;
            rsult_src_e=result_src_d;
            mem_write_e=mem_write_d;
            jump_e=jump_d;
            branch_e<=branch_d;
            alu_control_e=alu_control_d;
            alu_src_e=alu_src_d;
            rd1_e=rd1;
            rd2_e=rd2;
            pc_e=pc_d;
            rs1_e=rs1_d;
            rs2_e=rs2_d;
            ext_imm_e=ext_imm_d;
            pc_plus_4_e=pc_plus_4_d;
            rd_e=rd_d;
            
    end  

    end

endmodule


module EX_M(clk,rst, reg_write_e,result_src_e,mem_write_e,alu_result_e,write_data_e,rd_e,pc_plus_4_e,
                    reg_write_m,result_src_m,mem_write_m,alu_result_m,write_data_m,rd_m,pc_plus_4_m);

    input reg_write_e,mem_write_e,clk,rst;
    input[1:0] result_src_e;
    input[31:0]alu_result_e,write_data_e,pc_plus_4_e;
    input[4:0] rd_e;


    output reg reg_write_m,mem_write_m;
    output reg[1:0]result_src_m;
    output reg[31:0]alu_result_m,write_data_m,pc_plus_4_m;
    output reg[4:0]rd_m;


    always@(posedge clk,posedge rst)begin

        if(rst)begin
            reg_write_m=0;
            mem_write_m=0;
            result_src_m=2'd0;
            alu_result_m=32'd0;
            write_data_m=32'd0;
            rd_m=5'd0;
            pc_plus_4_m=32'd0;
        end

        else begin

            reg_write_m=reg_write_e;
            mem_write_m=mem_write_e;
            result_src_m=result_src_e;
            alu_result_m=alu_result_e;
            write_data_m=write_data_e;
            rd_m=rd_e;
            pc_plus_4_m=pc_plus_4_e;

        end


    end

endmodule


module M_WB(clk,rst,reg_write_m,result_src_m,read_data_m,rd_m,pc_plus_4_m,alu_result_m,
                    reg_write_w,result_src_w,read_data_w,rd_w,pc_plus_4_w,alu_result_w);

    input reg_write_m,clk,rst;
    input[1:0] result_src_m;
    input[31:0]alu_result_m,read_data_m,pc_plus_4_m;
    input[4:0]rd_m;


    output reg reg_write_w;
    output reg[1:0]result_src_w;
    output reg[31:0]alu_result_w,read_data_w,pc_plus_4_w;
    output reg[4:0] rd_w;


    always@(posedge rst,posedge clk)begin


        if(rst)begin
                reg_write_w=0;
                result_src_w=2'd0;
                alu_result_w=32'd0;
                read_data_w=32'd0;
                pc_plus_4_w=32'd0;
                rd_w=5'd0;
        end

        else begin

                reg_write_w=reg_write_m;
                result_src_w=result_src_m;
                alu_result_w=alu_result_m;
                read_data_w=read_data_m;
                pc_plus_4_w=pc_plus_4_m;
                rd_w=rd_m;

        end
    end


endmodule