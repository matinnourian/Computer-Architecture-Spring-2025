`timescale 1ns/1ns
module Conroller(clk,rst,pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,alu_control,push,pop,mem_read_data,opcode ,pc_en,zero);
   parameter init = 7'd0, s0 = 7'd1 , s1 = 7'd2 , s2 = 7'd3 , s3 = 7'd4 , s4 = 7'd5 , s5 = 7'd6 , s6 = 7'd7 , s7 = 7'd8 , s8 = 7'd9 , s9 = 7'd10 , s10 = 7'd11 , s11 = 7'd12 , s12 = 7'd13 , s13 = 7'd14 , s14 = 7'd15 , s15 = 7'd16 , s16 = 7'd17 , s17 = 7'd18 , s18 = 7'd19 , s19 = 7'd20 , s20 = 7'd21 , s21 = 7'd22 , s22 = 7'd23;

   input clk, rst , zero;
   input[2:0] opcode;
   output reg pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,push,pop,mem_read_data , pc_en;
   output reg [1:0]alu_control ; 
   reg [4:0] ps , ns;
   always@(posedge clk )
   begin
      if(rst)
         ps <= init;
      else 
         ps <= ns;
   end
   always@(opcode or clk or rst )
   begin 
      case(ps)

      init:
         ns<=s0;

      s0:begin
         if(opcode == 3'd0 || opcode == 3'd1 || opcode == 3'd2)
            ns <= s1;
         if (opcode == 3'd3)
            ns <= s8;
         if(opcode == 3'b100)
            ns <= s12;
         if(opcode == 3'd5)
            ns <= s15;
         if(opcode == 3'd6)
            ns <= s17;
         if(opcode == 3'd7)
            ns <= s18;
      end

      s1: ns <= s2;

      s2: ns <= s3;

      s3: begin
         if (opcode == 3'd0)
            ns <= s4;
         if (opcode == 3'd1)
            ns <= s6;
         if (opcode == 3'd2)
            ns <= s5;
      end

      s4: ns <= s7;

      s5: ns <= s7;

      s6: ns <= s7;

      s7: ns <= init ;

      s8: ns <= s9;

      s9 : ns <= s10;

      s10 : ns <= s11;
      
      s11 : ns <= init;

      s12: ns <= s13;

      s13: ns <= s14 ;

      s14: ns <= init;

      s15 : ns <= s16;

      s16 : ns <= s11;
      
      s17 : ns <= s11;

      s18 : begin 
         if (zero == 1) ns <= s19;
         else ns <= s20 ;
      end

      s19 : ns <= s11;

      s20 : ns <= s11;


      endcase
   end
   always@(ps)
   begin
      {pc_src,adr_src,mem_write,ir_write,stck_src,tos_src,en_tos,en_a,en_b,push,pop,mem_read_data,alu_control,pc_en} = 15'd0;
      case(ps)
      init:begin
         ir_write = 1;
         
      end


      s0 :;
      s1: begin 
         pop = 1 ;
         en_tos = 1;
      end 

      s2: begin
         pop = 1 ;
         en_a = 1;
         en_tos = 1;
      end


      s3: begin
         en_b = 1;
      end

      s4: begin
         push = 1 ;
         en_tos = 1;
         stck_src = 1;
         pc_src = 1;
         pc_en = 1;
         tos_src = 1;
         
      
      end

      s5:begin 
         push = 1 ;
         en_tos = 1;
         stck_src = 1;
         pc_src = 1;
         pc_en = 1;
         tos_src = 1;
         alu_control =2'b10;
      end

      s6: begin
         push = 1 ;
         en_tos = 1;
         stck_src = 1;
         pc_src = 1;
         pc_en = 1;
         tos_src = 1;
         alu_control = 2'b01;
      end

      s7: begin
         adr_src = 1;
      end

      s8: begin
         pop = 1;
         en_tos = 1;
      end

      s9 :begin
         en_a = 1;
      end
      
      s10:
      begin
         alu_control = 2'b11;
         push = 1; 
         tos_src = 1;
         en_tos = 1; 
         stck_src = 1;
         pc_src = 1;
         pc_en = 1 ;
      end

      s11: begin
         adr_src = 1;
      end

      s12: begin
         mem_read_data = 1 ;
      end

      s13: begin
         push = 1;
         tos_src = 1;
         en_tos = 1;
         pc_src = 1; 
         pc_en = 1;
      end

      s14: begin
         adr_src = 1;
      end


     

      s15: begin
         pop = 1 ;
         en_tos = 1;
      end

      s16: begin
         mem_write = 1;
         pc_src = 1;
         pc_en = 1;
      end
      
      s17: begin
         pc_en = 1;
      end

      s18:;

      s19: begin 
         pc_en = 1;
      end 

      s20: begin
         pc_src = 1;
         pc_en = 1;
      end

      endcase
   end



endmodule