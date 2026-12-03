/* Copyright (c) Atrenta, Inc. */

module my_FF (in, clk, rst, out);
input in,clk,rst;
output out;
reg temp;
    always @ (posedge clk or posedge rst)
    begin
	if(rst)
	    temp = 1'b0;
	else
	    temp = in;
    end
    assign out = temp;
endmodule 
