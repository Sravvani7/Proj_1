
module D_LATCH_6bit(
input [5:0]u,
input clk,
output [5:0]i
    );
    
    d_latch d11 (clk,u[0],i[0]);
    d_latch d12 (clk,u[1],i[1]);
    d_latch d13 (clk,u[2],i[2]);
    d_latch d14 (clk,u[3],i[3]);
    d_latch d15 (clk,u[4],i[4]);
    d_latch d16 (clk,u[5],i[5]);
    
    
endmodule