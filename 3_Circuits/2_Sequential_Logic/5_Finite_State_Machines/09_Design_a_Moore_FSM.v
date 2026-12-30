module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output reg fr3,
    output reg fr2,
    output reg fr1,
    output reg dfr
);

    // 6 States needed to track water level + direction of change
    parameter A_BELOW_S1   = 3'b000; // Below S1 (Reset state)
    parameter B_FALLING    = 3'b001; // Between S1 and S2 (Level was falling)
    parameter B_RISING     = 3'b010; // Between S1 and S2 (Level was rising)
    parameter C_FALLING    = 3'b011; // Between S2 and S3 (Level was falling)
    parameter C_RISING     = 3'b100; // Between S2 and S3 (Level was rising)
    parameter D_ABOVE_S3   = 3'b101; // Above S3

    reg [2:0] state, next_state;

    // 1. State Register (Sequential Logic)
    always @(posedge clk) begin
        if (reset)
            state <= A_BELOW_S1;
        else
            state <= next_state;
    end

    // 2. Next State Logic (Combinational Logic)
    always @(*) begin
        case (state)
            A_BELOW_S1: begin
                if (s == 3'b000)
                    next_state = A_BELOW_S1;
                else if (s == 3'b001)
                    next_state = B_RISING;
                else
                    next_state = A_BELOW_S1;
            end

            B_FALLING: begin
                if (s == 3'b000)
                    next_state = A_BELOW_S1;
                else if (s == 3'b001)
                    next_state = B_FALLING;
                else if (s == 3'b011)
                    next_state = C_RISING;
                else
                    next_state = B_FALLING;
            end

            B_RISING: begin
                if (s == 3'b000)
                    next_state = A_BELOW_S1;
                else if (s == 3'b001)
                    next_state = B_RISING;
                else if (s == 3'b011)
                    next_state = C_RISING;
                else
                    next_state = B_RISING;
            end

            C_FALLING: begin
                if (s == 3'b001)
                    next_state = B_FALLING;
                else if (s == 3'b011)
                    next_state = C_FALLING;
                else if (s == 3'b111)
                    next_state = D_ABOVE_S3;
                else
                    next_state = C_FALLING;
            end

            C_RISING: begin
                if (s == 3'b001)
                    next_state = B_FALLING;
                else if (s == 3'b011)
                    next_state = C_RISING;
                else if (s == 3'b111)
                    next_state = D_ABOVE_S3;
                else
                    next_state = C_RISING;
            end

            D_ABOVE_S3: begin
                if (s == 3'b111)
                    next_state = D_ABOVE_S3;
                else if (s == 3'b011)
                    next_state = C_FALLING;
                else
                    next_state = D_ABOVE_S3;
            end

            default: next_state = A_BELOW_S1;
        endcase
    end

    // 3. Output Logic (Moore Machine)
    always @(*) begin
        case (state)
            A_BELOW_S1: begin
                {fr3, fr2, fr1, dfr} = 4'b1111;
            end
            B_FALLING: begin
                {fr3, fr2, fr1, dfr} = 4'b0111;
            end
            B_RISING: begin
                {fr3, fr2, fr1, dfr} = 4'b0110;
            end
            C_FALLING: begin
                {fr3, fr2, fr1, dfr} = 4'b0011;
            end
            C_RISING: begin
                {fr3, fr2, fr1, dfr} = 4'b0010;
            end
            D_ABOVE_S3: begin
                {fr3, fr2, fr1, dfr} = 4'b0000;
            end
            default: begin
                {fr3, fr2, fr1, dfr} = 4'b1111;
            end
        endcase
    end

endmodule
