`timescale 1ns/1ns
module instruction_mem (input [31:0]pc,output [31:0]inst);
    reg [7:0] instmem [0:$pow(2, 16)-1]; 

    wire [31:0] adr;
    assign adr = {pc[31:2], 2'b00}; 

    initial $readmemb("instructions.mem", instmem);

    assign inst = {instmem[adr], instmem[adr + 1], instmem[adr + 2], instmem[adr +3]};
    
endmodule
