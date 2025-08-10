module BLOCK_4(
input [4:0]a,b,
input en,
input cin,
output [4:0]s,
output c0
    );
    wire [5:0]d;
    wire [4:0]i,j;
    wire [5:0]r;
    LF_5bits l1 (a,b,en,r);
    D_LATCH_6bit d11 (r,en,d);
    
    fa f11 (a[0],b[0],en,i[0],j[0]);
    fa f21 (a[1],b[1],j[0],i[1],j[1]);
    fa f22 (a[2],b[2],j[1],i[2],j[2]);
    fa f23 (a[3],b[3],j[2],i[3],j[3]);
    fa f24 (a[4],b[4],j[3],i[4],j[4]);
    
    
    mux_2_1 m11 (d[0],i[0],cin,s[0]);
    mux_2_1 m12 (d[1],i[1],cin,s[1]);
    mux_2_1 m13 (d[2],i[2],cin,s[2]);
    mux_2_1 m14 (d[3],i[3],cin,s[3]);
    mux_2_1 m15 (d[4],i[4],cin,s[4]);
    mux_2_1 m16 (d[5],j[4],cin,c0);

endmodule

