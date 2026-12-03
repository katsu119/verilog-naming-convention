// Google Verilog Style Guide coverage: G-037 ... G-047
// Language: SystemVerilog
// Verdict: GOOD
// Expected review findings (BAD): none

// G-037 GOOD: module, package, class, instance, function, task, enum type,
// enum values, and constants follow the naming overview table.
package naming_overview_pkg;

  typedef enum logic [1:0] {
    kIdle,
    kBusy,
    kDone
  } state_e;

  localparam int MaxRetries = 4;

endpackage

module naming_overview_child (
    input logic clk,
    input logic rst
);
endmodule

class packet_formatter;
  function new();
  endfunction
endclass

module naming_overview_good (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] payload_data,
    output logic [7:0] result_data
);

  naming_overview_pkg::state_e state;
  logic [7:0] checksum;

  function automatic logic [7:0] compute_checksum(input logic [7:0] data);
    return data ^ 8'h5a;
  endfunction

  task automatic drive_bus(output logic [7:0] value);
    value = 8'h00;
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
    input  logic       clk,
    input  logic       rst,
    input  logic       enable_foo,
    input  logic       foo_enable,
    output logic       irq_enable
);

  parameter bit EnableBar = 1'b0;
  parameter bit EnableBaz = 1'b1;

  logic enable_bus;

  assign enable_bus = enable_foo & foo_enable;
  assign irq_enable = EnableBar | EnableBaz | enable_bus;

endmodule

// G-039 GOOD: the parent signal keeps the same name as the child port.
module hierarchy_child_good (
    input logic        clk,
    input logic        rst,
    input logic [7:0]  write_byte_address,
    input logic [31:0] write_data
);
endmodule

module hierarchy_parent_good (
    input logic        clk,
    input logic        rst,
    input logic [7:0]  write_byte_address,
    input logic [31:0] write_data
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
    input  logic       foo_clk,
    input  logic       foo_arst,
    input  logic       bar_clk,
    input  logic       bar_arst,
    input  logic [7:0] foo_payload_data,
    input  logic       foo_payload_valid,
    output logic       foo_payload_ready,
    output logic [7:0] bar_payload_data,
    output logic       bar_payload_valid,
    input  logic       bar_payload_ready
);

  logic foo_transfer;
  logic bar_transfer;

  assign foo_transfer = foo_payload_valid && foo_payload_ready;
  assign bar_transfer = bar_payload_valid && bar_payload_ready;

endmodule

// G-041 GOOD: pipeline variables are grouped by stage prefix.
module pipeline_good (
    input  logic        clk,
    input  logic        rst,
    input  logic [7:0]  in_x,
    input  logic [7:0]  in_y,
    input  logic        in_valid,
    output logic [15:0] out_product
);

  logic [7:0]  p1_x;
  logic [7:0]  p1_y;
  logic        p1_valid;
  logic [15:0] p2_product;
  logic        p2_valid;
  logic [15:0] p3_accumulator;
  logic        p3_valid;

  always_ff @(posedge clk) begin
    if (rst) begin
      p1_x <= '0;
      p1_y <= '0;
      p1_valid <= 1'b0;
    end else begin
      p1_x <= in_x;
      p1_y <= in_y;
      p1_valid <= in_valid;
    end
  end

  always_ff @(posedge clk) begin
    if (rst) begin
      p2_product <= '0;
      p2_valid <= 1'b0;
    end else begin
      p2_product <= p1_x * p1_y;
      p2_valid <= p1_valid;
    end
  end

  always_ff @(posedge clk) begin
    if (rst) begin
      p3_accumulator <= '0;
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
    input  logic clk,
    input  logic arst_n,
    input  logic chip_select_n,
    input  logic fifo_empty_n,
    output logic irq_n
);

  logic data_valid_n;

  assign data_valid_n = chip_select_n & fifo_empty_n;
  assign irq_n = ~data_valid_n;

endmodule

// G-043 GOOD: differential pairs use matching _p and _n suffixes.
module differential_good (
    input  logic       clk_p,
    input  logic       clk_n,
    input  logic [7:0] data_p,
    input  logic [7:0] data_n,
    output logic       tx_p,
    output logic       tx_n
);

  assign tx_p = data_p[0] ^ clk_p;
  assign tx_n = data_n[0] ^ clk_n;

endmodule

// G-044 GOOD: _next is the register D input and _le is the load enable.
module register_suffix_good (
    input  logic        clk,
    input  logic        rst,
    input  logic [15:0] foo_next,
    input  logic        foo_le,
    input  logic        count_inc,
    input  logic        count_clear,
    output logic [15:0] foo,
    output logic [7:0]  count
);

  always_ff @(posedge clk) begin
    if (rst) begin
      foo <= '0;
      count <= '0;
    end else begin
      if (foo_le) begin
        foo <= foo_next;
      end
      if (count_clear) begin
        count <= '0;
      end else if (count_inc) begin
        count <= count + 8'd1;
      end
    end
  end

endmodule

// G-045 GOOD: delayed copies use _d, _d2, and _d3.
module delayed_good (
    input  logic clk,
    input  logic rst,
    input  logic data_valid,
    output logic data_valid_d3
);

  logic data_valid_d;
  logic data_valid_d2;

  always_ff @(posedge clk) begin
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
    input  logic signed [14:0] foo_s3p12,
    input  logic        [12:0] bar_u4p9,
    output logic signed [17:0] foo_bar_s6p12
);

  assign foo_bar_s6p12 = foo_s3p12 + signed'({1'b0, bar_u4p9, 3'd0});

endmodule

// G-047 GOOD: suffixes run from inner semantic qualifiers to outer timing
// qualifiers.
module suffix_order_good (
    input  logic               clk,
    input  logic               rst,
    input  logic               foo_valid,
    input  logic        [15:0] packet_len_bytes,
    input  logic signed [14:0] coeff_s3p12,
    input  logic               rst_n,
    input  logic               sync_n_p,
    input  logic               sync_n_n,
    input  logic               dma_req_n,
    output logic               foo_valid_d,
    output logic        [15:0] packet_len_bytes_next,
    output logic signed [14:0] coeff_s3p12_next,
    output logic               rst_n_d,
    output logic               dma_req_n_d,
    output logic               sync_n_check
);

  always_ff @(posedge clk) begin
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
