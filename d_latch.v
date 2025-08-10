module d_latch(input clk, d,
output reg q
    );
    wire qbar;
    always @ (posedge clk)
        begin
            if(d == 1'b1)
                q <= d;
            else
                q <= 1'b0;
        end
  assign qbar = ~q;
endmodule
