module top_module (
    input clk,
    input aresetn,    // Asynchronous active-low reset
    input x,
    output z ); 
    parameter s0=0,s1=1,s2=2;
    reg [1:0] s,ns;
    always @ (posedge clk or negedge aresetn) begin
        if(!aresetn) 
            s<=s0;
        else
            s<=ns;
    end
    
    always @ (*)
        begin
            case(s)
                s0:begin
                    if(x) begin
                        ns=s1;
                    	z=0;
                    end
                    else begin
                        ns=s0;
                        z=0;
                    end
                end
                s1:begin
                    if(!x) begin
                        ns=s2;
                        z=0;
                    end
                    else begin
                        ns=s1;
                        z=0;
                    end
                end
                s2:begin
                    if(x) begin
                        ns=s1;
                        z=1;
                    end
                    else begin
                        ns=s0;
                        z=0;
                    end
                end
            endcase
        end
    
                
                    
                    

endmodule
