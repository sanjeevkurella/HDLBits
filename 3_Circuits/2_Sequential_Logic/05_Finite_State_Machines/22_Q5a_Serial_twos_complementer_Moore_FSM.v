module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
    parameter s0 = 2'd0, s1 = 2'd1, s2 = 2'd2;
    
    reg [1:0] s, ns;
    
    always @ (posedge clk or posedge areset) begin
        if (areset)
            s <= s0;
        else
            s <= ns;
    end
    
    always @ (*) begin
        case (s)
            s0: ns = x ? s1 : s0; // Before first 1
            s1: ns = x ? s2 : s1; // After first 1 (outputting 1)
            s2: ns = x ? s2 : s1; // After first 1 (outputting 0)
            default: ns = s0;
        endcase
    end
    
    assign z = (s == s1);

endmodule
