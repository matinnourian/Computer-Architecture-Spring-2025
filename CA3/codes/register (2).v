`timescale 1ns/1ns
module register(clk,rst,d_in,d_out,en);
    input clk,rst,en;
    input [7:0]d_in;
    output reg [7:0]d_out;
    always @(posedge clk or posedge rst) begin
        if(rst)
            d_out<=8'b00000000;
        else begin
            if(en)
                d_out <= d_in;

        end       
    end  
endmodule

module register_5b(clk,rst,d_in,d_out,en);
    input clk,rst,en;
    input [4:0]d_in;
    output reg [4:0]d_out;
    always @(posedge clk or posedge rst) begin
        if(rst)
            d_out<=5'd0;
        else begin
            if(en)
                d_out <= d_in;

        end       
    end  
endmodule


module mdr_register(clk,rst,d_in,d_out);
    input clk,rst;
    input [7:0]d_in;
    output reg [7:0]d_out;
    always @(posedge clk or posedge rst) begin
        if(rst)
            d_out<=8'd0;
        else 
            d_out <= d_in;
      
    end  
endmodule
