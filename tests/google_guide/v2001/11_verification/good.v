// Google Verilog Style Guide —— 验证（11_verification）正例，Verilog-2001 表达
//
// Coverage: G-105 G-106 G-109 G-111 G-112 G-113 G-114 G-115
// Language: Verilog-2001
// Verdict: GOOD —— 可表达条目示范推荐写法。
// Expected review findings: 无。
// N/A: G-105（无运行时 assertion）、G-111（无 string 类型/$sformatf）、
//      G-112（无 foreach）、G-113（无关联数组）、G-114（无 program 块）。

`timescale 1ns/1ps

// G-105 N/A: Verilog-2001 没有 assertion 语句，逻辑假设与不变式无法以运行时
//             assertion 的形式表达；该条目只在 SystemVerilog 示例中覆盖。

// G-106 GOOD: 可复用 IP foo_adder 配有单元测试，测试模块名以 _test 结尾。
module foo_adder (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [8:0] sum
);
  assign sum = a + b;
endmodule

module foo_adder_test;
  reg  [7:0] a;
  reg  [7:0] b;
  wire [8:0] sum;
  integer    errors;

  foo_adder u_dut (
      .a(a),
      .b(b),
      .sum(sum)
  );

  initial begin
    errors = 0;
    a = 8'd1;
    b = 8'd2;
    #1;
    if (sum !== 9'd3) errors = errors + 1;
    // 进位边界
    a = 8'hff;
    b = 8'h01;
    #1;
    if (sum !== 9'h100) errors = errors + 1;
    // 零值边界
    a = 8'd0;
    b = 8'd0;
    #1;
    if (sum !== 9'd0) errors = errors + 1;
    if (errors == 0) begin
      $display("foo_adder_test: PASS");
    end else begin
      $display("foo_adder_test: FAIL (%0d errors)", errors);
    end
  end
endmodule

// G-109 GOOD: plusarg 名与变量名一致，允许整体相同的前缀/后缀。
module plusarg_good;
  integer en_ingress;
  integer prefix_bar_suffix;

  initial begin
    if (!$value$plusargs("en_ingress=%d", en_ingress)) begin
      en_ingress = 0;
    end
    if (!$value$plusargs("prefix_bar_suffix=%d", prefix_bar_suffix)) begin
      prefix_bar_suffix = 0;
    end
  end
endmodule

// G-111 N/A: Verilog-2001 没有 string 类型，也没有 $sformatf()。

// G-112 N/A: Verilog-2001 没有 foreach。

// G-113 N/A: Verilog-2001 没有关联数组。

// G-114 N/A: Verilog-2001 没有 program/endprogram 块。

// G-115 GOOD: 仿真器特定代码全部包裹在标准宏的预处理保护中。
module sim_specific_good;
  initial begin
`ifdef VCS
    $stack();
`endif
`ifdef XCELIUM
    $nc_mirror();
`endif
  end
endmodule
