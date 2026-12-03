// Google Verilog Style Guide coverage: G-012, G-017, G-018, G-031, G-032, G-033, G-035, G-036
// Language: SystemVerilog
// Verdict: GOOD
// Expected review findings (BAD): none; this is the compliant reference file.

// G-036 GOOD: comments read as sentences with consistent punctuation: each one
// starts with a capital letter and ends with a period, and spelling and grammar
// are checked during review.
// G-035 GOOD: the short comment above and the longer comment here both use the
// C++ // style that the guide prefers.
// G-012 GOOD: the file contains ASCII characters only, and every line ends with
// a UNIX newline.

// G-031 GOOD: the line-continuation backslashes are right aligned, so the end
// of the macro body is easy to see.
`define REFRESH_ALL(count_value, data_value)  \
    refresh_count(count_value);               \
    refresh_data(data_value);                 \
    refresh_done();

// G-017 GOOD: every semicolon terminates exactly one item, and no empty
// statements are left in the file.
// G-018 GOOD: the process block below spans several lines, so it is wrapped in
// begin and end, and end else begin stays on a single line.
module formatting_reference (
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

  always_comb begin
    if (sel) begin
      y_next = a_data + b_data;
    end else begin
      y_next = a_data - b_data;
    end
  end

  // G-018 GOOD: this statement fits on one line, so begin and end are omitted.
  always_ff @(posedge clk) y_data <= y_next;

  // G-032 GOOD: parentheses show the intended grouping instead of relying on
  // the reader's memory of the precedence table.
  assign mixed_data = (a_data & b_data) | (~a_data & sel);

  // G-033 GOOD: the reduction operator is isolated in its own parentheses, so
  // it cannot be mistaken for a stray operator.
  assign all_zero = ~(|a_data) & ~(|b_data);

endmodule : formatting_reference
