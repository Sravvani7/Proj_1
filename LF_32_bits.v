module LF_32_bits(
input [31:0]a,b,
input en,
output [32:0]s
    );
  
    wire c;
    wire [5:1]k;
    BLOCK_0 b11 (a[1:0],b[1:0],en,s[1:0],c);
    BLOCK_1 b12 (a[3:2],b[3:2],en,c,s[3:2],k[1]);
    BLOCK_2 b13 (a[6:4],b[6:4],en,k[1],s[6:4],k[2]);
    BLOCK_3 b14 (a[10:7],b[10:7],en,k[2],s[10:7],k[3]);
    BLOCK_4 b15 (a[15:11],b[15:11],en,k[3],s[15:11],k[4]);
    BLOCK_5 b16 (a[23:16],b[23:16],en,k[4],s[23:16],k[5]);
    BLOCK_5 b17 (a[31:24],b[31:24],en,k[5],s[31:24],s[32]);

endmodule