module leftShift (
    input[3:0] a,
    input[3:0] b,
    output[3:0] y
);
    assign y = a << b;
endmodule

module rightShift (
    input[3:0] a,
    input[3:0] b,
    output[3:0] y
);
    assign y = a >> b;
endmodule