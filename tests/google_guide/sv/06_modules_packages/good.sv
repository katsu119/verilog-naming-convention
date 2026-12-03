// ============================================================================
// Google Verilog Style Guide — 06 模块与包（正例）
// Coverage: G-059, G-060, G-061, G-062, G-063, G-064, G-066
// Language: SystemVerilog-2017
// Verdict: GOOD — 所有示例均符合 Google Verilog Style Guide。
// Expected review findings: none
// ============================================================================

// ---------------------------------------------------------------------------
// G-059 GOOD: 模块头使用 Verilog-2001 的 ANSI 完整端口声明风格；每个端口
//             单独一行，参数列表与端口列表的右括号单独成行并位于第 0 列。
// ---------------------------------------------------------------------------
module packet_router #(
    parameter int Width = 8,
    parameter int Depth = 4
) (
    input  logic             clk,
    input  logic             rst,
    input  logic [Width-1:0] data_in,
    input  logic             valid_in,
    output logic [Width-1:0] data_out,
    output logic             valid_out
);

  assign data_out  = valid_in ? data_in : '0;
  assign valid_out = valid_in;

endmodule

// ---------------------------------------------------------------------------
// G-060 GOOD: 设计的顶层模块使用 [design]_top 命名；单元测试模块名以
//             _test 结尾。
// ---------------------------------------------------------------------------
module snout_top (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] snout_in,
    output logic [7:0] snout_out
);

  packet_router packet_router (
      .clk(clk),
      .rst(rst),
      .data_in(snout_in),
      .valid_in(1'b1),
      .data_out(snout_out),
      .valid_out()
  );

endmodule

module dma_controller_test;

  logic       clk;
  logic       rst;
  logic [7:0] dma_data;

  dma_controller dma_controller (
      .clk(clk),
      .rst(rst),
      .data_out(dma_data)
  );

endmodule

// ---------------------------------------------------------------------------
// G-061 GOOD: 所有 instance 名都以被实例化的模块名开头。
// ---------------------------------------------------------------------------
module instance_naming_example (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] encoded,
    output logic [7:0] decoded
);

  logic [7:0] count0;
  logic [7:0] count1;

  my_decoder my_decoder (
      .clk(clk),
      .rst(rst),
      .encoded(encoded),
      .decoded(decoded)
  );

  my_counter my_counter0 (
      .clk(clk),
      .rst(rst),
      .enable(1'b1),
      .count(count0),
      .overflow()
  );

  my_counter my_counter1 (
      .clk(clk),
      .rst(rst),
      .enable(count0[0]),
      .count(count1),
      .overflow()
  );

endmodule

// ---------------------------------------------------------------------------
// G-062 GOOD: 全部 instantiation 使用命名端口；未使用的输出显式留空。
// ---------------------------------------------------------------------------
module named_port_example (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] encoded,
    output logic [7:0] decoded,
    output logic [7:0] count_out
);

  my_decoder my_decoder (
      .clk(clk),
      .rst(rst),
      .encoded(encoded),
      .decoded(decoded)
  );

  my_counter my_counter0 (
      .clk(clk),
      .rst(rst),
      .enable(1'b1),
      .count(count_out),
      .overflow()
  );

endmodule

// ---------------------------------------------------------------------------
// G-063 GOOD: 参数化 instantiation 使用命名参数。
// ---------------------------------------------------------------------------
module named_parameter_example (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] data_in,
    output logic [7:0] data_out
);

  cdc_fifo #(
      .Width(8),
      .Depth(4)
  ) cdc_fifo_0 (
      .clk(clk),
      .rst(rst),
      .d(data_in),
      .q(data_out)
  );

endmodule

// ---------------------------------------------------------------------------
// G-064 GOOD: 层次结构由不同模块组合而成，模块不实例化自身。
// ---------------------------------------------------------------------------
module tree_adder (
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic [7:0] c,
    input  logic [7:0] d,
    output logic [7:0] sum
);

  logic [7:0] sum_low;
  logic [7:0] sum_high;

  adder adder_low (
      .a(a),
      .b(b),
      .sum(sum_low)
  );

  adder adder_high (
      .a(c),
      .b(d),
      .sum(sum_high)
  );

  adder adder_final (
      .a(sum_low),
      .b(sum_high),
      .sum(sum)
  );

endmodule

// ---------------------------------------------------------------------------
// G-066 GOOD: 包依赖是单向的；base_pkg 不依赖其使用者 storage_pkg。
// ---------------------------------------------------------------------------
package base_pkg;

  parameter int Kibi = 1024;

endpackage

package storage_pkg;

  import base_pkg::Kibi;

  parameter int PageSizeBytes = 16 * Kibi;

endpackage

// ---------------------------------------------------------------------------
// 供上述示例实例化的叶模块。
// ---------------------------------------------------------------------------
module my_decoder (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] encoded,
    output logic [7:0] decoded
);

  assign decoded = encoded;

endmodule

module my_counter #(
    parameter int Width = 8
) (
    input  logic             clk,
    input  logic             rst,
    input  logic             enable,
    output logic [Width-1:0] count,
    output logic             overflow
);

  always_ff @(posedge clk) begin
    if (rst) begin
      count <= '0;
    end else if (enable) begin
      count <= count + 1'b1;
    end
  end

  assign overflow = &count;

endmodule

module cdc_fifo #(
    parameter int Width = 8,
    parameter int Depth = 4
) (
    input  logic             clk,
    input  logic             rst,
    input  logic [Width-1:0] d,
    output logic [Width-1:0] q
);

  assign q = d;

endmodule

module adder (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [7:0] sum
);

  assign sum = a + b;

endmodule

module dma_controller (
    input  logic       clk,
    input  logic       rst,
    output logic [7:0] data_out
);

  assign data_out = '0;

endmodule
