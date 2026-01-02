`timescale 1ns/1ns

`define init 4'b0000
`define s1 4'b0001
`define s2 4'b0010
`define s3 4'b0011
`define s4 4'b0100
`define s5 4'b0101
`define s6 4'b0110
`define s7 4'b0111
`define s8 4'b1000
`define s9 4'b1001
`define s10 4'b1010
`define s11 4'b1011
`define s12 4'b1100
`define s13 4'b1101
`define s14 4'b1110
`define s15 4'b1111

module controller(run,up,right,left,down,X,Y,stck_ptr,RD,WR,rst,pop,push,clk,D_out,start,D_in,fail,done,data_in,data_out,up_x,down_x,up_y,down_y,load_x,load_y,count_enable,move);

    input clk,D_out,start,rst,up,right,left,down,run;
    input[7:0]stck_ptr;
    input[1:0]data_out,move;
    input[3:0]X,Y;

    output reg RD,WR,pop,push,D_in,fail,done,up_x,down_x,up_y,down_y,load_x,load_y,count_enable;
    output reg[1:0]data_in;

    reg [3:0]ps,ns;

    always@(posedge rst or posedge clk) 
    begin
        if(rst)
            ps=`init;

        else
            ps<=ns;    
    end

    always@(*)
    begin
 

        case (ps)

            `init:begin
                ns=start?`s1:`init;
            end
            `s1:begin
            if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else 
                ns=`s7; 

            end   

            `s2:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 

            end 

            `s3:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 
            end

            `s4:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 
            end

            `s5:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 
            end


            `s6: begin   
                if (X==15 && Y==15)
                    ns=`s8;
           
                else if(data_out==2'b00)
                    ns=`s9;

                else if (data_out==2'b01)      
                    ns=`s10;

                else if (data_out==2'b10)
                    ns=`s11;

                else if(data_out==2'b11)
                    ns=`s12;
        
            end

            `s7:
                ns=`init;

            `s8:begin
                
                if(rst)
                    ns=`init;

                else if(run)
                    ns=`s13;    

            end  


            `s9:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 
            end   



            `s10:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 
            end 


            `s11:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 
            end


            `s12:begin
            if (X==15 && Y==15)
                ns=`s8;
           
            else if(~up)
                ns=`s2;
            else if (up&~right)      
                ns=`s3;
            else if (up&right&~left)
                ns=`s4;
            else if(up&right&left&~down)
                ns=`s5;
            else begin
                if(stck_ptr!=0) 
                    ns=`s6;
                else
                    ns=`s7;    
                end 
            end

            `s13:begin
                    if(move!=2'b00 && move!=2'b01 && move!=2'b10 && move!=2'b11)  
                        ns=`s8;
                    else
                        ns=`s13;    
            end

                  

        endcase
    end


    always@(*)
    begin
            {RD,WR,pop,push,D_in,fail,done,up_x,down_x,up_y,down_y,load_x,load_y,count_enable}=13'b10000000000000;


            case (ps)
                `init:begin
                        if(start)
                            RD=1;     
                end

                `s1:begin

                    if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;
                
                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))
 
                        {fail}=1'b1; 
                end

                `s2:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0)
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))

                            {fail}=1'b1;    
                    end           
            end 

            `s3:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0) 
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))

                            {fail}=1'b1;    
                    end           
            end 


            `s4:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0) 
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))

                            {fail}=1'b1;    
                    end           
            end 



            `s5:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0) 
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))

                            {fail}=1'b1;    
                    end            
            end 


            `s6: begin 

                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(data_out==2'b00)
                        {up_x}=1'b1;

                    else if (data_out==2'b01)      
                        {down_y}=1'b1;

                    else if (data_out==2'b10)
                        {up_y}=1'b1;

                    else if(data_out==2'b11)
                        {down_x}=1'b11;
                
            end

            `s7:;

            `s8:begin
                
                if(run)
                    {count_enable,load_x,load_y}=3'b111;   
            end   

             `s9:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0) 
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))

                            {fail}=1'b1;    
                    end           
            end    


             `s10:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0 ) 
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))

                            {fail}=1'b1;    
                    end           
            end  



             `s11:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0) 
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))

                            {fail}=1'b1;    
                    end           
            end 


             `s12:begin
                    if (X==15 && Y==15)
                        {done}=1'b1;
           
                    else if(~up)
                        {down_x,D_in,WR,push,data_in}=6'b111100;

                    else if (up&~right)      
                        {up_y,D_in,WR,push,data_in}=6'b111101;

                    else if (up&right&~left)
                        {down_y,D_in,WR,push,data_in}=6'b111110;

                    else if(up&right&left&~down)
                        {up_x,D_in,WR,push,data_in}=6'b111111;

                    else begin
                        if(stck_ptr!=0) 
                            {D_in,WR,pop}=3'b111;
                        else if((X != 0 && Y != 0 && stck_ptr == 0)||(stck_ptr == 0 && up == 1 && left == 1 && down == 1 && right ==1 && X == 0 && Y ==0))
                            {fail}=1'b1;    
                    end           
            end 

            `s13:begin

                    if(move==2'b00)
                        {down_x,count_enable}=2'b11;

                    else if(move==2'b01)
                        {up_y,count_enable}=2'b11;

                    else if(move==2'b10)
                        {down_y,count_enable}=2'b11;

                    else if(move==2'b11)
                        {up_x,count_enable}=2'b11;   
            end

            endcase

    end

endmodule