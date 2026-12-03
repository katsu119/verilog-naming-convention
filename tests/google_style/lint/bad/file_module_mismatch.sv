// Google Verilog Style Guide: file-names.
// BAD: the declared module name (some_other_module) does not match the
// first dot-delimited component of the file name (file_module_mismatch).

module some_other_module (
    input  logic clk,
    input  logic rst,
    output logic q
);

  assign q = clk & ~rst;

endmodule
