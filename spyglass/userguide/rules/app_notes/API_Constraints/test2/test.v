////////////////////////////////////////////////////////////////////////////////
// *********************************************************************
// *********************************************************************
// *********        Copyright Notice                 *******************
// *********  This testcases is  a  proprietary      *******************
// *********  of Atrenta Inc.  Use,  disclosure      *******************
// *********  or duplication  of this  testcase      *******************
// *********  without  written   permission  of      *******************
// *********  Atrenta   Inc.   is    prohibited      *******************
// *********************************************************************
////////////////////////////////////////////////////////////////////////////////

module top (in1, in2,clk,clk1, op1,op2);

input in1,in2,clk,clk1;
output op1,op2;
wire w1, w2,w3;
myflop1 flop1(.A(in1),.B(in2),.CP(clk),.Q(w1));
myflop  F1 (.A(in1),.B(in2),.CP(clk1),.Q(op2));
myand AND2 (.A(in1),.B(w1),.Z(w3));
myand AND3 (.A(in2),.B(w3),.Z(op1));



endmodule

module myflop1 (A,B,CP,Q);
input A,B,CP;
output Q;
myflop flop (.A(A),.B(B),.CP(CP),.Q(Q));
endmodule

module myflop (A,B,CP,Q);
input A,B,CP;
output Q;
reg Q;
wire w;
myand AND2 (.A(A),.B(B),.Z(w));
always@(posedge CP)
Q<=w;

endmodule

module myand (A,B,Z);
input A,B;
output Z;
assign Z=A&B;
endmodule

