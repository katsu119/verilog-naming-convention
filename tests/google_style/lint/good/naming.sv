// Google Verilog Style Guide: naming-overview, signal-conventions, defines, constraints.
// GOOD: signal, parameter, macro, and constraint naming per the Google style guide.
`define GOOD_PACKET_BYTES 64  // GOOD: macros use UPPER_SNAKE_CASE.

module naming #(
    // GOOD: tunable parameters use UpperCamelCase.
    parameter int NumBits = 8,
    parameter int MaxPacketBytes = `GOOD_PACKET_BYTES
) (
    input  logic               clk,
    input  logic [NumBits-1:0] data_in,
    output logic [NumBits-1:0] data_out
);
  // GOOD: module-scoped constants use UpperCamelCase localparam names.
  localparam int StepCount = 4;

  // GOOD: nets, variables, and ports use lower_snake_case.
  logic [NumBits-1:0] masked_data;
  logic               valid_data;

  assign masked_data = data_in;
  assign valid_data = |masked_data;
  assign data_out = masked_data;
endmodule

// GOOD: constraint names use lower_snake_case with a _c suffix.
class naming_packet;
  rand int unsigned pkt_size_in_bytes;

  constraint pkt_size_in_bytes_c {
    pkt_size_in_bytes inside {[64 : 1500]};
  }

  function new();
  endfunction
endclass
