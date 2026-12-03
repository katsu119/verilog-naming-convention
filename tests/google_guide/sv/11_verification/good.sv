// Google Verilog Style Guide —— 验证（11_verification）正例
//
// Coverage: G-105 G-106 G-109 G-111 G-112 G-113 G-114 G-115
// Language: SystemVerilog-2017
// Verdict: GOOD —— 每处标记都示范推荐写法。
// Expected review findings: 无。

`timescale 1ns/1ps

// G-105 GOOD: 协议假设与不变式写成运行时 assertion，且与 RTL 放在同一文件。
module foo_protocol_checker (
    input  logic        clk,
    input  logic        rst_ni,
    input  logic        foo_valid,
    input  logic        foo_ready,
    input  logic [31:0] foo_data,
    output logic        foo_accept
);
  assign foo_accept = foo_valid && foo_ready;

  // 输入协议：valid 置起后必须保持，直到握手完成。
  ap_valid_stable : assert property (
      @(posedge clk) disable iff (!rst_ni)
      (foo_valid && !foo_ready) |=> foo_valid);

  // 输入协议：未握手期间数据必须保持不变。
  ap_data_stable : assert property (
      @(posedge clk) disable iff (!rst_ni)
      (foo_valid && !foo_ready) |=> $stable(foo_data));

  // 输出功能：accept 等价于 valid && ready。
  ap_accept_def : assert property (
      @(posedge clk) disable iff (!rst_ni)
      foo_accept == (foo_valid && foo_ready));

  // 端到端不变式：任何被接受的数据都不会是 X。
  ap_no_x_on_accept : assert property (
      @(posedge clk) disable iff (!rst_ni)
      foo_accept |-> !$isunknown(foo_data));
endmodule

// G-106 GOOD: 可复用 IP foo_adder 配有完备单元测试，测试模块名以 _test 结尾。
module foo_adder (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [8:0] sum
);
  assign sum = a + b;
endmodule

module foo_adder_test;
  logic [7:0] a;
  logic [7:0] b;
  logic [8:0] sum;
  int         errors;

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
    if (sum !== 9'd3) errors++;
    // 进位边界
    a = 8'hff;
    b = 8'h01;
    #1;
    if (sum !== 9'h100) errors++;
    // 零值边界
    a = 8'd0;
    b = 8'd0;
    #1;
    if (sum !== 9'd0) errors++;
    if (errors == 0) begin
      $display("foo_adder_test: PASS");
    end else begin
      $display("foo_adder_test: FAIL (%0d errors)", errors);
    end
  end
endmodule

// G-109 GOOD: plusarg 名与变量名一致，允许整体相同的前缀/后缀。
module plusarg_good;
  int en_ingress;
  int prefix_bar_suffix;

  initial begin
    if (!$value$plusargs("en_ingress=%d", en_ingress)) begin
      en_ingress = 0;
    end
    if (!$value$plusargs("prefix_bar_suffix=%d", prefix_bar_suffix)) begin
      prefix_bar_suffix = 0;
    end
  end
endmodule

// G-111 GOOD: 字符串类型格式化统一用 $sformatf()。
module string_format_good;
  initial begin
    string str_type = "Hello %s";
    string msg = $sformatf(str_type, "world!");
    $display(msg);
    $display($sformatf("%s: 0x%0h", "data", 32'hdead_beef));
  end
endmodule

// G-112 GOOD: 优先使用 foreach 遍历定长数组与队列。
module foreach_good;
  byte data[4];
  int  queue[$];

  initial begin
    foreach (data[i]) begin
      data[i] = 0;
    end
    queue = '{1, 2, 3};
    foreach (queue[i]) begin
      queue[i] = queue[i] * 2;
    end
  end
endmodule

// G-113 GOOD: 关联数组一律显式声明索引类型。
module assoc_array_good;
  int object_count[string];
  bit channel_enable[int];

  initial begin
    object_count["pkt_a"] = 1;
    channel_enable[3] = 1'b1;
  end
endmodule

// G-114 GOOD: 用 module + clocking block 驱动 DUT，不使用 program 块。
module tb_clocking_good;
  logic       clk = 1'b0;
  logic [7:0] data;

  always #5 clk = ~clk;

  clocking cb @(posedge clk);
    default input #1step output #0;
    output data;
  endclocking

  initial begin
    @(cb);
    cb.data <= 8'h5a;
  end
endmodule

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
