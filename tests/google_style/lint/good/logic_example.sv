// Google Verilog Style Guide: combinational-logic, sequential-logic, case-statements.
// GOOD: logic rules -- always_comb, always_ff, case default, disable fork.
module logic_example (
    input  logic       clk,
    input  logic       rst,
    input  logic [1:0] sel,
    output logic [7:0] y
);

  logic [7:0] y_next;
  logic [7:0] q;

  always_comb begin
    y_next = 8'd0;
    case (sel)
      2'd0: y_next = 8'd1;
      2'd1: y_next = 8'd2;
      default: y_next = 8'd3;
    endcase
  end

  always_ff @(posedge clk) begin
    if (rst) begin
      q <= 8'd0;
    end else begin
      q <= y_next;
    end
  end

  assign y = q;

  initial begin
    fork
      begin
        #1;
      end
    join_any
    disable fork;
  end
endmodule
