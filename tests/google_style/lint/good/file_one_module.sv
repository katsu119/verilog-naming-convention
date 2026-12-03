// Google Verilog Style Guide: file-names.
// GOOD: exactly one module per file, and the module name matches the
// file name (file_one_module.sv).

module file_one_module (
    input  logic       clk,
    input  logic [3:0] d,
    output logic [3:0] q
);

  assign q = d;

endmodule
