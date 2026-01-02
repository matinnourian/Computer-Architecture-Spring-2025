`timescale 1ns/1ns
module mux_2_to_1(input select,[31:0] inp1 ,[31:0] inp2 ,output reg [31:0]out );
    always@(*)begin
        case(select)
            0 : out = inp1 ;
            1 : out = inp2;
            default : out = 32'b0;
        endcase
    end
    
endmodule