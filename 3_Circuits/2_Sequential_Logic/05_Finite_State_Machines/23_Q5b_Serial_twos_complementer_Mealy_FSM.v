module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
    parameter A = 1'b0, B = 1'b1;
    
    reg s, ns;
    
    // State flip-flop with asynchronous reset
    always @ (posedge clk or posedge areset) begin
        if (areset)
            s <= A;
        else
            s <= ns;
    end
    
    // Next-state logic (combinational)
    always @ (*) begin
        case (s)
            A: ns = x ? B : A; // Stay in A until the first '1' arrives
            B: ns = B;         // Stay in B permanently until areset
        endcase
    end
    
    // Mealy output logic (depends on both current state s and input x)
    assign z = (s == A) ? x : ~x;

endmodule
