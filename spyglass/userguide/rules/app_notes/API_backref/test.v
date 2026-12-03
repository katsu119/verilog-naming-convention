/* Copyright (c) Atrenta, Inc. */

module my_cell_1 (in11, in12, in13, out1);
input in11, in12, in13;
output out1;
    my_FF FF (.in(in11), .clk(in12), .rst(in13), .out(out1));
endmodule


module my_cell_2(in21, in22, in23, out2);
input in21,in22, in23;
output out2;
wire n21;

assign n21 = !(in21);
my_cell_1 cell_1 (.in11(n21), .in12(in22), .in13(in23), .out1(out2));

endmodule


module top (in, d0, d1, s0, s1, e1, e2, rst, cp, q);
input e1, e2, s0, s1, cp, rst, d0, d1;
input [0:1] in;
output q;
wire n0, n1, n3, n4, n5, n6, n7;

func_mux A (.in1(in[0]),.in2(in[1]),.s1(s0),.s2(s1),.out(n0));

my_FF F3(.in(d1), .clk(cp), .rst(rst), .out(n1));

my_cell_1 I1 (.in11(n0), .in12(cp), .in13(rst), .out1(n3));

my_cell_1 I2 (.in11(d0), .in12(cp), .in13(rst), .out1(n4));

assign n5 = (e1) ? n3 : 1'bz ;
assign n6 = (e2) ? n4 : 1'bz ;
assign n7 = n5&n6;

my_cell_2 I3 (.in21(n7), .in22(cp), .in23(n1), .out2(q));

endmodule

