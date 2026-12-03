// Coverage: G-078, G-079, G-081, G-083 (Google Verilog Style Guide:
//           "函数与任务" / functions and tasks).
// Language: Verilog-2001 (IEEE 1364-2001).
// Verdict: BAD. Every snippet violates the rule named in its comment; the file
//          stays syntactically valid so that parsers and tools can read it.
// Expected review findings:
//   * G-078: a task models synthesizable combinational logic.
//   * G-079: function definition departs from the template (non-ANSI formals,
//     missing begin/end, unnamed endfunction).
//   * G-081: a function return width is left implicit.
//   * G-083: parameter directions are mixed inside one function.

`timescale 1ns / 1ps

// G-078 BAD: a task is used to implement synthesizable combinational logic.
module parity_checker_bad (
    input  wire [7:0] data,
    output reg        parity
);

  task automatic calc_parity(output p);
    begin
      p = ^data;
    end
  endtask : calc_parity

  always @* begin
    calc_parity(parity);
  end

endmodule

// G-079 BAD: non-ANSI formal parameters, several body statements without
// begin/end, and an unnamed endfunction.
module template_bad (
    input  wire [3:0] a,
    output wire [3:0] y
);

  reg [3:0] tmp;

  function automatic [3:0] add_one;
    input [3:0] value;
    tmp = value + 4'd1;
    add_one = tmp;
  endfunction

  assign y = add_one(a);

endmodule

// G-081 BAD: the return width is implicit, so the 1-bit default silently
// truncates the 4-bit sum computed in the body.
module implicit_return_type_bad (
    input  wire [3:0] a,
    output wire       carry_hint
);

  function automatic truncating_add(input [3:0] value);
    begin
      truncating_add = value + 4'd1;
    end
  endfunction : truncating_add

  assign carry_hint = truncating_add(a);

endmodule

// G-083 BAD: 'lhs' declares a direction while 'rhs' does not, so a reader
// cannot tell the direction of the second parameter.
module mixed_directions_bad (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [3:0] y
);

  function automatic [3:0] pick(input [3:0] lhs, [3:0] rhs);
    begin
      pick = lhs[0] ? rhs : lhs;
    end
  endfunction : pick

  assign y = pick(a, b);

endmodule
