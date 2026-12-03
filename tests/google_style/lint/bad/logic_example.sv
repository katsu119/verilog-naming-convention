// Google Verilog Style Guide: combinational-logic, sequential-logic, case-statements.
// BAD: logic rules -- one violation per rule.
module logic_example (
    input  logic       clk,
    input  logic [1:0] sel,
    output logic [7:0] comb,
    output logic [7:0] seq
);

  always @* begin
    comb = 8'd0;
    case (sel)
      2'd0: comb = 8'd1;
    endcase
  end

  always_comb begin
    seq <= 8'd2;
  end

  always_ff @(posedge clk) begin
    seq = 8'd3;
  end

endmodule
