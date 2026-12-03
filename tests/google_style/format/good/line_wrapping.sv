// Google Verilog Style Guide: line-length, line-wrapping.
module line_wrapping (
    input  wire         clk,
    input  wire  [31:0] alpha_input_value,
    input  wire  [31:0] bravo_input_value,
    input  wire  [31:0] charlie_input_value,
    input  wire  [31:0] delta_input_value,
    output logic [31:0] result_with_a_fairly_long_name
);

  assign result_with_a_fairly_long_name = (alpha_input_value + bravo_input_value +
                                           charlie_input_value + delta_input_value) *
      (alpha_input_value - bravo_input_value);

  function automatic logic [31:0] combine_values(
      input logic [31:0] first, input logic [31:0] second, input logic [31:0] third,
      input logic [31:0] fourth);
    combine_values = first + second + third + fourth;
  endfunction

  assign result_with_a_fairly_long_name = combine_values(
      alpha_input_value, bravo_input_value, charlie_input_value, delta_input_value
  );

endmodule
