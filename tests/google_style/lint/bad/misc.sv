// Google Style Guide: parentheses, casts, system functions, plusargs, macros, labels, semicolons.
// BAD: 缺少括号、void 转换、禁用系统函数、plusargs、宏拼接与标签问题。
`define STR_JOIN(Right) "prefix_``Right"

module misc;
  logic [7:0] a_vector;
  logic a;
  logic b;
  logic c;
  int en_ingress_value;

  function automatic int unsigned pick();
    return 1;
  endfunction : pick

  initial begin : first_block
    c = a & &a_vector;
    c = a ? b ? 1'b1 : 1'b0 : 1'b0;
    void'(randomize());
    c = $random;
    $psprintf("value=%0d", c);
    if ($test$plusargs("en_ingress")) begin
      c = 1'b1;
    end
    if (a) ;
      c = 1'b0;
    b = 1'b1;
  end : second_block
endmodule : misc
