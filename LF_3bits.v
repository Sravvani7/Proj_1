module LF_3bits(
input [2:0]a,b,
input cin,
output [3:0]s
    );
    wire [2:0]p,g;
    assign p = a ^ b;
    assign g = a & b;
    wire [4:0]w;
    assign s[0] = p[0] ^ cin;
    gc g1 (p[0],g[0],cin,w[0]);
    gc g2 (p[1],g[1],w[0],w[1]);
    
    bc b1 (p[2],g[2],p[1],g[1],w[2],w[3]);
    gc g3 (w[2],w[3],w[0],w[4]);
    
    assign s[1] = p[1] ^ w[0];
    assign s[2] = p[2] ^ w[1];
    assign s[3] = w[4];
endmodule
