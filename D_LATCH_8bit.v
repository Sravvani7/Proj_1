
module D_LATCH_8bit(
input [7:0]u,
input clk,
output [7:0]i
    );
    
    d_latch d11 (clk,u[0],i[0]);
    d_latch d12 (clk,u[1],i[1]);
    d_latch d13 (clk,u[2],i[2]);
    d_latch d14 (clk,u[3],i[3]);
    d_latch d15 (clk,u[4],i[4]);
    d_latch d16 (clk,u[5],i[5]);
    d_latch d17 (clk,u[6],i[6]);
    d_latch d18 (clk,u[7],i[7]);
    
    
endmodule
