module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
);
    parameter A=0, F1=1, X0=2, X1=3, X10=4, G1=5, G2=6, G_PERM=7, G_ZERO=8;
    reg [3:0] s, ns;

    always @ (posedge clk) begin
        if (!resetn)
            s <= A;
        else
            s <= ns;
    end

    always @ (*) begin
        case (s)
            A:      ns = F1;            // Wait for resetn de-assertion
            F1:     ns = X0;            // Output f = 1 for 1 clock cycle
            X0:     ns = x ? X1 : X0;   // Looking for first '1'
            X1:     ns = x ? X1 : X10;  // Saw '1', looking for '0'
            X10:    ns = x ? G1 : X0;   // Saw '10', looking for '1'
            G1:     ns = y ? G_PERM : G2;     // g = 1, check y (cycle 1)
            G2:     ns = y ? G_PERM : G_ZERO; // g = 1, check y (cycle 2)
            G_PERM: ns = G_PERM;        // Maintain g = 1 until reset
            G_ZERO: ns = G_ZERO;        // Maintain g = 0 until reset
            default: ns = A;
        endcase
    end

    assign f = (s == F1);
    assign g = (s == G1) || (s == G2) || (s == G_PERM);

endmodule
