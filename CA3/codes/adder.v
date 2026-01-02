`timescale 1ns/1ns
module adder(input1,input2,out);

   input[4:0] input1,input2;
   output [4:0]out;

   assign out=input1+input2;

endmodule


module add_sub(input1,out1,out2);

    input[4:0] input1;

    output [4:0]out1,out2;


    assign out1=input1+ 5'b00001;
    assign out2=input1- 5'b00001;

endmodule