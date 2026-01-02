`timescale 1ns/1ns
module TB();

reg clk,rst;

RISCV UUT( clk,rst);
initial begin

clk=0;
rst=0;
end

always #10 clk=~clk;


initial begin

#10
rst=1;
#10
rst=0;
#3000

$stop;


end


endmodule