// Google Verilog Style Guide: comments, label-spacing.
module comments_labels (
    input  wire        clk,
    input  wire  [7:0] din,
    output logic [7:0] dout
);

  logic [7:0] registered;

  // Stage one: capture the input value.
  always_ff @(posedge clk) begin : capture_stage
    registered <= din;  // single-cycle delay
  end : capture_stage

  // Stage two: invert and forward.
  always_comb begin : forward_stage
    dout = ~registered;  // combinational inversion
  end : forward_stage

endmodule
