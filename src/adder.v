module add1 (
    input in1,
    input in2,
    input cin,
    output sum,
    output carry
);
    assign sum = in1 ^ in2 ^ cin;
    assign carry = (in1 & in2) | (in2 & cin) | (in1 & cin);
endmodule


module add4 (
    input [3:0]in1,
    input [3:0]in2,
    input cin,
    output [3:0]sum,
    output carry
);
    wire adder_12;
    wire adder_23;
    wire adder_34;

    add1 adder1(
        .in1(in1[0]),
        .in2(in2[0]),
        .cin(cin),
        .sum(sum[0]),
        .carry(adder_12)
    );

    add1 adder2(
        .in1(in1[1]),
        .in2(in2[1]),
        .cin(adder_12),
        .sum(sum[1]),
        .carry(adder_23)
    );

    add1 adder3(
        .in1(in1[2]),
        .in2(in2[2]),
        .cin(adder_23),
        .sum(sum[2]),
        .carry(adder_34)
    );


    add1 adder4(
        .in1(in1[3]),
        .in2(in2[3]),
        .cin(adder_34),
        .sum(sum[3]),
        .carry(carry)
    );
endmodule