// Google Verilog Style Guide: module-instantiation-spacing, tabular-alignment.
module named_ports_params (
    input  wire        clk,
    input  wire        rst_n,
    output logic [7:0] data_out
);

  logic [7:0] fifo_data;
  logic       fifo_valid;

  sub_fifo #(
      .Depth              (16),
      .Width              (8),
      .AlmostFullThreshold(12)
  ) u_fifo (
      .clk     (clk),
      .rst_n   (rst_n),
      .push    (1'b0),
      .pop     (1'b1),
      .data_in (8'h00),
      .data_out(fifo_data),
      .valid   (fifo_valid)
  );

  assign data_out = fifo_valid ? fifo_data : 8'h00;

endmodule
