module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output reg z
);
parameter a=0,b=1;
reg ps,ns;
reg [1:0]c, count;

always @ (posedge clk) begin
    if(reset) begin 
        ps<=a; 
        c<=0; 
        count<=0;
        z<=1'b0;
    end
    else begin 
        ps<=ns;
        if(ps==b) begin
            if(c==2) begin
                c<=0;
                count<=0;
                z<=(count+w==2);
            end
            else begin
                c<=c+1;
                count<=count+w;
                z<=1'b0;
            end
        end
        else begin
            c<=0;
            count<=0;
            z<=1'b0;
        end
    end
end

always @ (*) begin
    case (ps)
        a:begin 
            if(s) ns=b; 
            else ns=a; 
        end
        b:begin 
            ns=b;
        end
    endcase
end
endmodule
