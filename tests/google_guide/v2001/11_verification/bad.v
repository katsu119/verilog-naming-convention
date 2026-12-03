// Google Verilog Style Guide —— 验证（11_verification）反例，Verilog-2001 表达
//
// Coverage: G-105 G-106 G-109 G-111 G-112 G-113 G-114 G-115
// Language: Verilog-2001
// Verdict: BAD —— 每处标记都故意违反对应条目，语法本身仍然合法。
// Expected review findings:
//   G-105 仅用注释描述协议假设，没有任何运行时检查；
//   G-106 可复用 IP 的 testbench 为空，没有单元测试；
//   G-109 plusarg 名为 en_foo，却存入变量 bar；
//   G-115 仿真器特定代码没有预处理保护。
// N/A: G-111（无 string 类型/$sformatf）、G-112（无 foreach）、
//      G-113（无关联数组）、G-114（无 program 块）。

`timescale 1ns/1ps

// G-105 BAD: 只在注释里写"假设 foo_valid 保持到 foo_ready"，无运行时检查。
module foo_protocol_checker_bad (
    input  wire        clk,
    input  wire        rst_ni,
    input  wire        foo_valid,
    input  wire        foo_ready,
    input  wire [31:0] foo_data,
    output wire        foo_accept
);
  // 假设：foo_valid 一旦置起就会保持到 foo_ready 置起（仅注释）
  assign foo_accept = foo_valid && foo_ready;
endmodule

// G-106 BAD: 可复用 IP 没有单元测试，testbench 只是一个空壳。
module foo_adder (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [8:0] sum
);
  assign sum = a + b;
endmodule

module foo_adder_test;
  // TODO: 以后再补测试
  initial begin
  end
endmodule

// G-109 BAD: plusarg 名 en_foo 与变量名 bar 不匹配。
module plusarg_bad;
  integer bar;

  initial begin
    if (!$value$plusargs("en_foo=%d", bar)) begin
      bar = 0;
    end
  end
endmodule

// G-111 N/A: Verilog-2001 没有 string 类型，也没有 $sformatf()。

// G-112 N/A: Verilog-2001 没有 foreach。

// G-113 N/A: Verilog-2001 没有关联数组。

// G-114 N/A: Verilog-2001 没有 program/endprogram 块。

// G-115 BAD: 仿真器特定系统任务直接写在代码里，没有预处理保护。
module sim_specific_bad;
  initial begin
    $stack();
    $nc_mirror();
  end
endmodule
