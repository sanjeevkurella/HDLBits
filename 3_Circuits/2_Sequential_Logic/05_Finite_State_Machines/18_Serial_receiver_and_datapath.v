module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
	parameter s0=0,s1=1,s2=2,s3=3,s4=4,s5=5,s6=6,s7=7,s8=8,s9=9,s10=10,s11=11;
    
    reg [3:0]s,ns;
    reg [7:0] out;
    
    always @ (posedge clk) begin
        if(reset) begin
            s<=s0;
            out<=0;
        end        
        else begin
            s<=ns;
            if (s >= s1 && s <= s8)
                out <= {in, out[7:1]};
        end
    end
    
    always @ (*) begin
        case(s)
            s0:begin
                if(!in)
                    ns=s1;
                else
                    ns=s0;
            end
            s1:ns=s2;
            s2:ns=s3;
            s3:ns=s4;
            s4:ns=s5;
            s5:ns=s6;
            s6:ns=s7;
            s7:ns=s8;
            s8:ns=s9;
            s9:begin
                if(in)
                    ns=s10;
                else
                    ns=s11;
            end
            s10:begin
                if(!in)
                    ns=s1;
                else
                    ns=s0;
            end
            s11:begin
                if(in)
                    ns=s0;
                else
                    ns=s11;
            end
        endcase
    end
    
    assign done=(s==s10);

    assign out_byte = done ? out : 8'd0;


    // New: Datapath to latch input bits.

endmodule
