// Google Verilog Style Guide coverage: G-001, G-002
// Language: Verilog-2001
// Verdict: GOOD
// Expected review findings (BAD): none; this is the compliant reference file.

// G-002 N/A: the rule requires SystemVerilog-2017, which cannot be expressed
// inside a Verilog-2001 file. The conforming SystemVerilog example is in
// tests/google_guide/sv/01_basics/good.sv.

// G-001 GOOD: a deviation from the style guide is acceptable when the reason
// is written next to the code that needs the exception.
module exception_documented (
    input  wire        clk,
    input  wire [31:0] bus_data,
    input  wire [31:0] mask_data,
    input  wire [31:0] tag_data,
    output reg  [31:0] exception_result
);

  // G-001 GOOD: the assignment is longer than 100 characters on purpose. The
  // expression reproduces a mask table from the hardware specification term by
  // term, and wrapping it would hide which term produces which field, so the
  // exception stays with this comment.
  always @(posedge clk) begin
    exception_result <= (bus_data & mask_data) | (tag_data & ~mask_data) | ((bus_data ^ tag_data) & mask_data);
  end

endmodule : exception_documented
