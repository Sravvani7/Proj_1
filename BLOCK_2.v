module BLOCK_2(
input [2:0]a,b,
input en,
input cin,
output [2:0]s,
output c0
    );
    wire [3:0]d;
    wire [2:0]i,j;
    wire [3:0]r;
    LF_3bits l1 (a,b,en,r);
    D_LATCH_4bit d11 (r,en,d);
    
    fa f11 (a[0],b[0],en,i[0],j[0]);
    fa f21 (a[1],b[1],j[0],i[1],j[1]);
    fa f22 (a[2],b[2],j[1],i[2],j[2]);

    
    mux_2_1 m11 (d[0],i[0],cin,s[0]);
    mux_2_1 m12 (d[1],i[1],cin,s[1]);
    mux_2_1 m13 (d[2],i[2],cin,s[2]);
    mux_2_1 m14 (d[3],j[2],cin,c0);

endmodule  
