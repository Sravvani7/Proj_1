
module LF_8bits(
input [7:0]a,b,
input cin,
output [8:0]s
    );
     wire [7:0]p,g;
      assign p = a ^ b;
      assign g = a & b;
      wire [12:0]w;
      assign s[0] = p[0] ^ cin;
      gc g1 (p[0],g[0],cin, w[0]);
      
      bc g11 (p[2],g[2],p[1],g[1],w[2],w[3]);
      bc g12 (p[4],g[4],p[3],g[3],w[6],w[7]);
      bc g13 (p[5],g[5],p[5],g[5],w[9],w[10]);
      
      gc g3 (w[2],w[3],w[0],w[4]);
      gc g4 (p[3],g[3],w[4],w[5]);
      
      bc b12 (p[4],g[4],p[3],g[3],w[6],w[7]);
      gc g5 (p[5],g[5],w[4],w[8]);
      bc b13 (p[5],g[5],p[5],g[5],w[9],w[10]);
      bc b14 (w[9],w[10],w[6],w[7],w[11],w[12]);
         
      
      assign s[1] = p[1] ^ w[0];
      assign s[2] = p[2] ^ w[1];
      assign s[3] = p[3] ^ w[4];
      assign s[4] = p[4] ^ w[5];
      assign s[5] = p[5] ^ w[7];
      assign s[6] = p[5] ^ w[8];
      assign s[7] = w[12];
      
      
      
  endmodule
