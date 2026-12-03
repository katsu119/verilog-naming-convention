// Coverage: G-078, G-079, G-081, G-083 (Google Verilog Style Guide:
//           "函数与任务" / functions and tasks).
// Language: SystemVerilog-2017.
// Verdict: GOOD. Every snippet follows the rule named in its comment.
// Expected review findings: none.

`timescale 1ns / 1ps

// G-078 GOOD: a module is the default wrapper for synthesizable behavior; a
// function is reserved for short combinational logic with a single output.
module parity_checker (
    input  logic [7:0] data,
    output logic       parity
);

  // G-079 GOOD: function template - parenthesized formal parameters, explicit
  // parameter types, begin/end body, one return statement, named endfunction.
  // G-081 GOOD: the return data type is explicitly declared as logic.
  // G-083 GOOD: every parameter carries an explicit direction.
  function automatic logic parity8(input logic [7:0] value);
    logic result;
    begin
      result = ^value;
      return result;
    end
  endfunction : parity8

  assign parity = parity8(data);

endmodule

// G-078 GOOD: behavior with multiple outputs is packaged in a module rather
// than in a function or a task.
module one_hot_decoder (
    input  logic [1:0] sel,
    output logic       one_hot_a,
    output logic       one_hot_b,
    output logic       one_hot_c
);

  always_comb begin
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

  logic [7:0] data;
  logic       parity;
  logic       expected;

  parity_checker dut (
      .data  (data),
      .parity(parity)
  );

  // G-079 GOOD: task template - explicit parameter types, begin/end body, and
  // a named endtask.
  task automatic drive_and_check(input logic [7:0] stimulus, output logic exp);
    begin
      data = stimulus;
      #1ns;
      exp = ^stimulus;
    end
  endtask : drive_and_check

  // G-081 GOOD: a function that produces no value is declared void.
  function automatic void report_sample(input logic [7:0] value);
    begin
      $display("sample=%h", value);
    end
  endfunction : report_sample

  initial begin
    drive_and_check(8'hA5, expected);
    report_sample(data);
    if (parity !== expected) begin
      $error("parity mismatch: got %b, expected %b", parity, expected);
    end
  end

endmodule
