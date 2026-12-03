// Coverage: G-078, G-079, G-081, G-083 (Google Verilog Style Guide:
//           "函数与任务" / functions and tasks).
// Language: Verilog-2001 (IEEE 1364-2001).
// Verdict: GOOD.
// N/A note: G-081 has two branches - an explicit return type or "void".
//           Verilog-2001 has no "void" functions, so only the explicit return
//           range is expressible and is shown below.
// Expected review findings: none.

`timescale 1ns / 1ps

// G-078 GOOD: a module is the default wrapper for synthesizable behavior; a
// function is reserved for short combinational logic with a single output.
module parity_checker (
    input  wire [7:0] data,
    output wire       parity
);

  // G-079 GOOD: function template - parenthesized formal parameters, explicit
  // parameter types, begin/end body, and a named endfunction.
  // G-081 GOOD: the return range is explicitly declared as [0:0].
  // G-083 GOOD: every parameter carries an explicit direction.
  function automatic [0:0] parity8(input [7:0] value);
    begin
      parity8 = ^value;
    end
  endfunction : parity8

  assign parity = parity8(data);

endmodule

// G-078 GOOD: behavior with multiple outputs is packaged in a module rather
// than in a function or a task.
module one_hot_decoder (
    input  wire [1:0] sel,
    output reg        one_hot_a,
    output reg        one_hot_b,
    output reg        one_hot_c
);

  always @* begin
    one_hot_a = 1'b0;
    one_hot_b = 1'b0;
    one_hot_c = 1'b0;
    case (sel)
      2'd0: one_hot_a = 1'b1;
      2'd1: one_hot_b = 1'b1;
      2'd2: one_hot_c = 1'b1;
      default: begin
        one_hot_a = 1'b0;
        one_hot_b = 1'b0;
        one_hot_c = 1'b0;
      end
    endcase
  end

endmodule

// G-078 GOOD: a task is acceptable in non-synthesizable code such as a
// testbench (it is never used to model synthesizable RTL).
// G-083 GOOD: all parameters of the task below state a direction.
module parity_checker_tb;

  reg  [7:0] data;
  wire       parity;
  reg        expected;

  parity_checker dut (
      .data  (data),
      .parity(parity)
  );

  // G-079 GOOD: task template - explicit parameter types, begin/end body, and
  // a named endtask.
  task automatic drive_and_check(input [7:0] stimulus, output exp);
    begin
      data = stimulus;
      #1ns;
      exp = ^stimulus;
    end
  endtask : drive_and_check

  initial begin
    drive_and_check(8'hA5, expected);
    if (parity !== expected) begin
      $display("parity mismatch: got %b, expected %b", parity, expected);
    end
  end

endmodule
