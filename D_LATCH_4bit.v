module D_LATCH_4bit(
input [3:0]u,
input clk,
output [3:0]i
    );
    
    d_latch d11 (clk,u[0],i[0]);
    d_latch d12 (clk,u[1],i[1]);
    d_latch d13 (clk,u[2],i[2]);
    d_latch d14 (clk,u[3],i[3]);
    
endmodule

