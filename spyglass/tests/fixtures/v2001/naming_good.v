// Google Verilog Style Guide coverage: G-037 ... G-047
// Language: Verilog-2001
// Verdict: GOOD
// Expected review findings (BAD): none

// G-037 GOOD: module, instance, function, task, and constant names follow the
// naming overview table (package/class/enum are SystemVerilog-only, N/A here).
module naming_overview_child (
    input wire clk,
    input wire rst
);
endmodule

module naming_overview_good (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] payload_data,
    output wire [7:0] result_data
);

  localparam MaxRetries = 4;
  wire [7:0] checksum;

  function [7:0] compute_checksum;
    input [7:0] data;
    begin
      compute_checksum = data ^ 8'h5a;
    end
  endfunction

  task drive_bus;
    output [7:0] value;
    begin
      value = 8'h00;
    end
  endtask

  assign checksum = compute_checksum(payload_data);
  assign result_data = checksum;

  naming_overview_child u_naming_overview_child (
      .clk(clk),
      .rst(rst)
  );

endmodule

// G-038 GOOD: ports, signals, and parameters use positive enable names.
module positive_enable_good (
    input  wire clk,
    input  wire rst,
    input  wire enable_foo,
    input  wire foo_enable,
    output wire irq_enable
);

  parameter EnableBar = 1'b0;
  parameter EnableBaz = 1'b1;

  wire enable_bus;

  assign enable_bus = enable_foo & foo_enable;
  assign irq_enable = EnableBar | EnableBaz | enable_bus;

endmodule

// G-039 GOOD: the parent signal keeps the same name as the child port.
module hierarchy_child_good (
    input wire        clk,
    input wire        rst,
    input wire [7:0]  write_byte_address,
    input wire [31:0] write_data
);
endmodule

module hierarchy_parent_good (
    input wire        clk,
    input wire        rst,
    input wire [7:0]  write_byte_address,
    input wire [31:0] write_data
);

  hierarchy_child_good u_hierarchy_child_good (
      .clk(clk),
      .rst(rst),
      .write_byte_address(write_byte_address),
      .write_data(write_data)
  );

endmodule

// G-040 GOOD: every port and internal signal is prefixed with its clock domain.
module cdc_multi_clock_good (
    input  wire       foo_clk,
    input  wire       foo_arst,
    input  wire       bar_clk,
    input  wire       bar_arst,
    input  wire [7:0] foo_payload_data,
    input  wire       foo_payload_valid,
    output wire       foo_payload_ready,
    output wire [7:0] bar_payload_data,
    output wire       bar_payload_valid,
    input  wire       bar_payload_ready
);

  wire foo_transfer;
  wire bar_transfer;

  assign foo_transfer = foo_payload_valid && foo_payload_ready;
  assign bar_transfer = bar_payload_valid && bar_payload_ready;

endmodule

// G-041 GOOD: pipeline variables are grouped by stage prefix.
module pipeline_good (
    input  wire        clk,
    input  wire        rst,
    input  wire [7:0]  in_x,
    input  wire [7:0]  in_y,
    input  wire        in_valid,
    output wire [15:0] out_product
);

  reg [7:0]  p1_x;
  reg [7:0]  p1_y;
  reg        p1_valid;
  reg [15:0] p2_product;
  reg        p2_valid;
  reg [15:0] p3_accumulator;
  reg        p3_valid;

  always @(posedge clk) begin
    if (rst) begin
      p1_x <= 8'd0;
      p1_y <= 8'd0;
      p1_valid <= 1'b0;
    end else begin
      p1_x <= in_x;
      p1_y <= in_y;
      p1_valid <= in_valid;
    end
  end

  always @(posedge clk) begin
    if (rst) begin
      p2_product <= 16'd0;
      p2_valid <= 1'b0;
    end else begin
      p2_product <= p1_x * p1_y;
      p2_valid <= p1_valid;
    end
  end

  always @(posedge clk) begin
    if (rst) begin
      p3_accumulator <= 16'd0;
      p3_valid <= 1'b0;
    end else begin
      p3_accumulator <= p3_accumulator + p2_product;
      p3_valid <= p2_valid;
    end
  end

  assign out_product = p3_accumulator;

endmodule

// G-042 GOOD: every active-low signal carries the _n suffix.
module active_low_good (
    input  wire clk,
    input  wire arst_n,
    input  wire chip_select_n,
    input  wire fifo_empty_n,
    output wire irq_n
);

  wire data_valid_n;

  assign data_valid_n = chip_select_n & fifo_empty_n;
  assign irq_n = ~data_valid_n;

endmodule

// G-043 GOOD: differential pairs use matching _p and _n suffixes.
module differential_good (
    input  wire       clk_p,
    input  wire       clk_n,
    input  wire [7:0] data_p,
    input  wire [7:0] data_n,
    output wire       tx_p,
    output wire       tx_n
);

  assign tx_p = data_p[0] ^ clk_p;
  assign tx_n = data_n[0] ^ clk_n;

endmodule

// G-044 GOOD: _next is the register D input and _le is the load enable.
module register_suffix_good (
    input  wire        clk,
    input  wire        rst,
    input  wire [15:0] foo_next,
    input  wire        foo_le,
    input  wire        count_inc,
    input  wire        count_clear,
    output reg  [15:0] foo,
    output reg  [7:0]  count
);

  always @(posedge clk) begin
    if (rst) begin
      foo <= 16'd0;
      count <= 8'd0;
    end else begin
      if (foo_le) begin
        foo <= foo_next;
      end
      if (count_clear) begin
        count <= 8'd0;
      end else if (count_inc) begin
        count <= count + 8'd1;
      end
    end
  end

endmodule

// G-045 GOOD: delayed copies use _d, _d2, and _d3.
module delayed_good (
    input  wire clk,
    input  wire rst,
    input  wire data_valid,
    output reg  data_valid_d3
);

  reg data_valid_d;
  reg data_valid_d2;

  always @(posedge clk) begin
    if (rst) begin
      data_valid_d <= 1'b0;
      data_valid_d2 <= 1'b0;
      data_valid_d3 <= 1'b0;
    end else begin
      data_valid_d <= data_valid;
      data_valid_d2 <= data_valid_d;
      data_valid_d3 <= data_valid_d2;
    end
  end

endmodule

// G-046 GOOD: fixed-point signals carry _sMpN or _uMpN suffixes.
module fixed_point_good (
    input  wire signed [14:0] foo_s3p12,
    input  wire        [12:0] bar_u4p9,
    output wire signed [17:0] foo_bar_s6p12
);

  assign foo_bar_s6p12 = foo_s3p12 + $signed({1'b0, bar_u4p9, 3'd0});

endmodule

// G-047 GOOD: suffixes run from inner semantic qualifiers to outer timing
// qualifiers.
module suffix_order_good (
    input  wire               clk,
    input  wire               rst,
    input  wire               foo_valid,
    input  wire        [15:0] packet_len_bytes,
    input  wire signed [14:0] coeff_s3p12,
    input  wire               rst_n,
    input  wire               sync_n_p,
    input  wire               sync_n_n,
    input  wire               dma_req_n,
    output reg                foo_valid_d,
    output wire        [15:0] packet_len_bytes_next,
    output wire signed [14:0] coeff_s3p12_next,
    output reg                rst_n_d,
    output reg                dma_req_n_d,
    output wire               sync_n_check
);

  always @(posedge clk) begin
    if (rst) begin
      foo_valid_d <= 1'b0;
      rst_n_d <= 1'b1;
      dma_req_n_d <= 1'b1;
    end else begin
      foo_valid_d <= foo_valid;
      rst_n_d <= rst_n;
      dma_req_n_d <= dma_req_n;
    end
  end

  assign packet_len_bytes_next = packet_len_bytes + 16'd1;
  assign coeff_s3p12_next = coeff_s3p12;
  assign sync_n_check = sync_n_p ^ sync_n_n;

endmodule
