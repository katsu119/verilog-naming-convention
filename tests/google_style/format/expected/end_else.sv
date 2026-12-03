// Google Verilog Style Guide: eschatology.
module end_else (
    input  wire        clk,
    input  wire  [1:0] mode,
    output logic [7:0] out
);

  always_comb begin
    if (mode == 2'b00) begin
      out = 8'h01;
    end else begin
      out = 8'h02;
    end
  end

  always_ff @(posedge clk) begin
    if (mode == 2'b10) begin
      out <= 8'h04;
    end else if (mode == 2'b11) begin
      out <= 8'h08;
    end else begin
      out <= 8'h00;
    end
  end

endmodule
