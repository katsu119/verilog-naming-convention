// ============================================================================
// Google Verilog Style Guide 正反例汇总（Verible lint 测试文件）
//
// 约定：
//   GOOD: 符合 Google 规范，不应产生诊断
//   BAD : 故意违反规范，应产生诊断
//
// 本文件把多个设计元素汇总在一起，包名与文件名不一致，
// 因此对文件级规则 package-filename 做整文件豁免。
// 其余文件级规则（module-filename / one-module-per-file / posix-eof）
// 由 verible-testdata/lint/ 下的官方测试样例覆盖。
//
// 运行：
//   ./verible/verible-verilog-lint --ruleset=none \
//       --rules_config=.rules.verible_lint examples/google_style_examples.sv
//
// 自动校验：
//   ./examples/run_examples.sh
// ============================================================================

// verilog_lint: waive-start package-filename

// ---------------------------------------------------------------------------
// 宏命名（Style: defines）
// ---------------------------------------------------------------------------
`define GOOD_MACRO 1
`define bad_macro 2  // BAD: 宏名应为 ALL_CAPS [macro-name-style]

// ---------------------------------------------------------------------------
// 包：类型、常量、约束
// ---------------------------------------------------------------------------
package google_style_examples_pkg;

  // GOOD: lower_snake_case + _t 后缀
  typedef enum logic [1:0] {
    kIdle,
    kRun
  } good_state_t;

  // BAD: 枚举类型名不是 lower_snake_case_t/_e
  typedef enum logic [1:0] {
    kStop,
    kGo
  } badEnum;

  // BAD: 匿名枚举没有使用 typedef
  enum logic { kA, kB } anonymous_state;

  // GOOD: lower_snake_case + _t 后缀
  typedef struct packed {
    logic [7:0] data;
    logic       valid;
  } good_payload_t;

  // BAD: struct 类型名缺少 _t 后缀
  typedef struct packed {
    logic [7:0] data;
  } bad_struct;

  // BAD: 匿名 struct 没有使用 typedef
  struct packed {
    logic [7:0] data;
  } anonymous_payload;

  // GOOD: UpperCamelCase；允许用下划线分隔数值
  parameter int GoodParameter = 8;
  localparam int IndexedThing_5_12 = 12;

  // BAD: 参数名不是 UpperCamelCase
  parameter int bad_parameter = 4;

  // BAD: 参数没有显式存储类型
  parameter NoTypeParameter = 1;

  // BAD: 反向命名，应使用 EnableXxx
  parameter bit DisableFeature = 1;

  // GOOD: 正向命名
  parameter bit EnableFeature = 1;

  // GOOD: 类型参数使用 lower_snake_case_t
  parameter type good_type_t = logic [7:0];

  // BAD: 类型参数缺少 _t 后缀
  parameter type bad_type = logic [7:0];

  // GOOD: 约束名以 _c 结尾
  class good_class;
    rand int value;
    constraint good_constraint_c { value inside {[0:15]}; }
  endclass

  // BAD: 约束名缺少 _c 后缀
  class bad_class;
    rand int value;
    constraint bad_constraint { value inside {[0:15]}; }
  endclass

endpackage

// ---------------------------------------------------------------------------
// 接口命名（Style: naming-overview / interface-conventions）
// ---------------------------------------------------------------------------
// GOOD: lower_snake_case + _if
interface good_if;
  logic       valid;
  logic       ready;
  logic [7:0] data;

  modport source(output valid, data, input ready);
  modport sink(input valid, data, output ready);
endinterface

// BAD: 接口名缺少 _if 后缀
interface bad_interface;
  logic valid;
  logic ready;
endinterface

// ---------------------------------------------------------------------------
// 模块：信号、generate、结构
// ---------------------------------------------------------------------------
// 模块名与文件名 google_style_examples 一致，满足 module-filename。
module google_style_examples (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] data_i,
    output logic       valid_o
);
  import google_style_examples_pkg::*;

  // GOOD: lower_snake_case
  logic       good_signal;
  logic [7:0] good_data;

  // BAD: 信号名不是 lower_snake_case
  logic BadSignal;

  // BAD: 连续空语句
  ;;

  // GOOD: generate 块有 label，且以 gen_ 开头
  if (1) begin : gen_good
    logic generated_signal;
  end

  // GOOD: genvar 内联在 for 中
  for (genvar j = 0; j < 2; j++) begin : gen_inline
    logic inline_signal;
  end

  // BAD: generate 块缺少 label
  if (1) begin
    logic unlabeled_signal;
  end

  // BAD: generate label 没有以 gen_ 开头
  if (1) begin : bad_label
    logic bad_label_signal;
  end

  // BAD: 模块级悬空的 begin-end
  begin
    logic floating_signal;
  end

  // BAD: 旧式 generate region，且 region 内直接使用 begin
  generate
    if (1) begin : gen_legacy
      logic legacy_signal;
    end
    begin : gen_bare
      logic bare_signal;
    end
  endgenerate

  // BAD: 独立的 genvar 声明
  genvar i;
  for (i = 0; i < 2; i++) begin : gen_loop
    logic loop_signal;
  end

  // GOOD: 行长度不超过 100
  assign good_signal = data_i[0];

  // BAD: 行长度超过 100 字符
  logic [7:0] line_length_bad_signal = good_data + 8'h01 + 8'h02 + 8'h03 + 8'h04 + 8'h05 + 8'h06 + 8'h07;

  always_ff @(posedge clk) begin
    if (rst) begin
      valid_o <= 1'b0;
    end else begin
      valid_o <= data_i[0];
    end
  end

  assign good_data = data_i;

endmodule

// verilog_lint: waive-stop package-filename
