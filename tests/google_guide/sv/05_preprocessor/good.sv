// ============================================================================
// Google Verilog Style Guide —— 05 预处理指令与 pragma
// GOOD examples (compliant)
//
// coverage: G-048 G-050 G-051 G-052 G-053 G-054 G-055 G-056 G-057 G-058
// Language: SystemVerilog-2017
// Verdict: pass —— 所有示例均符合风格指南
// Expected review findings: none
//
// 说明：为了让语料单文件自洽，本文件把“全局宏文件 global_defs.svh”的内容
//       以注释形式列出。实际工程中这些宏位于 global_defs.svh，由 flist 放在
//       编译列表最前，对所有编译单元可见；它们绝不被 `include。
// ============================================================================

// ----------------------------------------------------------------------------
// G-048 GOOD: 全局 define 只出现在专用全局宏文件里。
// 全局宏文件只包含全局 define，不含任何 RTL、package 或 include 指令。
//
//   // ---- global_defs.svh（全项目唯一的全局宏文件）----
//   `define DMA_FOO__BURST_MAX          16
//   `define DMA_FOO__FIFO_DEPTH         64
//   `define PCIE_CFG__TIMEOUT_CYCLES    1024
//   // ---- 文件结束：没有任何模块、package 或 `include ----
//
// 本文件是普通 RTL 文件：它只消费全局宏，不定义任何全局宏。
// 全局宏名带有“命名空间前缀 + 双下划线”，因此不会与其它块的宏冲突。
// ----------------------------------------------------------------------------
module dma_foo_burst_ctrl (
    input  logic         clk,
    input  logic         rst,
    input  logic         start,
    output logic [15:0]  burst_cnt
);
  localparam int unsigned BURST_MAX  = `DMA_FOO__BURST_MAX;
  localparam int unsigned FIFO_DEPTH = `DMA_FOO__FIFO_DEPTH;

  always_ff @(posedge clk) begin
    if (rst) begin
      burst_cnt <= 16'd0;
    end else if (start && (burst_cnt != BURST_MAX[15:0])) begin
      burst_cnt <= burst_cnt + 16'd1;
    end
  end

  // FIFO_DEPTH 只在本模块内使用，派生参数不污染全局宏命名空间。
  localparam int unsigned FIFO_AW = $clog2(FIFO_DEPTH);
endmodule

// ----------------------------------------------------------------------------
// G-050 GOOD: 局部宏以单个下划线开头，使用后立即 `undef。
// 单下划线前缀表明“仅供本文件作用域使用”，`undef 避免污染全局宏命名空间。
// 宏定义与 `undef 之间不 `include 任何文件，确保宏不会泄漏。
// ----------------------------------------------------------------------------
`define _DMA_FOO__DECL_THING(_x) \
  dma_thing u_thing_##_x (.clk(clk), .i(i_##_x), .o(o_##_x));

module dma_foo_things (
    input  logic clk,
    input  logic i_a,
    input  logic i_b,
    input  logic i_c,
    output logic o_a,
    output logic o_b,
    output logic o_c
);
  `_DMA_FOO__DECL_THING(a)
  `_DMA_FOO__DECL_THING(b)
  `_DMA_FOO__DECL_THING(c)
endmodule

`undef _DMA_FOO__DECL_THING

// ----------------------------------------------------------------------------
// G-051 GOOD: 复用标准宏（STRINGIFY / BOUNDED_LOOKUP / X_OF_TYPE），
// 不自行发明替代实现。标准宏由全局宏文件提供；此处就地给出 STRINGIFY 的
// 参考实现，只为让本文件可单独阅读。
// ----------------------------------------------------------------------------
`define STRINGIFY(_x) `"_x`"

module dma_foo_scoreboard (
    input  logic [7:0] rd_data,
    input  logic [3:0] rd_idx
);
  logic [7:0] table [16];

  // 调试打印用标准 STRINGIFY 宏把表达式名转成字符串。
  initial $display("[%m] probing %s: %p", `STRINGIFY(rd_data), rd_data);

  // 数组变小时使用标准 BOUNDED_LOOKUP 宏，越界索引安全地返回 '0。
  logic [7:0] rd_data_bounded;
  assign rd_data_bounded = `BOUNDED_LOOKUP(table, rd_idx);
endmodule

// ----------------------------------------------------------------------------
// G-052 GOOD: 使用统一的 assertion 库宏，禁止手写 assert 代码。
// 库宏（由全局宏文件提供）统一处理断言开关、采样时钟与复位禁用。
// ----------------------------------------------------------------------------
module dma_foo_assertions (
    input  logic       clk,
    input  logic       rst,
    input  logic       credit,
    input  logic       valid,
    input  logic [7:0] outstanding_credits
);
`ifdef ASSERT_ON
  // 并发断言：性质从未被违反。
  `ASSERT(credits_never_negative, outstanding_credits[7] == 1'b0, clk, rst)

  // 并发断言：非复位时表达式必须为已知值。
  `ASSERT_KNOWN(valid_is_known, valid, clk, rst)

  // 静态断言：精化阶段校验（此处用一个常量性质说明用法）。
  `ASSERT_STATIC(credits_quota_sane, 8'd8 > 8'd0)
`endif  // ASSERT_ON
endmodule

// ----------------------------------------------------------------------------
// G-053 GOOD: 不使用 translate_off/translate_on、synthesis_off/on、
// parallel_case、full_case、read_comments_as_hdl 等综合 pragma。
// case 的完整性与并行性由 RTL 本身表达（写全分支 + default + unique），
// 仿真专用代码用 `ifdef SIMULATION 增量添加，绝不靠 pragma 改变语义。
// ----------------------------------------------------------------------------
module dma_foo_decode (
    input  logic [1:0] sel,
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic [7:0] c,
    output logic [7:0] y
);
  always_comb begin
    unique case (sel)
      2'b00:   y = a;
      2'b01:   y = b;
      2'b10:   y = c;
      default: y = 8'h00;
    endcase
  end

`ifdef SIMULATION
  // 仿真附加信息：增量添加，不替换任何 RTL 行为。
  always_ff @(posedge sel[0]) $display("[%m] sel changed to %b", sel);
`endif  // SIMULATION
endmodule

// ----------------------------------------------------------------------------
// G-054 GOOD: `ifdef 仅用于文档规定的场景——增量添加调试/断言/形式化代码。
// 特性选择使用参数与 generate-if，而不是 `ifdef；RTL 与行为模型之间
// 绝不通过 `ifdef 切换。
// ----------------------------------------------------------------------------
module dma_foo_perf #(
    parameter bit EN_PERF_COUNTERS = 1'b0
) (
    input  logic        clk,
    input  logic        rst,
    input  logic        req_valid,
    output logic [31:0] req_count
);
  // 特性开关：参数 + generate-if。
  if (EN_PERF_COUNTERS) begin : gen_perf_counters
    always_ff @(posedge clk) begin
      if (rst) req_count <= 32'd0;
      else if (req_valid) req_count <= req_count + 32'd1;
    end
  end else begin : gen_no_perf_counters
    assign req_count = 32'd0;
  end

`ifdef SIMULATION
  // 允许场景：仅为调试增加日志语句（增量，绝不替换 RTL）。
  always_ff @(posedge clk) begin
    if (req_valid) $display("[%t] %m: req_valid", $time);
  end
`endif  // SIMULATION

`ifdef ASSERT_ON
  // 允许场景：仅增加断言专用的建模代码。
  `ASSERT(no_count_overflow, req_count != 32'hffff_ffff, clk, rst)
`endif  // ASSERT_ON
endmodule

// ----------------------------------------------------------------------------
// G-055 GOOD: 包含文件（.svh）只存放代码片段，绝不放可综合 RTL。
// 下面是“无法包装进独立模块/package”的端口片段。
// dma_foo_generated_ports.svh 的内容形如：
//   input  logic [31:0] cfg_addr,
//   input  logic [31:0] cfg_wdata,
//   output logic [31:0] cfg_rdata
// ----------------------------------------------------------------------------
module dma_foo_reg_shell (
    input logic clk,
    input logic rst,
    `include "dma_foo_generated_ports.svh"
);
endmodule

// ----------------------------------------------------------------------------
// G-056 GOOD: `include 只用于两种情况——
//   (1) 把文件包含进 Verilog package（每个文件只进一个 package）；
//   (2) 包含不可包装的代码片段。
// 绝不用 `include 拼装模块，也不用它让文件“可独立编译”（那是 flist 的职责）。
// ----------------------------------------------------------------------------
package dma_foo_pkg;
  // 好：把大型 package 拆成更小的文件后包含进来。
  `include "dma_foo_functions.svh"
endpackage

module dma_foo_cfg_shell (
    `include "dma_foo_generated_ports.svh"  // 好：不可包装的端口片段
);
endmodule

// ----------------------------------------------------------------------------
// G-057 GOOD: 不使用 include guard。
// dma_foo_generated_ports.svh 内部不含 `ifndef/`define/`endif 结构；
// 重复展开由顺序正确的 flist 与“每文件只包含一次”的规则避免。
// ----------------------------------------------------------------------------

// ----------------------------------------------------------------------------
// G-058 GOOD: 用（未定义的）`DIE() 宏终止编译，并以字符串给出原因。
// `DIE 不依赖任何宏文件；缺少预处理能力的工具（IDE 大纲、代码搜索）
// 仍能解析整个源文件。
// ----------------------------------------------------------------------------
`ifndef USING_SIMULATOR_A
`ifndef USING_SIMULATOR_B
`DIE("Unknown or unsupported simulator.")
`endif  // USING_SIMULATOR_B
`endif  // USING_SIMULATOR_A

module dma_foo_sim_hooks (
    input logic clk
);
endmodule
