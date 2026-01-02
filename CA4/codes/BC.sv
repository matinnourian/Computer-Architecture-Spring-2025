
`define NOB 2'b00
`define BEQ 2'b01
`define BNE 2'b10


`define NOJ  2'b00 
`define JAL  2'b10
`define JALR 2'b01

module BranchController(branchE, jumpE, zero, PCSrcE);

    input zero;
    input [1:0] branchE;
    input [1:0] jumpE;

    output reg [1:0] PCSrcE;
    
    always @(jumpE, zero, branchE) begin
        case(branchE)
            `NOB : PCSrcE <= (jumpE == `JAL)  ? 2'b01 :
                             (jumpE == `JALR) ? 2'b10 : 2'b00;

            `BEQ : PCSrcE <= (zero)           ? 2'b01 : 2'b00;
            `BNE : PCSrcE <= (~zero)          ? 2'b01 : 2'b00;
        endcase
    end

endmodule