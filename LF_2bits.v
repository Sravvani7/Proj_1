module LF_2bits(
input [1:0]a,b,
input cin,
output [2:0]s
    );
    wire [1:0]p,g;
    assign p = a ^ b;
    assign g = a & b;
    
    wire [1:0]e;
    
    assign s[0] = p[0] ^ cin;
    gc g1 (p[0],g[0],cin,e[0]);
    gc g2 (p[1],g[1],e[0],e[1]);
    
    assign s[1] = p[1] ^ e[0];
    assign s[2] = e[1];
endmodule