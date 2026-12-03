/* Copyright (c) Atrenta, Inc. */

/* This file contains an example verilog design to demonstrate the capabilities
 * of the New Bus Merge APIs (Both One Way and Two Way) provided by SpyGlass engine
 */
module top (q, clk, in1, in2, in3, in4, in5, ctrl, out, qn);
output [8:0]q;
output [3:0]qn;
output out;
input  [2:0]in1;
input [2:0]in2;
input clk, in3;
input [3:0] in4;
input [0:3] in5;
input [1:0] ctrl;
reg [8:0]q;
reg [3:0]qn;
integer i;
reg out;

/* a series of flops and a mux between in and q with clk as clock and ctrl as control*/
always @(posedge clk)
  begin
    q[5:3] = in1;
    q[6]   = 1'b1;
    q[7]   = 1'b0;
    qn     = in5;
    out    = in3;
    for (i=0; i<3; i=i+1)
      q[i] = in2[0] & in2[1] & in2[2];
  end
always @(ctrl)
  begin
    q[8] = in4[ctrl];
  end
endmodule
