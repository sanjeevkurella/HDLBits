module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output [23:0] out_bytes,
    output done);

    parameter s0=2'b00,s1=2'b01,s2=2'b10,s3=2'b11;
    
    reg [1:0] s,ns;
    reg [23:0] data;
    
    // State flip-flops and datapath (sequential)
    always @ (posedge clk) begin
        if(reset) begin
            s <= s0;
            data <= 24'd0;
        end
        else begin
            s <= ns;
            data <= {data[15:0], in}; // Shift in each new byte
        end
    end
    
    // State transition logic (combinational)
    always @ (*) begin
        case(s)
            s0: begin
                if(in[3]) ns = s1;
                else      ns = s0;
            end
            s1: begin
                ns = s2;
            end
            s2: begin
                ns = s3;
            end
            s3: begin
                if(in[3]) ns = s1;
                else      ns = s0;
            end
        endcase
    end
    
    // Output logic
    assign done = (s == s3);
    assign out_bytes = done ? data : 24'd0; // Don't-care when done=0

endmodule
