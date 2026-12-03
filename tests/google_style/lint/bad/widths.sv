// Google Style Guide: packed/unpacked ordering, array bounds, numeric literals and formatting.
// BAD: width and numeric literal rules -- one violation per rule.
module widths;
  logic [0:7] bad_packed;
  logic [7:0] bad_unpacked [3:0];
  logic [7:0] bad_negative [-1:0];
  logic [3:0] truncated;
  logic [7:0] undersized;
  logic [7:0] value;

  initial begin
    truncated = 4'h1F;
    undersized = 8'b1;
    bad_packed = 8'd0;
    bad_unpacked[0] = 8'd0;
    bad_negative[-1] = 8'd0;
    $display("%0x", value);
  end
endmodule
