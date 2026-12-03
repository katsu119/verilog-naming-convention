// Google Verilog Style Guide: naming-overview, signal-conventions, defines, constraints.
// BAD: examples that violate the naming rules.
`define BadMacroValue 64  // BAD: macro name is not UPPER_SNAKE_CASE.

module naming #(
    parameter int NumBits = 8,
    parameter int bad_param_bits = 8  // BAD: parameter is not UpperCamelCase.
) (
    input  logic               clk,
    input  logic [NumBits-1:0] BadSignal,  // BAD: signal is not lower_snake_case.
    output logic [NumBits-1:0] data_out
);
  localparam int bad_local_count = 4;  // BAD: localparam is not UpperCamelCase.
  logic AnotherBadSignal;              // BAD: variable is not lower_snake_case.

  assign data_out = BadSignal;
  assign AnotherBadSignal = |BadSignal;
endmodule

class naming_packet;
  rand int unsigned pkt_size_in_bytes;

  constraint Bad_Constraint_Name {  // BAD: constraint lacks lower_snake_case _c suffix.
    pkt_size_in_bytes inside {[64 : 1500]};
  }

  function new();
  endfunction
endclass
