`timescale 1ns/1ns
module mem(clk , rst , address , mem_read_data , write_data , read_data , mem_write);
    input clk , rst , mem_write , mem_read_data;
    input [4:0] address ;
    input [7:0] write_data ;
    output reg [7:0] read_data;
    //reg [7:0] data [0:31];
    //reg [7:0] inst [0:31];
    reg [7:0] data [0:31];
    initial begin
        $readmemb("inst.mem" ,data , 0 , 7 );
        $readmemb("data.mem" , data  , 8 , 31 );

    end
    always@(posedge clk )
    begin
        if(mem_write == 1)
        begin
            data[address] <= write_data; 
        end
        if(mem_read_data == 1)
        begin
            read_data <= data[address] ; 
        end
        else
        begin
            read_data <= data[address];
        end

        
    end
    //    assign read_data = data[address];
endmodule