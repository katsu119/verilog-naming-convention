/* Copyright (c) Atrenta, Inc. */

/* This file contains an example verilog design to demonstrate the capabilities
 * of Bus Merge APIs provided by SpyGlass engine
 */
module top (q, count_0, count_1, rst, clk1, clk2, in);
output [7:0]q;
output count_0, count_1;
input  [7:0]in;
input rst,clk1,clk2;
reg [7:0]q;
reg count_0, count_1;
integer i, j, k;

/* Count number of low(1'b0) bits in input vector in[] */
always @(posedge clk1)
begin
    count_0 = 0;
    for (j=0; j<7; j=j+1)
      if (in[j] == 1'b0) count_0 = count_0 + 1;
end

/* Count number of high(1'b1) bits in input vector in[] */
always @(posedge clk1)
begin
    count_1 = 0;
    for (k=0; k<7; k=k+1)
      if (in[k] == 1'b1) count_1 = count_1 + 1;
end

/* just a flop between in[0] and q[0] with clk1 as clock */
always @(posedge clk1)
begin
    q[0] = in[0];
end

/* a flop between in[2:1] and q[2:1] with clk2 as clock and rst as reset */
always @(posedge clk2)
begin
    if (rst)
        q[2:1] = 2'b0;
    else
        q[2:1] = in[2:1];
end

/* A sort of counter for number of high(1'b1) bits fifth to seventh bits of
 * of input vector in[] */
always @(posedge clk2)
begin
    if (rst) 
        q[7:5] = 3'b0;
    else
        for (i=5; i<=7; i=i+1)
            q[7:5] = q[7:5] + in[i];
end

endmodule
