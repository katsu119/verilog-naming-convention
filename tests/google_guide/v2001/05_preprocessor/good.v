// ============================================================================
// Google Verilog Style Guide —— 05 预处理指令与 pragma
// GOOD examples (compliant)
//
// coverage: G-048 G-050 G-051 G-052 G-053 G-054 G-055 G-056 G-057 G-058
// Language: Verilog-2001 (IEEE 1364-2001)
// Verdict: pass —— 所有示例均符合风格指南
// Expected review findings: none
//
// N/A（本语言无法表达，见文末各条目的 N/A 说明）：
//   G-052 assertion 宏 —— Verilog-2001 无并发断言/assert property
//   G-056 把文件包含进 package —— Verilog-2001 无 package
//   G-051 的 BOUNDED_LOOKUP / X_OF_TYPE —— 依赖 $clog2/$bits/类型转换
//
// 说明：为了让语料单文件自洽，本文件把“全局宏文件 global_defs.vh”的内容
//       以注释形式列出。实际工程中这些宏位于 global_defs.vh，由 flist 放在
//       编译列表最前，对所有编译单元可见；它们绝不被 `include。
// ============================================================================

// ----------------------------------------------------------------------------
// G-048 GOOD: 全局 define 只出现在专用全局宏文件里。
// 全局宏文件只包含全局 define，不含任何 RTL 或 include 指令。
//
//   // ---- global_defs.vh（全项目唯一的全局宏文件）----
//   `define DMA_FOO__BURST_MAX          16
//   `define DMA_FOO__FIFO_DEPTH         64
//   `define PCIE_CFG__TIMEOUT_CYCLES    1024
//   // ---- 文件结束：没有任何模块或 `include ----
//
// 本文件是普通 RTL 文件：它只消费全局宏，不定义任何全局宏。
// ----------------------------------------------------------------------------
module dma_foo_burst_ctrl (
    input  wire         clk,
    input  wire         rst,
    input  wire         start,
    output reg  [15:0]  burst_cnt
);
  localparam BURST_MAX  = `DMA_FOO__BURST_MAX;
  localparam FIFO_DEPTH = `DMA_FOO__FIFO_DEPTH;

  always @(posedge clk) begin
    if (rst) begin
      burst_cnt <= 16'd0;
    end else if (start && (burst_cnt != BURST_MAX[15:0])) begin
      burst_cnt <= burst_cnt + 16'd1;
    end
  end
endmodule

// ----------------------------------------------------------------------------
// G-050 GOOD: 局部宏以单个下划线开头，使用后立即 `undef。
// 宏定义与 `undef 之间不 `include 任何文件，确保宏不会泄漏。
// ----------------------------------------------------------------------------
`define _DMA_FOO__DECL_THING(_x) \
  dma_thing u_thing_##_x (.clk(clk), .i(i_##_x), .o(o_##_x));

module dma_foo_things (
    input  wire clk,
    input  wire i_a,
    input  wire i_b,
    input  wire i_c,
    output wire o_a,
    output wire o_b,
    output wire o_c
);
  `_DMA_FOO__DECL_THING(a)
  `_DMA_FOO__DECL_THING(b)
  `_DMA_FOO__DECL_THING(c)
endmodule

`undef _DMA_FOO__DECL_THING

// ----------------------------------------------------------------------------
// G-051 GOOD: 复用标准 STRINGIFY 宏，不自行发明替代实现。
// 标准宏由全局宏文件提供；此处就地给出 STRINGIFY 的参考实现，
// 只为让本文件可单独阅读。
// （BOUNDED_LOOKUP / X_OF_TYPE 依赖 SystemVerilog 的 $clog2/$bits 与类型转换，
//   在 Verilog-2001 中 N/A。）
// ----------------------------------------------------------------------------
`define STRINGIFY(_x) `"_x`"

module dma_foo_scoreboard (
    input wire [7:0] rd_data
);
  initial $display("[%m] probing %s: %b", `STRINGIFY(rd_data), rd_data);
endmodule

// ----------------------------------------------------------------------------
// G-052 N/A: Verilog-2001 没有 assert property / 并发断言，
// 也没有统一 assertion 库可复用，故 05_preprocessor 的该条目在此语言中不适用。
// ----------------------------------------------------------------------------

// ----------------------------------------------------------------------------
// G-053 GOOD: 不使用 translate_off/translate_on、synthesis_off/on、
// parallel_case、full_case、read_comments_as_hdl 等综合 pragma。
// case 的完整性与并行性由 RTL 本身表达（写全分支 + default）。
// ----------------------------------------------------------------------------
module dma_foo_decode (
    input  wire [1:0] sel,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [7:0] c,
    output reg  [7:0] y
);
  always @* begin
    case (sel)
      2'b00:   y = a;
      2'b01:   y = b;
      2'b10:   y = c;
      default: y = 8'h00;
    endcase
  end

`ifdef SIMULATION
  // 仿真附加信息：增量添加，不替换任何 RTL 行为。
  always @(posedge sel[0]) $display("[%m] sel changed to %b", sel);
`endif  // SIMULATION
endmodule

// ----------------------------------------------------------------------------
// G-054 GOOD: `ifdef 仅用于文档规定的场景——增量添加调试/断言/形式化代码。
// 特性选择使用参数与 generate-if，而不是 `ifdef。
// ----------------------------------------------------------------------------
module dma_foo_perf #(
    parameter EN_PERF_COUNTERS = 1'b0
) (
    input  wire        clk,
    input  wire        rst,
    input  wire        req_valid,
    output wire [31:0] req_count
);
  generate
    if (EN_PERF_COUNTERS) begin : gen_perf_counters
      reg [31:0] count_q;
      always @(posedge clk) begin
        if (rst) count_q <= 32'd0;
        else if (req_valid) count_q <= count_q + 32'd1;
      end
      assign req_count = count_q;
    end else begin : gen_no_perf_counters
      assign req_count = 32'd0;
    end
  endgenerate

`ifdef SIMULATION
  // 允许场景：仅为调试增加日志语句（增量，绝不替换 RTL）。
  always @(posedge clk) begin
    if (req_valid) $display("[%t] %m: req_valid", $time);
  end
`endif  // SIMULATION

`ifdef ASSERT_ON
  // 允许场景：仅增加断言专用的建模代码（Verilog-2001 中为仿真检查）。
  always @(posedge clk) begin
    if (!rst && (req_count == 32'hffff_ffff)) $display("ASSERTION VIOLATED: no_count_overflow");
  end
`endif  // ASSERT_ON
endmodule

// ----------------------------------------------------------------------------
// G-055 GOOD: 包含文件（.vh）只存放代码片段，绝不放可综合 RTL。
// dma_foo_generated_ports.vh 的内容形如：
//   input  wire [31:0] cfg_addr,
//   input  wire [31:0] cfg_wdata,
//   output wire [31:0] cfg_rdata
// ----------------------------------------------------------------------------
module dma_foo_reg_shell (
    input wire clk,
    input wire rst,
    `include "dma_foo_generated_ports.vh"
);
endmodule

// ----------------------------------------------------------------------------
// G-056 GOOD: `include 只用于包含不可包装的代码片段。
// （把文件包含进 package 在本语言中 N/A —— Verilog-2001 没有 package。）
// 绝不用 `include 拼装模块，也不用它让文件“可独立编译”（那是 flist 的职责）。
// ----------------------------------------------------------------------------
module dma_foo_cfg_shell (
    `include "dma_foo_generated_ports.vh"  // 好：不可包装的端口片段
);
endmodule

// ----------------------------------------------------------------------------
// G-057 GOOD: 不使用 include guard。
// dma_foo_generated_ports.vh 内部不含 `ifndef/`define/`endif 结构；
// 重复展开由顺序正确的 flist 与“每文件只包含一次”的规则避免。
// ----------------------------------------------------------------------------

// ----------------------------------------------------------------------------
// G-058 GOOD: 用（未定义的）`DIE() 宏终止编译，并以字符串给出原因。
// `DIE 不依赖任何宏文件；缺少预处理能力的工具仍能解析整个源文件。
// ----------------------------------------------------------------------------
`ifndef USING_SIMULATOR_A
`ifndef USING_SIMULATOR_B
`DIE("Unknown or unsupported simulator.")
`endif  // USING_SIMULATOR_B
`endif  // USING_SIMULATOR_A

module dma_foo_sim_hooks (
    input wire clk
);
endmodule
