`timescale 1ns/1ps

module tb;
    reg[3:0] a, b;
    reg[2:0] sel;
    wire[3:0] out, flags;

    alu4b dut(
        .a(a),
        .b(b),
        .sel(sel),
        .y(out),
        .flags(flags)
    );


    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb);

        for(integer i = 0; i < 8; i = i + 1) begin
            sel = i;
            for(integer j = 0; j < 256; j = j + 1) begin
                {a, b} = j;
                #10;
            end
        end 
        $finish;
    end
endmodule