module top_module(
    input clk,
    input reset,    // Synchronous reset
    input in,
    output disc,
    output flag,
    output err
);

    parameter NONE    = 4'd0,
              ONE     = 4'd1,
              TWO     = 4'd2,
              THREE   = 4'd3,
              FOUR    = 4'd4,
              FIVE    = 4'd5,
              SIX     = 4'd6,
              ERROR   = 4'd7,
              DISCARD = 4'd8,
              FLAG    = 4'd9;

    reg [3:0] s, ns;

    // State flip-flops (sequential)
    always @(posedge clk) begin
        if (reset)
            s <= NONE;
        else
            s <= ns;
    end

    // State transition logic (combinational)
    always @(*) begin
        case (s)
            NONE:    ns = in ? ONE   : NONE;
            ONE:     ns = in ? TWO   : NONE;
            TWO:     ns = in ? THREE : NONE;
            THREE:   ns = in ? FOUR  : NONE;
            FOUR:    ns = in ? FIVE  : NONE;
            FIVE:    ns = in ? SIX   : DISCARD;
            SIX:     ns = in ? ERROR : FLAG;
            ERROR:   ns = in ? ERROR : NONE;
            DISCARD: ns = in ? ONE   : NONE;
            FLAG:    ns = in ? ONE   : NONE;
            default: ns = NONE;
        endcase
    end

    // Moore output logic
    assign disc = (s == DISCARD);
    assign flag = (s == FLAG);
    assign err  = (s == ERROR);

endmodule
