module top_module (
    input clk,
    input reset,     // synchronous reset
    input w,
    output z);
    
    parameter s0=0,s1=1,s2=2,s3=3,s4=4,s5=5,s6=6;
    
    reg [2:0] s,ns;
    
    always @ (posedge clk)
        begin
            if(reset)
                s<=s0;
            else
                s<=ns;
        end
    
    always @ (*) begin
        case(s)
            s0:begin
                if(w)
                    ns=s0;
                else
                    ns=s1;
            end
            s1:begin
                if(w)
                    ns=s3;
                else
                    ns=s2;
            end
            s2:begin
                if(w)
                    ns=s3;
                else
                    ns=s4;
            end
            s3:begin
                if(w)
                    ns=s0;
                else
                    ns=s5;
            end
            s4:begin
                if(w)
                    ns=s3;
                else
                    ns=s4;
            end
            s5:begin
                if(w)
                    ns=s3;
                else
                    ns=s2;
            end
        endcase
    end
    
    assign z=(s==s4)||(s==s5);
               
                

endmodule
