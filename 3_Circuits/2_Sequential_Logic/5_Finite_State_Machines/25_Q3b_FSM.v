module top_module (
    input clk,
    input reset,   // Synchronous reset
    input x,
    output z
);
    parameter a=0,b=1,c=2,d=3,e=4;
    
    reg [2:0] s,ns;
    
    always @ (posedge clk)
        begin
            if(reset)
                s<=a;
            else
                s<=ns;
        end
    always @ (*) begin
        case(s)
            a:begin
                if(x)
                    ns=b;
                else
                    ns=a;
                
            end
            b:begin
                if(x)
                    ns=e;
                else
                    ns=b;
                
            end
            c:begin
                if(x) 
                    ns=b;
                else
                    ns=c;
                
            end
            d:begin
                if(x)
                    ns=c;
                else
                    ns=b;
                
            end
            e:begin
                if(x)
                    ns=e;
                else
                    ns=d;
                
            end
        endcase
    end
    assign z=(s==d)||(s==e);
endmodule
