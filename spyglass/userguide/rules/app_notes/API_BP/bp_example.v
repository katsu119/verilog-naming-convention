/* Copyright (c) Atrenta, Inc. */

module mytop (a, b, c, sel, clk, q);
    output q;
    input  a, b, c, sel;
    input  clk;

    reg    q;

    wire m1 = a & b;

    wire muxedD = sel ? c : m1;

    always @(posedge clk)  q <= muxedD;

endmodule
