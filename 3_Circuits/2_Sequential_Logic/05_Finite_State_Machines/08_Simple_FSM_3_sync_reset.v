module top_module(
    input clk,
    input in,
    input reset,
    output out); //

    reg [1:0]state,nextstate;
    
    parameter A=0,B=1,C=2,D=3;
    
    always @ (posedge clk)
        begin
            if(reset)
                state<=A;
            else
                state<=nextstate;
        end
    
    always @ (*) begin
        case(state)
            A : nextstate=in?B:A;
            B : nextstate=in?B:C;
            C : nextstate=in?D:A;
            D : nextstate=in?B:C;
        endcase
    end
    
    assign out = (state==D);
endmodule
