// Google Verilog Style Guide: file-names.
// BAD: two modules in one file violates one-module-per-file.
// The first module name matches the file name, so module-filename passes.

module file_two_modules (
    input  logic clk,
    output logic q
);

  assign q = clk;

endmodule

module second_module (
    input  logic a,
    output logic b
);

  assign b = a;

endmodule
