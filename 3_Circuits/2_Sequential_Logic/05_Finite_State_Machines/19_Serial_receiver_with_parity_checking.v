module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); 
    parameter s0=0,s1=1,s2=2,s3=3,s4=4,s5=5,s6=6,s7=7,s8=8,s9=9,sp=10,s10=11,s11=12;
    
    reg [3:0] s, ns;
    reg [7:0] out;
    wire odd;
    wire parity_reset;

    // Reset parity module when not actively receiving a frame
    assign parity_reset = reset || (s == s0) || (s == s10) || (s == s11);

    // Instantiate parity module outside always blocks
    parity uut (
        .clk(clk),
        .reset(parity_reset),
        .in(in),
        .odd(odd)
    );
    
    always @ (posedge clk) begin
        if(reset) begin
            s <= s0;
            out <= 8'd0;
        end        
        else begin
            s <= ns;
            if (s >= s1 && s <= s8)
                out <= {in, out[7:1]};
        end
    end
    
    always @ (*) begin
        case(s)
            s0:  ns = (!in) ? s1 : s0;
            s1:  ns = s2;
            s2:  ns = s3;
            s3:  ns = s4;
            s4:  ns = s5;
            s5:  ns = s6;
            s6:  ns = s7;
            s7:  ns = s8;
            s8:  ns = s9;          // 8th data bit received; next is parity bit
            s9:  ns = sp;          // 9th bit (parity) sampled by uut; next is stop bit
            sp: begin              // 10th bit (stop bit) & parity check
                if (in)
                    ns = odd ? s10 : s0; // Valid stop bit: done only if parity is odd
                else
                    ns = s11;            // Missing stop bit: wait for line to go high
            end
            s10: ns = (!in) ? s1 : s0;
            s11: ns = (in) ? s0 : s11;
            default: ns = s0;
        endcase
    end
    
    assign done = (s == s10);
    assign out_byte = done ? out : 8'd0;

endmodule
