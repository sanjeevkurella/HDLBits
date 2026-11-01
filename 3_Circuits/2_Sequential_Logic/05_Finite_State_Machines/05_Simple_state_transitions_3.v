module top_module(
    input in,
    input [1:0] state,
    output [1:0] next_state,
    output out); //

    parameter A=0, B=1, C=2, D=3;
    

    always @ (*) begin
        case(state)
            0 : next_state = in ? B : A;
            1 : next_state = in ? B : C;
            2 : next_state = in ? D : A;
            3 : next_state = in ? B : C;
        endcase
    end
    
    assign out = (state == D);

endmodule

