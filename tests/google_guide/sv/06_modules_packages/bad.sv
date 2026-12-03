// ============================================================================
// Google Verilog Style Guide — 06 模块与包（反例）
// Coverage: G-059, G-060, G-061, G-062, G-063, G-064, G-066
// Language: SystemVerilog-2017
// Verdict: BAD — 每个示例故意违反对应条目，语法保持合法。
// Expected review findings:
//   G-059 使用 Verilog-95 列表风格 / ANSI 与非 ANSI 混排 / 右括号未单独成行
//   G-060 顶层模块缺少 _top 后缀；测试模块使用 _tb 而非 _test
//   G-061 instance 名使用 u1 / inst / buf，未以模块名开头
//   G-062 使用位置端口（含单端口模块）
//   G-063 使用位置参数（含单参数模块）
//   G-064 模块递归实例化自身
//   G-066 alpha_pkg 与 beta_pkg 相互依赖，形成环
// ============================================================================

// ---------------------------------------------------------------------------
// G-059 BAD: Verilog-95 风格的端口列表，方向与类型写在模块体内。
// ---------------------------------------------------------------------------
module legacy_header (clk, rst, d, q);

  input  logic       clk;
  input  logic       rst;
  input  logic [7:0] d;
  output logic [7:0] q;

  assign q = d;

endmodule

// ---------------------------------------------------------------------------
// G-059 BAD: 同一文件混用 ANSI 风格，且端口列表右括号没有单独成行。
// ---------------------------------------------------------------------------
module messy_header (input logic clk, input logic rst, input logic [7:0] d,
    output logic [7:0] q);

  assign q = d;

endmodule

// ---------------------------------------------------------------------------
// G-060 BAD: 设计的顶层模块缺少 _top 后缀。
// ---------------------------------------------------------------------------
module snout (
    input  logic       clk,
    output logic [7:0] snout_out
);

  assign snout_out = '0;

endmodule

// ---------------------------------------------------------------------------
// G-060 BAD: 单元测试模块以 _tb 结尾，而不是 _test。
// ---------------------------------------------------------------------------
module dma_controller_tb;

  logic       clk;
  logic [7:0] dma_data;

  dma_controller dma_controller (
      .clk(clk),
      .data_out(dma_data)
  );

endmodule

// ---------------------------------------------------------------------------
// G-061 BAD: instance 名 u1 / inst / u3 没有以被实例化模块名开头。
// ---------------------------------------------------------------------------
module bad_instance_names (
    input  logic       clk,
    input  logic [7:0] encoded,
    output logic [7:0] decoded
);

  logic [7:0] count;

  my_decoder u1 (
      .clk(clk),
      .encoded(encoded),
      .decoded(decoded)
  );

  my_counter inst (
      .clk(clk),
      .enable(1'b1),
      .count(count),
      .overflow()
  );

  cdc_fifo u3 (
      .clk(clk),
      .d(encoded),
      .q()
  );

endmodule

// ---------------------------------------------------------------------------
// G-062 BAD: 使用位置端口连接；即使模块只有一个端口也不允许。
// ---------------------------------------------------------------------------
module bad_positional_ports (
    input  logic       clk,
    input  logic [7:0] encoded,
    output logic [7:0] decoded
);

  my_decoder my_decoder (clk, encoded, decoded);

  single_port_sink single_port_sink (encoded);

endmodule

// ---------------------------------------------------------------------------
// G-063 BAD: 使用位置参数；即使模块只有一个参数也不允许。
// ---------------------------------------------------------------------------
module bad_positional_parameters (
    input  logic       clk,
    input  logic [7:0] data_in,
    output logic [7:0] data_out
);

  cdc_fifo #(8, 4) cdc_fifo_0 (
      .clk(clk),
      .d(data_in),
      .q(data_out)
  );

  my_register #(8) my_register_0 (
      .clk(clk),
      .d(data_in),
      .q()
  );

endmodule

// ---------------------------------------------------------------------------
// G-064 BAD: 模块直接实例化自身，构成递归实例化（语法合法）。
// ---------------------------------------------------------------------------
module recursive_counter (
    input  logic clk,
    input  logic rst,
    output logic done
);

  recursive_counter recursive_counter_0 (
      .clk(clk),
      .rst(rst),
      .done(done)
  );

endmodule

// ---------------------------------------------------------------------------
// G-066 BAD: alpha_pkg 引用 beta_pkg，beta_pkg 又 import alpha_pkg，形成环。
// ---------------------------------------------------------------------------
package alpha_pkg;

  parameter int PageSizeBytes = 16 * beta_pkg::Kibi;

endpackage

package beta_pkg;

  import alpha_pkg::PageSizeBytes;

  parameter int Kibi = 1024;

endpackage

// ---------------------------------------------------------------------------
// 供上述反例实例化的叶模块。
// ---------------------------------------------------------------------------
module my_decoder (
    input  logic       clk,
    input  logic [7:0] encoded,
    output logic [7:0] decoded
);

  assign decoded = encoded;

endmodule

module my_counter #(
    parameter int Width = 8
) (
    input  logic             clk,
    input  logic             enable,
    output logic [Width-1:0] count,
    output logic             overflow
);

  always_ff @(posedge clk) begin
    count <= count + 1'b1;
  end

  assign overflow = &count;

endmodule

module cdc_fifo #(
    parameter int Width = 8,
    parameter int Depth = 4
) (
    input  logic             clk,
    input  logic [Width-1:0] d,
    output logic [Width-1:0] q
);

  assign q = d;

endmodule

module my_register #(
    parameter int Width = 8
) (
    input  logic             clk,
    input  logic [Width-1:0] d,
    output logic [Width-1:0] q
);

  always_ff @(posedge clk) q <= d;

endmodule

module single_port_sink (
    input logic [7:0] data
);

endmodule

module dma_controller (
    input  logic       clk,
    output logic [7:0] data_out
);

  assign data_out = '0;

endmodule
