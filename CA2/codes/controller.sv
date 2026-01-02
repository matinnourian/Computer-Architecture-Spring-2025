`timescale 1ns/1ns
module controller(input zero ,[2:0]func3,[6:0]func7,[6:0]opcode,output reg regwrite,memwrite,alusrc,[1:0]pc_src,[1:0]result_src,[2:0]alu_control,[2:0]immsrc);

always@(*)begin

    {regwrite,memwrite,alusrc,pc_src,result_src,alu_control,immsrc}=13'd0;
    case(opcode)
        
        7'd51:begin
            if(func3==0 && func7==0)
                regwrite=1;

            if(func3==0 && func7==7'd32)begin
                alu_control=3'b001;
                regwrite=1;
            end

            if(func3==3'd6 && func7==0)begin
                alu_control=3'b011;
                regwrite=1;

            end

            if(func3==3'd7 && func7==0)begin
                alu_control=3'b010;
                regwrite=1;
            end

            if(func3==3'd2 &&  func7==0)begin
                alu_control=3'b101;
                regwrite=1;
            end

        end

        7'd19:begin

            case(func3)
                3'd0:begin
                    alusrc=1;
                    regwrite=1;
                end
                
                
                3'd6:begin
                    alu_control=3'b011;
                    alusrc=1;
                    regwrite=1;
                end

                3'd2:begin
                    alu_control=3'b101;
                    alusrc=1;
                    regwrite=1;
                end

            endcase
        end

        7'd3:begin
            if(func3==3'd2)begin
                result_src=2'b01;
                alusrc=1;
                regwrite=1;
            end

        end

        7'd35:begin
            if(func3==3'd2)begin
                memwrite=1;
                alusrc=1;
                immsrc=3'b001;
            end

        end

        7'd99:begin
            case(func3)
                3'd0:begin
                    if(zero==1)
                        pc_src=2'b01;
                    else
                        pc_src=2'b00;

                    alu_control=3'b001;  
                    immsrc=3'b010;  
                end

                3'd1:begin
                    if(zero==1)
                        pc_src=2'b00;
                    else
                        pc_src=2'b01;

                    alu_control=3'b001;  
                    immsrc=3'b010;   
                end

            endcase
        end

        7'd103:begin
            if(func3==3'd0)begin
                pc_src=2'b10;
                result_src=2'b10;
                alusrc=1;
                regwrite=1;
            end

        end

        7'd111:begin
            pc_src=2'b01;
            result_src=2'b10;
            immsrc=3'b011;
            regwrite=1;
        end

        7'd55:begin
            result_src=2'b11;
            immsrc=3'b100;
            regwrite=1;
        end

    endcase

end


endmodule