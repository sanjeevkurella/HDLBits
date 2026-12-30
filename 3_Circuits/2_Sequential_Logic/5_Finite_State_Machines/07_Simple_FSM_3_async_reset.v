module top_module(
    input clk,
    input in,
    input areset,
    output out); //

    parameter A=0,B=1,C=2,D=3;
    reg [1:0]state,nextstate;
    always @ (posedge clk or posedge areset) begin
        if(areset)
            state<=0;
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
    
    
    
    
            
    // State transition logic

    // State flip-flops with asynchronous reset

    // Output logic

endmodule
