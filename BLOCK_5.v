module BLOCK_5(
input [7:0]a,b,
input en,
input cin,
output [7:0]s,
output c0
    );
    wire [8:0]d;
    wire [7:0]i,j;
    wire [8:0]r;
    LF_8bits l1 (a,b,en,r);
    D_LATCH_8bit d11 (r,en,d);
    
    fa f11 (a[0],b[0],en,i[0],j[0]);
    fa f21 (a[1],b[1],j[0],i[1],j[1]);
    fa f22 (a[2],b[2],j[1],i[2],j[2]);
    fa f23 (a[3],b[3],j[2],i[3],j[3]);
    fa f24 (a[4],b[4],j[3],i[4],j[4]);
    fa f25 (a[5],b[5],j[4],i[5],j[5]);
    fa f26 (a[6],b[6],j[5],i[6],j[6]);
    fa f27 (a[7],b[7],j[6],i[7],j[7]);
        
    mux_2_1 m11 (d[0],i[0],cin,s[0]);
    mux_2_1 m12 (d[1],i[1],cin,s[1]);
    mux_2_1 m13 (d[2],i[2],cin,s[2]);
    mux_2_1 m14 (d[3],i[3],cin,s[3]);
    mux_2_1 m15 (d[4],i[4],cin,s[4]);
    mux_2_1 m16 (d[5],i[5],cin,s[5]);
    mux_2_1 m17 (d[6],i[6],cin,s[6]);
    mux_2_1 m18 (d[7],i[7],cin,s[7]);
    mux_2_1 m19 (d[8],j[7],cin,c0);

endmodule
