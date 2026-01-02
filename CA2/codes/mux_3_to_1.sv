`timescale 1ns/1ns
module mux_3_to_1(input [1:0]select,[31:0] inp1 ,[31:0] inp2 ,[31:0] inp3 ,output reg [31:0]out );
    always@(*)begin
        case(select)
            2'b00 : out = inp1 ;
            2'b01 : out = inp2;
            2'b10 : out = inp3;
            default : out = 32'b0;
        endcase
    end
    
endmodule