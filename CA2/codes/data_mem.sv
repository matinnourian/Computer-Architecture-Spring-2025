`timescale 1ns/1ns
module Data_mem ( input clk, WE, [31:0]A,[31:0] WD ,output reg [31:0]RD);
    reg [7:0] data_mem [0:$pow(2, 16)-1];

    reg [31:0] adr;
    assign adr = {A[31:2],2'b00};

    initial $readmemb("Data.mem", data_mem);

    always @(posedge clk) begin
        if (WE)
            {data_mem[adr + 3], data_mem[adr + 2], 
                data_mem[adr + 1], data_mem[adr]} = WD;
    end

    always @( clk, A, WD, WE) begin
           RD = {data_mem[adr ], data_mem[adr + 1],data_mem[adr + 2], data_mem[adr + 3]};
    end

endmodule

