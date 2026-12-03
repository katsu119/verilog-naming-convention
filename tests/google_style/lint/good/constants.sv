// Google Verilog Style Guide: constants, constant-data-type, binary-parameters.
module constants #(
    // GOOD: tunable parameters have explicit types and UpperCamelCase names.
    parameter int NumEntries = 4,
    // GOOD: derived constants stay localparam so they cannot be overridden.
    localparam int IndexWidth = $clog2(NumEntries)
) (
    input  logic [IndexWidth-1:0] index_in,
    output logic [IndexWidth-1:0] index_out
);
  // GOOD: module-scoped constants use localparam with an explicit type.
  localparam int CounterMax = NumEntries - 1;

  assign index_out = index_in;
endmodule
