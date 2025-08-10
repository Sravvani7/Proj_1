module gc(
input p1,g1,g0,
output G
    );
    assign G = ((g0 & p1) | g1);
endmodule