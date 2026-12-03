// Google Verilog Style Guide: case-item-spacing.
module case_items (
    input  wire  [1:0] sel,
    output logic [7:0] out
);

  always_comb begin
    case (sel)
      2'b00:   out = 8'h01;
      2'b01:   out = 8'h02 + 8'h03;
      2'b10: begin
        out = 8'h04;
        out = out + 8'h01;
      end
      default: out = 8'h00;
    endcase
  end

endmodule
