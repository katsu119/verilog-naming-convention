// Google Verilog Style Guide: naming-overview.
// GOOD: interface names use lower_snake_case with an _if suffix.
interface interface_naming_if;
  logic       valid_data;    // GOOD: signals use lower_snake_case.
  logic [7:0] payload_data;
  logic       ready_data;

  modport monitor (input valid_data, payload_data, ready_data);
endinterface
