module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output done); //
	
    parameter s0=2'b00,s1=2'b01,s2=2'b10,s3=2'b11;
    
    reg [2:0] s,ns;
    
    always @ (posedge clk) begin
        if(reset)
            s<=s0;
        else
            s<=ns;
    end
    
    always @ (*) begin
        
        case(s)
            s0:
                begin
                    if(in[3])
                        ns=s1;
                    else
                        ns=s0;
                end
            s1:begin
                ns=s2;
            end
            s2:begin
                ns=s3;
            end
            s3:
                begin
                    if(in[3])
                        ns=s1;
                    else
                        ns=s0;
                end
        endcase
    end
    
    assign done=(s==s3);
    // State transition logic (combinational)

    // State flip-flops (sequential)
 
    // Output logic

endmodule
