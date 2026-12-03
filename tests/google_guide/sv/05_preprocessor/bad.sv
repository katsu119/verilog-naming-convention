// ============================================================================
// Google Verilog Style Guide —— 05 预处理指令与 pragma
// BAD examples (violations)
//
// coverage: G-048 G-050 G-051 G-052 G-053 G-054 G-055 G-056 G-057 G-058
// Language: SystemVerilog-2017
// Verdict: fail —— 每个示例都违反了对应该条目
// Expected review findings:
//   G-048 全局 define 散落在普通 RTL 文件中，应为专用全局宏文件
//   G-050 局部宏缺少单下划线前缀（无前缀 / 双下划线），且未 `undef
//   G-051 自行发明字符串化实现，应复用标准 STRINGIFY 宏
//   G-052 手写不一致的 assert 代码，应使用统一 assertion 库宏
//   G-053 使用 translate_off/on、parallel_case、full_case 综合 pragma
//   G-054 用 `ifdef 在 RTL 与行为模型之间切换、并用于关闭特性
//   G-055 把可综合 RTL 放进包含文件
//   G-056 用 `include 拼装模块 / 把 package 文件包含进模块文件
//   G-057 使用 include guard
//   G-058 用 `error 终止编译；另一处静默忽略缺失的支持
// ============================================================================

// ----------------------------------------------------------------------------
// G-048 BAD: 全局 define 散落在普通 RTL 文件里。
// 本文件既是 RTL 又是宏定义处：任何与本文件同处一个编译单元的源文件都会
// 被迫继承这些无名空间的宏，冲突与“谁定义了 WIDTH”的问题无法追溯。
// ----------------------------------------------------------------------------
`define DMA_BURST_MAX 16
`define DMA_TIMEOUT_CYCLES 1024
`define WIDTH 32

module dma_foo_burst_ctrl_bad (
    input  logic        clk,
    input  logic        rst,
    input  logic        start,
    output logic [15:0] burst_cnt
);
  localparam int unsigned BURST_MAX = `DMA_BURST_MAX;
  localparam int unsigned W         = `WIDTH;

  always_ff @(posedge clk) begin
    if (rst) burst_cnt <= 16'd0;
    else if (start) burst_cnt <= burst_cnt + 16'd1;
  end
endmodule

// ----------------------------------------------------------------------------
// G-050 BAD: 局部宏前缀不符合规定。
// 一个完全无前缀（`MAKE_THING），一个用双下划线（`__MAKE_THING2）；
// 二者都无法表明“仅限本文件作用域”，且都没有配对 `undef，宏会泄漏到
// 后续被编译的文件。
// ----------------------------------------------------------------------------
`define MAKE_THING(_x) \
  thing u_thing_##_x (.clk(clk), .i(i_##_x), .o(o_##_x));

`define __MAKE_THING2(_x) \
  thing u_thing2_##_x (.clk(clk), .i(i_##_x), .o(o_##_x));

module dma_foo_things_bad (
    input  logic clk,
    input  logic i_a,
    input  logic i_b,
    output logic o_a,
    output logic o_b
);
  `MAKE_THING(a)
  `__MAKE_THING2(b)
endmodule

// ----------------------------------------------------------------------------
// G-051 BAD: 重复造轮子。
// 应使用标准宏 STRINGIFY（`define STRINGIFY(_x) `"_x`"）；
// 下面的字符串化写法依赖非标准的 token 拼接，多数工具上无法正常工作。
// ----------------------------------------------------------------------------
`define BAD_DISPLAY_VALUE(_x) $display("%s: %p", "_``_x``_", (_x))

module dma_foo_scoreboard_bad (
    input logic [7:0] rd_data
);
  initial `BAD_DISPLAY_VALUE(rd_data);
endmodule

// ----------------------------------------------------------------------------
// G-052 BAD: 手写 assert 代码，且各处实现不一致。
// 一处用 $display、一处用 $error、一处用 $fatal，复位处理与消息格式各不相同，
// 也无法通过 ASSERT_ON 统一关闭。应改用 `ASSERT / `ASSERT_KNOWN /
// `ASSERT_STATIC 库宏。
// ----------------------------------------------------------------------------
module dma_foo_assertions_bad (
    input  logic       clk,
    input  logic       rst,
    input  logic       valid,
    input  logic [7:0] outstanding_credits
);
`ifdef ASSERT_ON
  always_ff @(posedge clk) begin
    if (!rst && outstanding_credits[7]) $display("ERROR credits underflow");
  end

  always_ff @(posedge clk) begin
    if (rst === 1'b0) begin
      if ($isunknown(valid)) $error("valid is X");
    end
  end

  always_comb begin
    if (outstanding_credits > 8'd64) $fatal(2, "quota exceeded");
  end
`endif  // ASSERT_ON
endmodule

// ----------------------------------------------------------------------------
// G-053 BAD: 使用会改变综合语义的 pragma。
// translate_off/translate_on 让仿真看到与综合不同的代码；
// parallel_case/full_case 让不同工具推断出不同逻辑，引发仿真-综合不匹配。
// ----------------------------------------------------------------------------
module dma_foo_decode_bad (
    input  logic [1:0] sel,
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic [7:0] c,
    output logic [7:0] y
);
  always_comb begin
    case (sel)  // synthesis parallel_case full_case
      2'b00:   y = a;
      2'b01:   y = b;
      2'b10:   y = c;
      default: y = 8'h00;
    endcase
  end

// synthesis translate_off
  initial $display("[%m] simulation-only model of dma_foo_decode_bad");
// synthesis translate_on
endmodule

// ----------------------------------------------------------------------------
// G-054 BAD: 用 `ifdef 在 RTL 与行为模型之间切换（反模式），
// 并用 `ifdef 关闭特性。前者造成仿真-综合不一致，后者让覆盖率失真。
// 应改为独立的源单元 / generate-if + 参数。
// ----------------------------------------------------------------------------
module dma_foo_model_switch_bad (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [7:0] y
);
`ifdef USE_BEHAVIORAL_MODEL
  // 行为模型：仿真时替代 RTL。
  assign y = (a + b);
`else
  // 实际 RTL。
  adder u_adder (.a(a), .b(b), .y(y));
`endif  // USE_BEHAVIORAL_MODEL

`ifdef DISABLED
  // 用 `ifdef 禁用代码块（应用删除死代码）。
  always_comb begin
    y = 8'h00;
  end
`endif  // DISABLED
endmodule

// ----------------------------------------------------------------------------
// G-055 BAD: 把可综合 RTL 放进包含文件。
// dma_alu.vh 的内容（可综合模块，不是片段）：
//   module dma_alu (input logic [7:0] a, input logic [7:0] b,
//                   output logic [7:0] y);
//     assign y = a & b;
//   endmodule
// 模块被藏进 .vh 后无法被工具单独识别与复用，也无法被 lint/综合正确枚举。
// ----------------------------------------------------------------------------
`include "dma_alu.vh"

module dma_foo_datapath_bad (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [7:0] y
);
  dma_alu u_alu (.a(a), .b(b), .y(y));
endmodule

// ----------------------------------------------------------------------------
// G-056 BAD: 用 `include 拼装模块 / 让文件“可独立编译”。
// 把 package 源文件直接包含进模块文件，会重复声明 package；
// 用 include 拼装模块更是把编译顺序变成了隐式契约。
// ----------------------------------------------------------------------------
`include "dma_foo_pkg.sv"

module dma_foo_cfg_top_bad (
    input  logic [31:0] cfg_addr
);
  localparam dma_foo_pkg::addr_t BASE = 32'h0;
endmodule

// ----------------------------------------------------------------------------
// G-057 BAD: 使用 include guard。
// 现行 include 规则（每文件只包含一次、顺序正确的 flist）已能避免重复展开，
// guard 只是额外噪声，且把宏带进全局命名空间。
// ----------------------------------------------------------------------------
`ifndef DMA_FOO_REG_SHELL_VH_
`define DMA_FOO_REG_SHELL_VH_

module dma_foo_reg_shell_bad (
    input logic clk,
    input logic rst
);
endmodule

`endif  // DMA_FOO_REG_SHELL_VH_

// ----------------------------------------------------------------------------
// G-058 BAD: 用 `error 终止编译。
// `error 不是 IEEE 1800 标准指令，各工具支持不一致；直接写出的 `error
// 会让未实现预处理的工具（IDE 大纲、代码搜索）解析失败——本文件把它包在
// 宏体内，只是为了让纯语法工具仍能解析这份语料。应改用 `DIE("...")。
// ----------------------------------------------------------------------------
`define _BAD_ABORT(_msg) `error _msg

`ifndef USING_SIMULATOR_A
`ifndef USING_SIMULATOR_B
`_BAD_ABORT("Unknown or unsupported simulator.")
`endif  // USING_SIMULATOR_B
`endif  // USING_SIMULATOR_A

// G-058 BAD: 另一种反模式——静默忽略。缺少支持的环境时什么也不做，
// 编译“成功”但设计并不完整。
`ifdef USING_SIMULATOR_A
`else
  // 静默继续，不报告任何问题。
`endif
