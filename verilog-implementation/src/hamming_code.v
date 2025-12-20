`include "hamming_code_tb.v"


module xordecoder(
    input  [6:0] A,
    output [2:0] wrong_bit_binary
);
    assign wrong_bit_binary[0] = A[0] ^ A[2] ^ A[4] ^ A[6];
    assign wrong_bit_binary[1] = A[1] ^ A[2] ^ A[5] ^ A[6];
    assign wrong_bit_binary[2] = A[3] ^ A[4] ^ A[5] ^ A[6];
endmodule

module nand_decoder(
    input  [2:0] wrong_bit_binary_in,
    output [6:0] wrong_bit_exact
);
    assign wrong_bit_exact[0] = ~(wrong_bit_binary_in[0]&~wrong_bit_binary_in[1]&~wrong_bit_binary_in[2]);
    assign wrong_bit_exact[1] = ~(~wrong_bit_binary_in[0]&wrong_bit_binary_in[1]&~wrong_bit_binary_in[2]);
    assign wrong_bit_exact[2] = ~(wrong_bit_binary_in[0]&wrong_bit_binary_in[1]&~wrong_bit_binary_in[2]);
    assign wrong_bit_exact[3] = ~(~wrong_bit_binary_in[0]&~wrong_bit_binary_in[1]&wrong_bit_binary_in[2]);
    assign wrong_bit_exact[4] = ~(wrong_bit_binary_in[0]&~wrong_bit_binary_in[1]&wrong_bit_binary_in[2]);
    assign wrong_bit_exact[5] = ~(~wrong_bit_binary_in[0]&wrong_bit_binary_in[1]&wrong_bit_binary_in[2]);
    assign wrong_bit_exact[6] = ~(wrong_bit_binary_in[0]&wrong_bit_binary_in[1]&wrong_bit_binary_in[2]);
endmodule

module xorfilter(
    input  [6:0] A,
    input  [6:0] wrong_bit_exact,
    output [6:0] corrected_code
);
    assign corrected_code = ~(A ^ wrong_bit_exact);
endmodule

module syndrome_calc(
    input  [6:0] data,
    output [6:0] final_output
);
    wire [2:0] w1;
    wire [6:0] w2;
    xordecoder module1(data , w1);
    nand_decoder module2(w1 , w2);
    xorfilter module3(data , w2 , final_output);

endmodule

