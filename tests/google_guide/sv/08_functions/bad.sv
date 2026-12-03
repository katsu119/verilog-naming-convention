// Coverage: G-078, G-079, G-081, G-083 (Google Verilog Style Guide:
//           "函数与任务" / functions and tasks).
// Language: SystemVerilog-2017.
// Verdict: BAD. Every snippet violates the rule named in its comment; the file
//          stays syntactically valid so that parsers and tools can read it.
// Expected review findings:
//   * G-078: a task models synthesizable combinational logic.
//   * G-079: function/task definitions depart from the required template
//     (non-ANSI formals, missing begin/end, unnamed endfunction).
//   * G-081: a function return type is left implicit.
//   * G-083: parameter directions are mixed inside one function/task.

`timescale 1ns / 1ps

// G-078 BAD: a task is used to implement synthesizable combinational logic.
module parity_checker_bad (
    input  logic [7:0] data,
    output logic       parity
);

  task automatic calc_parity(output logic p);
    begin
      p = ^data;
    end
  endtask : calc_parity

  always_comb begin
    calc_parity(parity);
  end

endmodule

// G-079 BAD: non-ANSI formal parameters, several body statements without
// begin/end, and an unnamed endfunction.
module template_bad (
    input  logic [3:0] a,
    output logic [3:0] y
);

  logic [3:0] tmp;

  function automatic logic [3:0] add_one;
    input [3:0] value;
    tmp = value + 4'd1;
    add_one = tmp;
  endfunction

  assign y = add_one(a);

endmodule

// G-081 BAD: the function return type is implicit, so the 1-bit default
// silently truncates the 4-bit sum computed in the body.
module implicit_return_type_bad (
    input  logic [3:0] a,
    output logic       carry_hint
);

  function automatic truncating_add(input logic [3:0] value);
    begin
      return value + 4'd1;
    end
  endfunction : truncating_add

  assign carry_hint = truncating_add(a);

endmodule

// G-083 BAD: 'lhs' declares a direction while 'rhs' does not, so a reader
// cannot tell the direction of the second parameter.
module mixed_directions_bad (
    input  logic [3:0] a,
    input  logic [3:0] b,
    output logic [3:0] y
);

  function automatic logic [3:0] pick(input logic [3:0] lhs, logic [3:0] rhs);
    begin
      pick = lhs[0] ? rhs : lhs;
    end
  endfunction : pick

  assign y = pick(a, b);

endmodule

// G-083 BAD: follows the guide's counter-example - because 'a' is a ref
// argument, the direction-less 'b' is treated as ref as well.
module ref_direction_bad_tb;

  int counter;
  int other;

  task automatic bump(ref int a, int b);
    begin
      a = a + 1;
      b = b + 1;
    end
  endtask : bump

  initial begin
    bump(counter, other);
  end

endmodule
