module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    output walk_left,
    output walk_right,
    output aaah
);

    parameter LW = 2'b00, LF = 2'b01, RW = 2'b10, RF = 2'b11;
    reg [1:0] state, next_state;

    // 1. State Register (Sequential with Async Reset)
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= LW;
        else
            state <= next_state;
    end

    // 2. Next State Logic (Falling takes priority over bumping)
    always @(*) begin
        case (state)
            LW: begin
                if (!ground)
                    next_state = LF;
                else if (bump_left)
                    next_state = RW;
                else
                    next_state = LW;
            end

            LF: begin
                if (ground)
                    next_state = LW;
                else
                    next_state = LF;
            end

            RW: begin
                if (!ground)
                    next_state = RF;
                else if (bump_right)
                    next_state = LW;
                else
                    next_state = RW;
            end

            RF: begin
                if (ground)
                    next_state = RW;
                else
                    next_state = RF;
            end

            default: next_state = LW;
        endcase
    end

    // 3. Output Logic (Combinational using Continuous Assignments)
    assign walk_left  = (state == LW);
    assign walk_right = (state == RW);
    assign aaah       = (state == LF) || (state == RF);

endmodule
