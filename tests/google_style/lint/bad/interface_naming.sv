// Google Verilog Style Guide: naming-overview.
// BAD: interface names must be lower_snake_case with an _if suffix.
interface BadInterface;  // BAD: UpperCamelCase and no _if suffix.
  logic       valid_data;
  logic [7:0] payload_data;

  modport monitor (input valid_data, payload_data);
endinterface
