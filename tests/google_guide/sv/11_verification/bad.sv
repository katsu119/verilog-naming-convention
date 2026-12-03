// Google Verilog Style Guide —— 验证（11_verification）反例
//
// Coverage: G-105 G-106 G-109 G-111 G-112 G-113 G-114 G-115
// Language: SystemVerilog-2017
// Verdict: BAD —— 每处标记都故意违反对应条目，语法本身仍然合法。
// Expected review findings:
//   G-105 仅用注释描述协议假设，没有任何运行时 assertion；
//   G-106 可复用 IP 的 testbench 为空，没有单元测试；
//   G-109 plusarg 名为 en_foo，却存入变量 bar，且无可识别的前后缀关系；
//   G-111 用 $display() 做字符串类型格式化；
//   G-112 用 for 循环遍历数组，且边界写成 <= 造成越界；
//   G-113 使用 [*] 通配符索引的关联数组；
//   G-114 使用 program/endprogram 块；
//   G-115 仿真器特定代码没有预处理保护。

`timescale 1ns/1ps

// G-105 BAD: 只在注释里写"假设 valid 保持到 ready"，没有任何运行时 assertion。
module foo_protocol_checker_bad (
    input  logic        clk,
    input  logic        rst_ni,
    input  logic        foo_valid,
    input  logic        foo_ready,
    input  logic [31:0] foo_data,
    output logic        foo_accept
);
  // 假设：foo_valid 一旦置起就保持到 foo_ready 置起（仅注释，无法检查）
  // 不变式：foo_data 在握手前保持不变（仅注释）
  assign foo_accept = foo_valid && foo_ready;
endmodule

// G-106 BAD: 可复用 IP 没有单元测试，testbench 只是一个空壳。
module foo_adder (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [8:0] sum
);
  assign sum = a + b;
endmodule

module foo_adder_test;
  // TODO: 以后再补测试
  initial begin
  end
endmodule

// G-109 BAD: plusarg 名 en_foo 与变量名 bar 不匹配（无共同前缀/后缀差异）。
module plusarg_bad;
  int bar;

  initial begin
    if (!$value$plusargs("en_foo=%d", bar)) begin
      bar = 0;
    end
  end
endmodule

// G-111 BAD: 用 $display() 对字符串类型做格式化。
module string_format_bad;
  initial begin
    string str_type = "Hello %s";
    $display(str_type, "world!");
  end
endmodule

// G-112 BAD: 用 for 遍历数组，边界写成 <= 导致越界访问。
module foreach_bad;
  byte data[4];

  initial begin
    for (int i = 0; i <= data.size(); i++) begin
      data[i] = 0;
    end
  end
endmodule

// G-113 BAD: 使用通配符索引 [*] 的关联数组，元素类型无法静态确定。
module assoc_array_bad;
  int object_count[*];

  initial begin
    object_count[0] = 1;
    object_count["pkt"] = 2;
  end
endmodule

// G-114 BAD: 使用 program 块，制造虚假的竞争安全。
program tb_program_bad;
  logic       clk;
  logic [7:0] data;

  initial begin
    clk  = 1'b0;
    data = 8'h00;
  end
endprogram

// G-115 BAD: 仿真器特定系统任务直接写在代码里，没有预处理保护。
module sim_specific_bad;
  initial begin
    $stack();
    $nc_mirror();
  end
endmodule
