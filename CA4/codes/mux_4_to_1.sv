`timescale 1ns/1ns
module mux_4_to_1(input [1:0]select,[31:0] inp1 ,[31:0] inp2 ,[31:0] inp3 , [31:0] inp4 ,output reg [31:0]out );
    always@(*)begin
        case(select)
            2'b00 : out = inp1 ;
            2'b01 : out = inp2;
            2'b10 : out = inp3;
            2'b11 : out = inp4;
            default : out = 32'd0;
        endcase
    end
    
endmodule