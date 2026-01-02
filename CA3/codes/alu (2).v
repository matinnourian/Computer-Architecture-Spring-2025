`timescale 1ns/1ns
module ALU(alu_control , srcA , srcB  , result);
    input [1:0]alu_control;
    input [7:0] srcA , srcB;
    output reg [7:0]result;
    always@(*)
    begin
        case(alu_control)
            2'b00: result = srcA + srcB;
            2'b01: result = srcA - srcB;
            2'b10: result = srcA & srcB;
            2'b11: result = ~(srcA);
            default: result = 8'd0;

    endcase
    end
endmodule