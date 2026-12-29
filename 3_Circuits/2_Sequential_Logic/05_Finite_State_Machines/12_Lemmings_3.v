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
    output digging ); 
    
    parameter lw=3'b000,lf=3'b001,rw=3'b010,rf=3'b011,digl=3'b100,digr=3'b101;
    
    reg [2:0] state, next_state;
    
    always @ (posedge clk or posedge areset) begin
        if (areset)
            state<=lw;
        else
            state<=next_state;
    end
    
    always @ (*) begin
        case(state)
            lw:begin
                if(!ground)
                    next_state=lf;
                else if(dig)
                    next_state=digl;
                else if(bump_left)
                    next_state=rw;
                else
                    next_state=lw;
            end
            
            rw:begin
                if(!ground)
                    next_state=rf;
                else if(dig)
                    next_state=digr;
                else if(bump_right)
                    next_state=lw;
                else
                    next_state=rw;
            end
            
            lf:begin
                if(ground)
                    next_state=lw;
                else
                    next_state=lf;
            end
            
            rf:begin
                if(ground)
                    next_state=rw;
                else
                    next_state=rf;
                
            end
            
            digl:begin
                if(!ground)
                    next_state=lf;
                else
                    next_state=digl;
            end
            
            digr:begin
                if(!ground)
                    next_state=rf;
                else
                    next_state=digr;
            end
        endcase
    end
    
    // Moore output logic
    assign walk_left  = (state == lw);
    assign walk_right = (state == rw);
    assign aaah       = (state == lf) || (state == rf);
    assign digging    = (state == digl)  || (state == digr);
                
                    
                    

endmodule
