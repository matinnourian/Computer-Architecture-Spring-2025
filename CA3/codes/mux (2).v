`timescale 1ns/1ns
module mux_2_to_1(select,inp1 ,inp2 ,out );
    input select;
    input [7:0] inp1 ,inp2; 
    output reg [7:0]out;

    always@(*)begin
        case(select)
            0 : out = inp1 ;
            1 : out = inp2;
            default : out = 8'b0;
        endcase
    end
    
endmodule


module mux_2_to_1_5b(select,inp1 ,inp2 ,out );
    input select;
    input [4:0] inp1 ,inp2; 
    output reg [4:0]out;

    always@(*)begin
        case(select)
            0 : out = inp1 ;
            1 : out = inp2;
            default : out = 5'b0;
        endcase
    end
    
endmodule

