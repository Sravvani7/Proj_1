

module LF_32_bits_tb( );
reg [31:0]a,b;
reg en;
wire [32:0]s;
LF_32_bits dut (a,b,en,s);
initial
    begin
        a = 32'habcdabcd;
        b = 32'hedcfedcf;
        en = 1'b1;
        #10 en = 1'b0;
        #10 en = 1'b1;
        #100 a = 32'habcdefab;
        b = 32'h789aefa;
        #100 a = 32'haaaacccc;
        b = 32'hbbbbdddd;

        #100 $finish();
    end
endmodule
  
