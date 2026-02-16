module andGate (
    input[3:0] a, b,
    output[3:0] y
);
    assign y = a & b;
endmodule

module orGate (
    input[3:0] a, b,
    output[3:0] y
);
    assign y = a | b;
endmodule

module xorGate (
    input[3:0] a, b,
    output[3:0] y
);
    assign y = a ^ b;
endmodule

module notGate (
    input[3:0] a,
    output[3:0] y
);
    assign y = ~a;
endmodule