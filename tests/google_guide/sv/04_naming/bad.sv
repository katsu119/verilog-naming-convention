// Google Verilog Style Guide coverage: G-037 ... G-047
// Language: SystemVerilog
// Verdict: BAD
// Expected review findings (BAD): G-037 non-snake_case identifiers; G-038 negative enable names; G-039 port renamed across hierarchy; G-040 missing clock-domain prefixes; G-041 missing pipeline stage prefixes; G-042 missing/misapplied _n; G-043 non-standard differential suffixes; G-044 misused _next/_le; G-045 missing _d/_d2; G-046 missing _sMpN/_uMpN; G-047 suffix order reversed

// G-037 BAD: package, module, class, instance, function, task, enum type,
// enum values, constants, and signals violate the naming overview table.
package NamingOverviewPkg;

  typedef enum logic [1:0] {
    IDLE,
    BUSY,
    DONE
  } State;

  localparam int MAX_RETRIES = 4;

endpackage

module NamingOverviewChild (
    input logic clk,
    input logic rst
);
endmodule

class PacketFormatter;
  function new();
  endfunction
endclass

module NamingOverviewBad (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] PayloadData,
    output logic [7:0] ResultData
);

  NamingOverviewPkg::State state;
  logic [7:0] Checksum;

  function automatic logic [7:0] ComputeChecksum(input logic [7:0] Data);
    return Data ^ 8'h5a;
  endfunction

  task automatic DriveBus(output logic [7:0] Value);
    Value = 8'h00;
  endtask

  assign Checksum = ComputeChecksum(PayloadData);
  assign ResultData = Checksum;

  NamingOverviewChild U_CHILD (
      .clk(clk),
      .rst(rst)
  );

endmodule

// G-038 BAD: ports, signals, and parameters are named with negative polarity.
module positive_enable_bad (
    input  logic clk,
    input  logic rst,
    input  logic disable_foo,
    input  logic no_irq,
    output logic not_ready
);

  parameter bit DisableBar = 1'b1;
  parameter bit DisableBaz = 1'b0;

  logic inhibit_bus;

  assign inhibit_bus = disable_foo | no_irq;
  assign not_ready = inhibit_bus & ~DisableBar & ~DisableBaz;

endmodule

// G-039 BAD: the same signal is renamed at the hierarchy boundary.
module hierarchy_child_bad (
    input logic        clk,
    input logic        rst,
    input logic [7:0]  byte_index,
    input logic [31:0] data
);
endmodule

module hierarchy_parent_bad (
    input logic        clk,
    input logic        rst,
    input logic [7:0]  write_address,
    input logic [31:0] write_data
);

  hierarchy_child_bad u_hierarchy_child_bad (
      .clk(clk),
      .rst(rst),
      .byte_index(write_address),
      .data(write_data)
  );

endmodule

// G-040 BAD: a multi-clock module leaves most signals without domain prefixes.
module cdc_multi_clock_bad (
    input  logic       clk_a,
    input  logic       rst_a,
    input  logic       clk_b,
    input  logic       rst_b,
    input  logic [7:0] payload_data,
    input  logic       payload_valid,
    output logic       payload_ready,
    input  logic       foo_ctrl,
    output logic [7:0] bar_data
);

  logic transfer;
  logic [7:0] data_buf;

  assign transfer = payload_valid && payload_ready;
  assign data_buf = payload_data;
  assign bar_data = data_buf;
  assign payload_ready = foo_ctrl;

endmodule

// G-041 BAD: pipeline stage variables have no stage labels.
module pipeline_bad (
    input  logic        clk,
    input  logic        rst,
    input  logic [7:0]  in_x,
    input  logic [7:0]  in_y,
    input  logic        in_valid,
    output logic [15:0] out_product
);

  logic [7:0]  x_reg;
  logic [7:0]  y_reg;
  logic        valid_a;
  logic [15:0] product;
  logic        valid_b;
  logic [15:0] accumulator;
  logic        valid_c;

  always_ff @(posedge clk) begin
    if (rst) begin
      x_reg <= '0;
      y_reg <= '0;
      valid_a <= 1'b0;
      product <= '0;
      valid_b <= 1'b0;
      accumulator <= '0;
      valid_c <= 1'b0;
    end else begin
      x_reg <= in_x;
      y_reg <= in_y;
      valid_a <= in_valid;
      product <= x_reg * y_reg;
      valid_b <= valid_a;
      accumulator <= accumulator + product;
      valid_c <= valid_b;
    end
  end

  assign out_product = accumulator;

endmodule

// G-042 BAD: active-low signals lack _n, and an active-high signal is
// falsely marked with _n.
module active_low_bad (
    input  logic clk,
    input  logic rst,    // active low, missing _n
    input  logic cs,     // active low, missing _n
    output logic irq     // active low, missing _n
);

  logic ready_n;  // active high despite the _n suffix

  assign irq = rst & cs;
  assign ready_n = ~irq;

endmodule

// G-043 BAD: differential pairs use inconsistent, non-standard suffixes.
module differential_bad (
    input  logic       clk_pos,
    input  logic       clk_neg,
    input  logic [7:0] data_p,
    input  logic [7:0] data_b,
    output logic       tx_plus,
    output logic       tx_minus
);

  assign tx_plus = data_p[0] ^ clk_pos;
  assign tx_minus = data_b[0] ^ clk_neg;

endmodule

// G-044 BAD: _next is the register output, the D input has no _next, and the
// load enable is not named _le.
module register_suffix_bad (
    input  logic        clk,
    input  logic        rst,
    input  logic [15:0] foo_in,
    input  logic        foo_enable,
    output logic [15:0] foo_next
);

  logic [15:0] foo;

  always_ff @(posedge clk) begin
    if (rst) begin
      foo <= '0;
    end else if (foo_enable) begin
      foo <= foo_in;
    end
  end

  assign foo_next = foo;

endmodule

// G-045 BAD: delayed copies are named _delay, _q, and _old instead of
// _d, _d2, and _d3.
module delayed_bad (
    input  logic clk,
    input  logic rst,
    input  logic data_valid,
    output logic data_valid_old
);

  logic data_valid_delay;
  logic data_valid_q;

  always_ff @(posedge clk) begin
    if (rst) begin
      data_valid_delay <= 1'b0;
      data_valid_q <= 1'b0;
      data_valid_old <= 1'b0;
    end else begin
      data_valid_delay <= data_valid;
      data_valid_q <= data_valid_delay;
      data_valid_old <= data_valid_q;
    end
  end

endmodule

// G-046 BAD: fixed-point signals do not use _sMpN/_uMpN notation.
module fixed_point_bad (
    input  logic signed [14:0] foo_q3_12,
    input  logic        [12:0] bar_fixed_4_9,
    output logic signed [17:0] foo_bar
);

  assign foo_bar = foo_q3_12 + signed'({1'b0, bar_fixed_4_9, 3'd0});

endmodule

// G-047 BAD: timing suffixes precede semantic and fixed-point suffixes, and
// differential polarity precedes active-low polarity.
module suffix_order_bad (
    input  logic               clk,
    input  logic               rst,
    input  logic               in_valid,
    input  logic        [15:0] packet_len_bytes,
    input  logic signed [14:0] coeff_s3p12,
    input  logic               sync_p,
    input  logic               sync_n
);

  logic               in_d_valid;
  logic        [15:0] packet_len_next_bytes;
  logic signed [14:0] coeff_next_s3p12;
  logic               sync_p_n;
  logic               sync_n_n;

  always_ff @(posedge clk) begin
    if (rst) begin
      in_d_valid <= 1'b0;
    end else begin
      in_d_valid <= in_valid;
    end
  end

  assign packet_len_next_bytes = packet_len_bytes + 16'd1;
  assign coeff_next_s3p12 = coeff_s3p12;
  assign sync_p_n = sync_p;
  assign sync_n_n = sync_n;

endmodule
