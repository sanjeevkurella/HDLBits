module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input [3:1] r,   // request
    output [3:1] g   // grant
);
    parameter A=0, B=1, C=2, D=3;
    reg [1:0] s, ns;

    always @ (posedge clk) begin
        if (!resetn)
            s <= A;
        else
            s <= ns;
    end

    always @ (*) begin
        case (s)
            A: begin
                if (r[1])
                    ns = B;
                else if (r[2])
                    ns = C;
                else if (r[3])
                    ns = D;
                else
                    ns = A;
            end
            B: begin
                if (r[1])
                    ns = B;
                else
                    ns = A;
            end
            C: begin
                if (r[2])
                    ns = C;
                else
                    ns = A;
            end
            D: begin
                if (r[3])
                    ns = D;
                else
                    ns = A;
            end
            default: ns = A;
        endcase
    end

    assign g[1] = (s == B);
    assign g[2] = (s == C);
    assign g[3] = (s == D);

endmodule
