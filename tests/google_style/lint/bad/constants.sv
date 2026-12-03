// Google Verilog Style Guide: constants, constant-data-type, binary-parameters.
// BAD: examples that violate the constant and parameter rules.
module constants #(
    parameter NumEntries = 4,  // BAD: parameter has no explicit storage type.
    // BAD: boolean parameter is named with negative meaning.
    parameter bit DisableParity = 0
) (
    input  logic clk
);
  // BAD: parameters belong in the formal parameter list, not the module body.
  parameter int ModuleBodyParam = 3;
endmodule
