// Google Verilog Style Guide: indentation, expressions, comma-spacing.
module basic_indent_spacing (
    input  wire        clk,
    input  wire        rst_n,
    input  wire  [7:0] data_in,
    output logic [7:0] data_out
);

  logic [7:0] counter;
  logic       enable;

  assign enable   = (counter != 8'h00) && rst_n;
  assign data_out = data_in + counter;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      counter <= 8'h00;
    end else begin
      counter <= counter + 8'h01;
    end
  end

endmodule
