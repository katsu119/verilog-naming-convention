/* Copyright (c) Atrenta, Inc. */

module top (in1, in2, in3, in4, clk, out1, out2, out3);

input in1, in2, in3, in4, clk;
output out1, out2, out3;
wire w3;

sch_example_ff sch_example_ff1(in1, clk, out1);
sch_example_top sch_example_top1 (in1, in2, in3, in4, w3);

/* The following assignment will give rise to an info message
   from the rule "isoutPortBuffered" */
assign out2 = w3;

/* The following instance will give rise to an info message
   from the rule "isInstaceAflop" */

myFF myFF1 (in1, in2, clk, out3);

endmodule


module sch_example_top (in1, in2, in3, in4, out);

input in1, in2, in3, in4;
output out;

wire w2, w3;

sch_example_and sch_example_and1 (in1, in2, w3);
sch_example_and sch_example_and2(in3, in4, w2);
sch_example_or sch_example_or1(w3, w2, out);


endmodule

module sch_example_and (in1, in2, out);
input in1, in2;
output out;

assign out = in1 & in2;

endmodule


module sch_example_or (in1, in2, out);
input in1, in2;
output out;

assign out = in1 | in2;

endmodule


module sch_example_ff (in, clk, out);
input in, clk;
output out;

reg out;

always @(posedge clk)
   out=in;

endmodule
