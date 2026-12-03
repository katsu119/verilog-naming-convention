// Google Verilog Style Guide: preprocessor-indentation, macro-call-spacing, line-continuation.
`define DRIVE_SIGNAL(sig, val) \
  sig <= val;                  \
  sig_valid <= 1'b1

module preprocessor_macro (
    input  wire        clk,
    input  wire  [7:0] din,
    output logic [7:0] dout,
    output logic       dout_valid
);

`ifdef USE_REGISTERED_OUTPUT
  always_ff @(posedge clk) begin
    `DRIVE_SIGNAL(dout, din);
  end
`ifdef USE_RESET
  `define HAVE_RESET 1
`else
  `define HAVE_RESET 0
`endif
`else
  assign dout       = din;
  assign dout_valid = 1'b0;
`endif

endmodule
