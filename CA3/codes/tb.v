`timescale 1ns/1ns
module TB();
    reg rst , clk;
    multicycle UUT(rst , clk);
    initial begin 
        clk = 0 ;
        rst = 1;
    end
    always #3 clk = ~clk;
    initial
    begin
        #10 rst = 0;
        #1000
        $stop;
    end

endmodule