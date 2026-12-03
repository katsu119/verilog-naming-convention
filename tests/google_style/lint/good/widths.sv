// Google Style Guide: packed/unpacked ordering, array bounds, numeric literals and formatting.
// GOOD: width and numeric literal rules.
module widths;
  logic [7:0] word;
  logic [7:0] stack [256];
  logic [7:0] window [1:256];
  logic [3:0] nibble;

  initial begin
    word = 8'b0000_0001;
    nibble = 4'hF;
    stack[0] = 8'd0;
    window[1] = 16'd2;
    $display("0x%0x", word);
    $display("0b%0b", word);
    $display("'h%0h", word);
    $display("%0d", word);
  end
endmodule
