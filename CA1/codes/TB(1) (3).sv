`timescale 1ns/1ns
module TB();
    
    reg clk,rst,start,run,fail,done;
    reg[1:0]move;

    main_module UUT(clk,rst,start,run,fail,done,move);

    initial begin
        clk=0;
        start=0;
        rst=0;

    end    

    always
        #2 clk=~clk;

    initial begin
        #3
            rst=1;

        #3  
            rst=0;    
        
        #3
            start=1;
        #5
            start=0;   
             
        #1000
        $stop;

    end        

endmodule