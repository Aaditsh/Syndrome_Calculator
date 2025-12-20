module tb();
    reg [6:0] code;
    wire [6:0] corrected_code;
    
    syndrome_calc syndrome(code , corrected_code);
    initial begin
        $dumpfile("hamming.vcd");
        $dumpvars(0, tb);
            code = 7'b1100110; #10;
            code = 7'b1100111; #10;
            code = 7'b1100100; #10;
            code = 7'b1100010; #10;
            code = 7'b1110110; #10;
            code = 7'b1110110; #10;
            code = 7'b1101110; #10;


        $finish;
    end
endmodule