module alu4b (
    input[3:0] a,
    input[3:0] b,
    input[2:0] sel,
    output[3:0] y,
    output[3:0] flags
);
    wire[3:0] add_out;
    wire[3:0] sub_out;
    wire[3:0] and_out;
    wire[3:0] or_out;
    wire[3:0] xor_out;
    wire[3:0] not_out;
    wire[3:0] left_shift_out;
    wire[3:0] right_shift_out;
    
    wire add_carry;
    wire sub_carry;
    wire sub_borrow;
    
    add4 adder(
        .in1(a),
        .in2(b),
        .cin(1'b0),
        .sum(add_out),
        .carry(add_carry)
    );
    
    wire[3:0] b_complement;
    assign b_complement = ~b;
    
    add4 subtractor(
        .in1(a),
        .in2(b_complement),
        .cin(1'b1),
        .sum(sub_out),
        .carry(sub_carry)
    );
    
    assign sub_borrow = ~sub_carry; 
    
    andGate and_gate(
        .a(a),
        .b(b),
        .y(and_out)
    );
    
    orGate or_gate(
        .a(a),
        .b(b),
        .y(or_out)
    );
    
    xorGate xor_gate(
        .a(a),
        .b(b),
        .y(xor_out)
    );
    
    notGate not_gate(
        .a(a),
        .y(not_out)
    );
    
    leftShift left_shifter(
        .a(a),
        .b(b),
        .y(left_shift_out)
    );
    
    rightShift right_shifter(
        .a(a),
        .b(b),
        .y(right_shift_out)
    );
    
    reg[3:0] result;
    
    always @(*) begin
        case(sel)
            4'b0000: result = add_out;          
            4'b0001: result = sub_out;          
            4'b0010: result = and_out;          
            4'b0011: result = or_out;           
            4'b0100: result = xor_out;          
            4'b0101: result = not_out;          
            4'b0110: result = left_shift_out;   
            4'b0111: result = right_shift_out;  
            default: result = 4'b0000;          
        endcase
    end
    
    assign y = result;
    
    // flags[3] = Zero flag (Z): Set if result is zero
    // flags[2] = Negative flag (N): Set if MSB of result is 1
    // flags[1] = Carry flag (C): Set if addition/subtraction produces carry
    // flags[0] = Overflow flag (V): Set if signed overflow occurs
    
    wire zero_flag;
    wire negative_flag;
    wire carry_flag;
    wire overflow_flag;
    
    assign zero_flag = (result == 4'b0000) ? 1'b1 : 1'b0;
    assign negative_flag = result[3];
    
    assign carry_flag = (sel == 4'b0000) ? add_carry :
                        (sel == 4'b0001) ? sub_borrow :
                        1'b0;
    
    // Overflow occurs when:
    // - Adding two positive numbers gives negative result
    // - Adding two negative numbers gives positive result
    // - Subtracting negative from positive gives negative
    // - Subtracting positive from negative gives positive
    wire add_overflow;
    wire sub_overflow;
    
    assign add_overflow = (~a[3] & ~b[3] & result[3]) | (a[3] & b[3] & ~result[3]);
    assign sub_overflow = (~a[3] & b[3] & result[3]) | (a[3] & ~b[3] & ~result[3]);
    
    assign overflow_flag = (sel == 4'b0000) ? add_overflow :
                          (sel == 4'b0001) ? sub_overflow :
                          1'b0;
    
    assign flags = {zero_flag, negative_flag, carry_flag, overflow_flag};
    
endmodule