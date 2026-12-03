// Google Style Guide: parentheses, casts, system functions, plusargs, macros, labels, semicolons.
// GOOD: 括号、void 转换、系统函数、plusargs、宏拼接、标签与分号。
`define STR_JOIN(Left, Right) `"Left``_``Right"`

module misc;
  logic [7:0] bit_vector;
  logic bit_a;
  logic bit_b;
  logic bit_c;
  int en_ingress_value;

  function automatic int unsigned count();
    return 1;
  endfunction : count

  initial begin : init_block
    bit_c = bit_a & (&bit_vector);
    bit_c = bit_a ? (bit_b ? 1'b1 : 1'b0) : 1'b0;
    void'(count());
    bit_c = $urandom_range(0, 1);
    en_ingress_value = $value$plusargs("en_ingress=%d", en_ingress_value);
    if (bit_a) begin
      bit_b = 1'b1;
    end
  end : init_block
endmodule : misc
