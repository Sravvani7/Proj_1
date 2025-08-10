
module BLOCK_0(
input [1:0]a,b,
input cin,
output [1:0]s,
output c0
    );
    wire [2:0]g;
    LF_2bits l1 (a,b,cin,g);
    
    
    assign s[0] = g[0];
    assign s[1] = g[1];
    assign c0 = g[2];
    
endmodule
