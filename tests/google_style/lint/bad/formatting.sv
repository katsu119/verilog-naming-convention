// Google Verilog Style Guide: line-length, redundant-semicolons, line-continuation.
// BAD: 超过 100 字符的代码行、连续空语句、字符串续行。
module formatting;
  logic aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
  logic bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb;
  string continued = "a really long \
long long quoted string";
  assign aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa = bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb & 1'b1 & 1'b1;
  ;;
endmodule : formatting
