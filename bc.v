module bc(
input p1,g1,p0,g0,
output P,G
    );
    assign P = p0 & p1;
    assign G = ((g0 & p0) | g1);
endmodule