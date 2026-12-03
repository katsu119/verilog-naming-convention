// Google Verilog Style Guide: module-header-spacing, parameterized-type-spacing.
module formal_parameters #(
    parameter int                 Width      = 8,
    parameter int                 Depth      = 16,
    parameter bit                 UseParity  = 1'b0,
    parameter logic [Width - 1:0] ResetValue = '0
) (
    input  wire                clk,
    input  wire                rst_n,
    output logic [Width - 1:0] q
);

  logic [Width - 1:0] mem[Depth];

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      q <= ResetValue;
    end else begin
      q <= mem[0] ^ {Width{UseParity}};
    end
  end

endmodule
