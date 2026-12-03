// Google Verilog Style Guide coverage: G-012, G-017, G-018, G-031, G-032, G-033, G-035, G-036
// Language: SystemVerilog
// Verdict: BAD
// Expected review findings (BAD): non-ASCII characters (G-012); consecutive
// semicolons (G-017); a multi-line statement without begin/end and an else on
// its own line (G-018); misaligned macro continuations (G-031); expressions
// without clarifying parentheses (G-032); a reduction operator that is not
// isolated (G-033); block comments (G-035); sloppy punctuation, spelling and
// grammar in comments (G-036).

// G-036 BAD: this comment has bad grammer ,it starts with a lower case letter and has no full stop
// G-035 BAD: block comments are discouraged because they do not nest and are
// hard to grep.
/* The refresh macro below updates the whole pipeline. */
// G-035 BAD: the /** marker is reserved for generated code, but it is used here
// on a hand-written comment.
/** Hand-written comment pretending to be generated code. */

// G-031 BAD: the continuation backslashes are not right aligned, so the end of
// the macro body is hard to find.
`define REFRESH_ALL(count_value, data_value) \
    refresh_count(count_value); \
    refresh_data(data_value); \
    refresh_done();

// G-012 BAD: 这一行注释含有非 ASCII 字符，例如全角逗号，以及破折号 — 它们都违反了
// 只使用 ASCII 字符的规定；Windows CRLF 行结尾属于同一类违规。
module formatting_violations (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] a_data,
    input  logic [7:0] b_data,
    input  logic       sel,
    output logic [7:0] y_data,
    output logic [7:0] mixed_data,
    output logic       all_zero
);

  logic [7:0] y_next;

  // G-017 BAD: consecutive semicolons leave empty statements behind.
  always_ff @(posedge clk) begin
    y_data <= y_next;;
  end

  // G-018 BAD: the statement spans two lines but is not wrapped in begin/end.
  always_comb
    y_next = sel ? a_data : b_data;

  // G-018 BAD: else sits on its own line instead of sharing the line with end.
  always_comb begin
    if (rst) begin
      mixed_data = 8'd0;
    end
    else begin
      mixed_data = a_data ^ b_data;
    end
  end

  // G-032 BAD: the grouping of +, << and > is ambiguous, so the reader has to
  // consult the precedence table to know what is compared.
  assign all_zero = a_data + b_data << 2 > 8'h10;

  // G-033 BAD: the reduction operator follows another operator with no
  // parentheses around it, which reads like a typo.
  assign all_zero = sel & &a_data;

endmodule : formatting_violations
