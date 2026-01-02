`timescale 1ns/1ns
module ALU(input [2:0]alu_control , [31:0] srcA , [31:0]srcB , output reg zero , [31:0]result);
    always@(*)
    begin
        case(alu_control)
            3'b000: result = srcA + srcB;
            3'b001: result = srcA - srcB;
            3'b010: result = srcA & srcB;
            3'b011: result = srcA | srcB;
            3'b100: result = srcA ^ srcB;
            3'b101: result = ($signed(srcA) < $signed(srcB)) ? 32'd1 : 32'd0;
            3'b110: result = (srcA < srcB) ? 32'd1 : 32'd0;
            default: result = 32'd0;

    endcase
    end
    assign zero = (srcA - srcB)? 0 : 1;
endmodule