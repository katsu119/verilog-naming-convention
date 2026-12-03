// Google Verilog Style Guide: module-instantiation.
// GOOD: every instantiation uses named ports and named parameters,
// and no defparam is used. The instantiated submodules are only
// referenced here, they need not be defined in this file.

module modules (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] d,
    output logic [7:0] q
);

  sub_adder #(
      .Width(8),
      .Depth(2)
  ) sub_adder (
      .clk(clk),
      .rst(rst),
      .d(d),
      .q(q)
  );

endmodule
