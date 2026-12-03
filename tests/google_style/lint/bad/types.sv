// Google Verilog Style Guide: enumerations, structs-unions, parametrized-objects.
// BAD: unnamed and misnamed enum, struct, and union types.
module types #(
    parameter type BadParamType = logic  // BAD: type parameter lacks lower_snake_case _t.
) (
    input  logic clk
);
  // BAD: anonymous struct type is not reusable.
  struct packed {
    logic       valid;
    logic [7:0] payload;
  } payload;

  // BAD: struct typedef name is not lower_snake_case with a _t suffix.
  typedef struct packed {
    logic [7:0] as_byte;
  } BadPayload;

  // BAD: anonymous enum type is not reusable.
  enum logic [1:0] {
    kIdle,
    kBusy
  } mode;

  // BAD: enum typedef name is not lower_snake_case with a _t or _e suffix.
  typedef enum logic [1:0] {
    kOff,
    kOn
  } BadState;

  assign payload.valid = |payload.payload;
  assign mode = kIdle;
endmodule
