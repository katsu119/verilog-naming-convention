// ============================================================================
// Google Verilog Style Guide — 06 模块与包（正例）
// Coverage: G-059, G-060, G-061, G-062, G-063, G-064, G-066(N/A)
// Language: Verilog-2001
// Verdict: GOOD — 所有示例均符合 Google Verilog Style Guide。
// Expected review findings: none
// Note: G-066 的包依赖在 Verilog-2001 中无法表达，标记为 N/A。
// ============================================================================

// ---------------------------------------------------------------------------
// G-059 GOOD: 模块头使用 Verilog-2001 的 ANSI 完整端口声明风格；每个端口
//             单独一行，参数列表与端口列表的右括号单独成行并位于第 0 列。
// ---------------------------------------------------------------------------
module packet_router #(
    parameter integer Width = 8,
    parameter integer Depth = 4
) (
    input  wire             clk,
    input  wire             rst,
    input  wire [Width-1:0] data_in,
    input  wire             valid_in,
    output wire [Width-1:0] data_out,
    output wire             valid_out
);

  assign data_out  = valid_in ? data_in : {Width{1'b0}};
  assign valid_out = valid_in;

endmodule

// ---------------------------------------------------------------------------
// G-060 GOOD: 设计的顶层模块使用 [design]_top 命名；单元测试模块名以
//             _test 结尾。
// ---------------------------------------------------------------------------
module snout_top (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] snout_in,
    output wire [7:0] snout_out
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

  reg  [7:0] dma_data;
  reg        clk;
  reg        rst;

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
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] encoded,
    output wire [7:0] decoded
);

  wire [7:0] count0;
  wire [7:0] count1;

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
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] encoded,
    output wire [7:0] decoded,
    output wire [7:0] count_out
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
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] data_in,
    output wire [7:0] data_out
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
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [7:0] c,
    input  wire [7:0] d,
    output wire [7:0] sum
);

  wire [7:0] sum_low;
  wire [7:0] sum_high;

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
// G-066 N/A: Verilog-2001 没有包机制，无法表达包之间的依赖关系。
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// 供上述示例实例化的叶模块。
// ---------------------------------------------------------------------------
module my_decoder (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] encoded,
    output wire [7:0] decoded
);

  assign decoded = encoded;

endmodule

module my_counter #(
    parameter integer Width = 8
) (
    input  wire             clk,
    input  wire             rst,
    input  wire             enable,
    output reg  [Width-1:0] count,
    output wire             overflow
);

  always @(posedge clk) begin
    if (rst) begin
      count <= {Width{1'b0}};
    end else if (enable) begin
      count <= count + 1'b1;
    end
  end

  assign overflow = &count;

endmodule

module cdc_fifo #(
    parameter integer Width = 8,
    parameter integer Depth = 4
) (
    input  wire             clk,
    input  wire             rst,
    input  wire [Width-1:0] d,
    output wire [Width-1:0] q
);

  assign q = d;

endmodule

module adder (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [7:0] sum
);

  assign sum = a + b;

endmodule

module dma_controller (
    input  wire       clk,
    input  wire       rst,
    output reg  [7:0] data_out
);

  always @(posedge clk) begin
    if (rst) begin
      data_out <= 8'd0;
    end
  end

endmodule
