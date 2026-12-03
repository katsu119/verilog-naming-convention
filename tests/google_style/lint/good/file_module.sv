// Google Verilog Style Guide: file-names.
// GOOD: the module name matches the file name (file_module.sv),
// and the file declares exactly one module.

module file_module (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] d,
    output logic [7:0] q
);

  always_ff @(posedge clk) begin
    if (rst) begin
      q <= '0;
    end else begin
      q <= d;
    end
  end

endmodule
