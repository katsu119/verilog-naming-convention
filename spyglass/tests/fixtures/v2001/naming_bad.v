// Google Verilog Style Guide coverage: G-037 ... G-047
// Language: Verilog-2001
// Verdict: BAD
// Expected review findings (BAD): G-037 non-snake_case identifiers; G-038 negative enable names; G-039 port renamed across hierarchy; G-040 missing clock-domain prefixes; G-041 missing pipeline stage prefixes; G-042 missing/misapplied _n; G-043 non-standard differential suffixes; G-044 misused _next/_le; G-045 missing _d/_d2; G-046 missing _sMpN/_uMpN; G-047 suffix order reversed

// G-037 BAD: module, instance, function, task, constant, and signal names
// violate the naming overview table.
module NamingOverviewChild (
    input wire clk,
    input wire rst
);
endmodule

module NamingOverviewBad (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] PayloadData,
    output wire [7:0] ResultData
);

  localparam MAX_RETRIES = 4;
  wire [7:0] Checksum;

  function [7:0] ComputeChecksum;
    input [7:0] Data;
    begin
      ComputeChecksum = Data ^ 8'h5a;
    end
  endfunction

  task DriveBus;
    output [7:0] Value;
    begin
      Value = 8'h00;
    end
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
    input  wire clk,
    input  wire rst,
    input  wire disable_foo,
    input  wire no_irq,
    output wire not_ready
);

  parameter DisableBar = 1'b1;
  parameter DisableBaz = 1'b0;

  wire inhibit_bus;

  assign inhibit_bus = disable_foo | no_irq;
  assign not_ready = inhibit_bus & ~DisableBar & ~DisableBaz;

endmodule

// G-039 BAD: the same signal is renamed at the hierarchy boundary.
module hierarchy_child_bad (
    input wire        clk,
    input wire        rst,
    input wire [7:0]  byte_index,
    input wire [31:0] data
);
endmodule

module hierarchy_parent_bad (
    input wire        clk,
    input wire        rst,
    input wire [7:0]  write_address,
    input wire [31:0] write_data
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
    input  wire       clk_a,
    input  wire       rst_a,
    input  wire       clk_b,
    input  wire       rst_b,
    input  wire [7:0] payload_data,
    input  wire       payload_valid,
    output wire       payload_ready,
    input  wire       foo_ctrl,
    output wire [7:0] bar_data
);

  wire transfer;
  wire [7:0] data_buf;

  assign transfer = payload_valid && payload_ready;
  assign data_buf = payload_data;
  assign bar_data = data_buf;
  assign payload_ready = foo_ctrl;

endmodule

// G-041 BAD: pipeline stage variables have no stage labels.
module pipeline_bad (
    input  wire        clk,
    input  wire        rst,
    input  wire [7:0]  in_x,
    input  wire [7:0]  in_y,
    input  wire        in_valid,
    output wire [15:0] out_product
);

  reg [7:0]  x_reg;
  reg [7:0]  y_reg;
  reg        valid_a;
  reg [15:0] product;
  reg        valid_b;
  reg [15:0] accumulator;
  reg        valid_c;

  always @(posedge clk) begin
    if (rst) begin
      x_reg <= 8'd0;
      y_reg <= 8'd0;
      valid_a <= 1'b0;
      product <= 16'd0;
      valid_b <= 1'b0;
      accumulator <= 16'd0;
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
    input  wire clk,
    input  wire rst,    // active low, missing _n
    input  wire cs,     // active low, missing _n
    output wire irq     // active low, missing _n
);

  wire ready_n;  // active high despite the _n suffix

  assign irq = rst & cs;
  assign ready_n = ~irq;

endmodule

// G-043 BAD: differential pairs use inconsistent, non-standard suffixes.
module differential_bad (
    input  wire       clk_pos,
    input  wire       clk_neg,
    input  wire [7:0] data_p,
    input  wire [7:0] data_b,
    output wire       tx_plus,
    output wire       tx_minus
);

  assign tx_plus = data_p[0] ^ clk_pos;
  assign tx_minus = data_b[0] ^ clk_neg;

endmodule

// G-044 BAD: _next is the register output, the D input has no _next, and the
// load enable is not named _le.
module register_suffix_bad (
    input  wire        clk,
    input  wire        rst,
    input  wire [15:0] foo_in,
    input  wire        foo_enable,
    output wire [15:0] foo_next
);

  reg [15:0] foo;

  always @(posedge clk) begin
    if (rst) begin
      foo <= 16'd0;
    end else if (foo_enable) begin
      foo <= foo_in;
    end
  end

  assign foo_next = foo;

endmodule

// G-045 BAD: delayed copies are named _delay, _q, and _old instead of
// _d, _d2, and _d3.
module delayed_bad (
    input  wire clk,
    input  wire rst,
    input  wire data_valid,
    output reg  data_valid_old
);

  reg data_valid_delay;
  reg data_valid_q;

  always @(posedge clk) begin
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
    input  wire signed [14:0] foo_q3_12,
    input  wire        [12:0] bar_fixed_4_9,
    output wire signed [17:0] foo_bar
);

  assign foo_bar = foo_q3_12 + $signed({1'b0, bar_fixed_4_9, 3'd0});

endmodule

// G-047 BAD: timing suffixes precede semantic and fixed-point suffixes, and
// differential polarity precedes active-low polarity.
module suffix_order_bad (
    input  wire               clk,
    input  wire               rst,
    input  wire               in_valid,
    input  wire        [15:0] packet_len_bytes,
    input  wire signed [14:0] coeff_s3p12,
    input  wire               sync_p,
    input  wire               sync_n
);

  reg                in_d_valid;
  wire        [15:0] packet_len_next_bytes;
  wire signed [14:0] coeff_next_s3p12;
  wire               sync_p_n;
  wire               sync_n_n;

  always @(posedge clk) begin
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
