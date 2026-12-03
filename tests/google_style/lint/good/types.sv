// Google Verilog Style Guide: enumerations, structs-unions, parametrized-objects.
// GOOD: named enum, struct, and union types declared with typedef.
module types #(
    parameter type data_t = logic [7:0],  // GOOD: type parameter ends with _t.
    parameter int NumChannels = 2
) (
    input  logic       clk,
    input  data_t      data_in,
    output data_t      data_out
);
  // GOOD: enum type is typedef'd, ends with _t, and uses 4-state storage.
  typedef enum logic [1:0] {
    kIdle,
    kBusy,
    kDone
  } state_t;

  // GOOD: struct type is typedef'd and ends with _t.
  typedef struct packed {
    logic  valid;
    data_t payload;
  } payload_t;

  // GOOD: union type is typedef'd and ends with _t.
  typedef union packed {
    data_t   as_data;
    logic [7:0] as_byte;
  } data_view_t;

  state_t   state_r;
  payload_t payload_q;
  data_view_t view_comb;

  assign data_out = data_in;
endmodule
