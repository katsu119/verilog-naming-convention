/* Copyright (c) Atrenta, Inc. */

module mytop (q, d, tclk, sclk, tm, clken);
    output [7:0] q;
    input  [7:0] d;
    input        tclk, sclk, tm, clken;

    reg    [7:0] q;

    wire muxedCP = tm ? tclk : sclk;
    wire enCP = tclk & clken;

    always @(posedge muxedCP) q[3:0] <= d[3:0];
    always @(posedge enCP)    q[7:4] <= d[7:4];

endmodule
