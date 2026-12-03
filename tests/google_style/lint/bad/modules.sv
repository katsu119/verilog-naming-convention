// Google Verilog Style Guide: module-instantiation.
// BAD: positional parameters (module-parameter), positional ports
// (module-port) and a defparam statement (forbid-defparam).

module modules (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] d,
    output logic [7:0] q
);

  sub_adder #(8, 2) sub_adder_positional (
      clk,
      rst,
      d,
      q
  );

  defparam sub_adder_positional.Width = 16;

endmodule
