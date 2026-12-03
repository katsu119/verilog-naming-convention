// Google Verilog Style Guide coverage: G-001, G-002
// Language: SystemVerilog
// Verdict: BAD
// Expected review findings (BAD): G-001 deviation with no comment explaining
// why the exception is needed; G-002 Verilog-1995 style RTL in a SystemVerilog
// project.

// G-002 BAD: new RTL must be written in SystemVerilog-2017, but this module
// uses Verilog-1995 port declarations, reg variables and a plain always block
// with a hand-written sensitivity list.
module legacy_counter_top (clk, rst, count);
  input clk;
  input rst;
  output [7:0] count;
  reg [7:0] count;

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      count <= 8'd0;
    end else begin
      count <= count + 8'd1;
    end
  end
endmodule

// G-002 BAD: the combinational logic also stays in Verilog-1995 style: a reg
// assigned with blocking assignments inside always @(...) instead of logic
// inside always_comb.
module legacy_mux_top (sel, a, b, y);
  input sel;
  input [7:0] a;
  input [7:0] b;
  output [7:0] y;
  reg [7:0] y;

  always @(sel or a or b) begin
    if (sel) begin
      y = a;
    end else begin
      y = b;
    end
  end
endmodule

// G-001 BAD: the assignment below is far longer than the 100-character limit
// and departs from the style guide, but nothing explains why the exception is
// necessary, which G-001 requires.
module exception_missing_note_top (
    input  logic        clk,
    input  logic [31:0] bus_data,
    input  logic [31:0] mask_data,
    input  logic [31:0] tag_data,
    output logic [31:0] exception_result
);

  always_ff @(posedge clk) begin
    exception_result <= (bus_data & mask_data) | (tag_data & ~mask_data) | ((bus_data ^ tag_data) & mask_data);
  end

endmodule : exception_missing_note_top
