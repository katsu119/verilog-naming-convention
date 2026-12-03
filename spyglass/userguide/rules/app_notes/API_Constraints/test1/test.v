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

module top (in1,in2, clk2,clk,clk1, op1);

input in1,clk2,clk,clk1,in2;
output op1;
wire w1, w2,w3;
myflop  F1 (.A(in1),.B(in2),.CP(w2),.Q(op1));
myand AND2 (.A(clk1),.B(clk),.Z(w3));
myand AND3 (.A(clk2),.B(w3),.Z(w2));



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

