// Google Verilog Style Guide coverage: G-005, G-007, G-008, G-009, G-011
// Language: SystemVerilog
// Verdict: BAD
// Expected review findings (BAD): G-005 SystemVerilog kept in a .v file and in
// a .vh macro file; G-007 a design without the required [design]_top module and
// [design]_pkg package; G-008 implementation placed before declarations; G-009
// a module with no header comment; G-011 generated code shipped without its
// generator, inputs and recipe.

// G-005 BAD: this SystemVerilog source is saved as uart.v. The .v extension is
// reserved for Verilog-2001 files, so SystemVerilog modules must use .sv. The
// module itself is clearly SystemVerilog: it uses logic and always_ff.
// G-005 BAD: the shared SystemVerilog macro text below is saved as
// uart_defs.vh, but SystemVerilog macro files must use the .svh extension.
`define UART_IDLE_VALUE 8'hff

// G-009 BAD: no header comment appears above this module, so the reader is not
// told what the design element is for.
// G-007 BAD: the design's top module is named uart instead of uart_top, so the
// standard uart_top.sv file does not exist.
module uart (
    input  logic       clk,
    input  logic [7:0] tx_data,
    output logic       tx_valid
);

  always_ff @(posedge clk) begin
    tx_valid <= |tx_data;
  end

endmodule : uart

// G-007 BAD: the design's package is called uart_defs, so the standard
// uart_pkg.sv / uart_pkg package pair is missing.
package uart_defs;

  localparam int UartWidth = 8;

endpackage : uart_defs

// G-009 BAD: this module also has no header comment before it.
// G-008 BAD: the implementation appears before the declaration of the signal it
// reads, so the file order is header, implementation, declarations instead of
// header, declarations, implementation.
module uart_decl_order (
    input  logic       clk,
    input  logic [7:0] rx_data,
    output logic [7:0] filtered_data
);

  always_ff @(posedge clk) begin
    filtered_data <= rx_data & filter_mask;
  end

  logic [7:0] filter_mask;  // G-008 BAD: declared after the implementation.

endmodule : uart_decl_order

// G-009 BAD: the header comment for the generated block below is missing.
// G-011 BAD: this generated module ships without the generator script, its
// input files and the generation recipe, and the generator stripped its /** **/
// marker, so the output cannot be reproduced from the repository.
module uart_csr (
    input  logic       clk,
    input  logic [7:0] write_data,
    output logic [7:0] read_data
);

  always_ff @(posedge clk) begin
    read_data <= write_data;
  end

endmodule : uart_csr
