// Google Verilog Style Guide coverage: G-001, G-002
// Language: Verilog-2001
// Verdict: BAD
// Expected review findings (BAD): G-001 deviation with no comment explaining
// why the exception is needed. G-002 is not demonstrated here because the rule
// selects SystemVerilog and cannot be expressed in a Verilog-2001 file.

// G-001 BAD: the assignment below is far longer than the 100-character limit
// and departs from the style guide, but no comment explains why the exception
// is necessary, which G-001 requires.
module exception_missing_note (
    input  wire        clk,
    input  wire [31:0] bus_data,
    input  wire [31:0] mask_data,
    input  wire [31:0] tag_data,
    output reg  [31:0] exception_result
);

  always @(posedge clk) begin
    exception_result <= (bus_data & mask_data) | (tag_data & ~mask_data) | ((bus_data ^ tag_data) & mask_data);
  end

endmodule : exception_missing_note
