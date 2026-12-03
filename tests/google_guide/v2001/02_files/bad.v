// Google Verilog Style Guide coverage: G-005, G-007, G-008, G-009, G-011
// Language: Verilog-2001
// Verdict: BAD
// Expected review findings (BAD): G-005 Verilog-2001 kept in .sv and .svh
// files; G-007 a design without the required [design]_top module; G-008
// implementation placed before declarations; G-009 a module with no header
// comment; G-011 generated code shipped without its generator, inputs and
// recipe.

// G-005 BAD: this Verilog-2001 source is saved as uart_decl_order.sv. The .sv
// extension is reserved for SystemVerilog, so Verilog-2001 modules must use
// .v.
// G-005 BAD: the shared macro text below is saved as uart_defs.svh, but
// Verilog-2001 macro files must use the .vh extension.
`define UART_IDLE_VALUE 8'hff

// G-009 BAD: no header comment appears above this module, so the reader is not
// told what the design element is for.
// G-007 BAD: the design's top module is named uart instead of uart_top, so the
// standard uart_top.v file does not exist.
module uart (
    input  wire       clk,
    input  wire [7:0] tx_data,
    output reg        tx_valid
);

  always @(posedge clk) begin
    tx_valid <= |tx_data;
  end

endmodule : uart

// G-009 BAD: this module also has no header comment before it.
// G-008 BAD: the implementation appears before the declaration of the signal it
// reads, so the file order is header, implementation, declarations instead of
// header, declarations, implementation.
module uart_filter (
    input  wire       clk,
    input  wire [7:0] rx_data,
    output reg  [7:0] filtered_data
);

  always @(posedge clk) begin
    filtered_data <= rx_data & filter_mask;
  end

  reg [7:0] filter_mask;  // G-008 BAD: declared after the implementation.

endmodule : uart_filter

// G-009 BAD: the header comment for the generated block below is missing.
// G-011 BAD: this generated module ships without the generator script, its
// input files and the generation recipe, and the generator stripped its /** **/
// marker, so the output cannot be reproduced from the repository.
module uart_generated_csr (
    input  wire       clk,
    input  wire [7:0] write_data,
    output reg  [7:0] read_data
);

  always @(posedge clk) begin
    read_data <= write_data;
  end

endmodule : uart_generated_csr
