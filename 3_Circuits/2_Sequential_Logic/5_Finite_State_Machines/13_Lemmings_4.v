module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging
);

    parameter lw=3'd0, lf=3'd1, rw=3'd2, rf=3'd3, digl=3'd4, digr=3'd5, splash=3'd6;

    reg [2:0] state, next_state;
    reg [4:0] s; // Fall cycle counter (0 to 20)

    // 1. State Register & Fall Counter (Sequential)
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= lw;
            s <= 5'd0;
        end
        else begin
            state <= next_state;
            if (state == lf || state == rf) begin
                if (s < 5'd20)
                    s <= s + 5'd1;
            end
            else begin
                s <= 5'd0;
            end
        end
    end

    // 2. Next-State Logic (Combinational)
    always @(*) begin
        case (state)
            lw: begin
                if (!ground)         next_state = lf;
                else if (dig)        next_state = digl;
                else if (bump_left)  next_state = rw;
                else                 next_state = lw;
            end

            rw: begin
                if (!ground)         next_state = rf;
                else if (dig)        next_state = digr;
                else if (bump_right) next_state = lw;
                else                 next_state = rw;
            end

            lf: begin
                if (ground)          next_state = (s >= 5'd20) ? splash : lw;
                else                 next_state = lf;
            end

            rf: begin
                if (ground)          next_state = (s >= 5'd20) ? splash : rw;
                else                 next_state = rf;
            end

            digl: begin
                if (!ground)         next_state = lf;
                else                 next_state = digl;
            end

            digr: begin
                if (!ground)         next_state = rf;
                else                 next_state = digr;
            end

            splash: begin
                next_state = splash; // Stay splattered until areset
            end

            default: next_state = lw;
        endcase
    end

    // 3. Moore Output Logic (All outputs are 0 in splash state)
    assign walk_left  = (state == lw);
    assign walk_right = (state == rw);
    assign aaah       = (state == lf) || (state == rf);
    assign digging    = (state == digl) || (state == digr);

endmodule
