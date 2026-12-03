// Google Verilog Style Guide coverage: G-001, G-002
// Language: SystemVerilog
// Verdict: GOOD
// Expected review findings (BAD): none; this is the compliant reference file.

// G-002 GOOD: new RTL is written in SystemVerilog-2017. The module below uses
// logic, always_comb and always_ff instead of reg and hand-written sensitivity
// lists, so the intent of every process is visible in the keyword.
module peak_detector_top (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] sample_data,
    output logic [7:0] peak_data
);

  logic [7:0] peak_next;

  always_comb begin
    peak_next = (sample_data > peak_data) ? sample_data : peak_data;
  end

  always_ff @(posedge clk) begin
    if (rst) begin
      peak_data <= 8'd0;
    end else begin
      peak_data <= peak_next;
    end
  end

endmodule : peak_detector_top

// G-001 GOOD: a deviation from the style guide is acceptable when the reason
// is documented next to the code that needs the exception.
module exception_documented_top (
    input  logic        clk,
    input  logic [31:0] bus_data,
    input  logic [31:0] mask_data,
    input  logic [31:0] tag_data,
    output logic [31:0] exception_result
);

  // G-001 GOOD: this line is longer than 100 characters on purpose. The
  // expression mirrors a mask table from the hardware specification term by
  // term, and splitting it would hide which term produces which field, so the
  // exception is kept with the reason recorded here.
  always_ff @(posedge clk) begin
    exception_result <= (bus_data & mask_data) | (tag_data & ~mask_data) | ((bus_data ^ tag_data) & mask_data);
  end

endmodule : exception_documented_top
