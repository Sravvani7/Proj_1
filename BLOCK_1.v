module BLOCK_1(
input [1:0]a,b,
input en,
input cin,
output [1:0]s,
output c0
    );
    wire [2:0]d;
    wire [1:0]i,j;
    wire [2:0]r;
    LF_2bits l1 (a,b,en,r);
    D_LATCH_3bit d11 (r,en,d);
    
    fa f11 (a[0],b[0],en,i[0],j[0]);
    fa f21 (a[1],b[1],j[0],i[1],j[1]);
    
    mux_2_1 m11 (d[0],i[0],cin,s[0]);
    mux_2_1 m12 (d[1],i[1],cin,s[1]);
    mux_2_1 m13 (d[2],j[1],cin,c0);

endmodule