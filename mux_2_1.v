module mux_2_1(
input a,b,sel,
output reg y
    );
    always @ (*)
    begin
        if(sel == 1)
            y <= b;
        else
            y <= a;
    end
endmodule