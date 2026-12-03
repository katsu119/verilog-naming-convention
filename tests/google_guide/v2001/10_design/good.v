// Google Verilog Style Guide —— 设计约定（10_design）正例，Verilog-2001 表达
//
// Coverage: G-096 G-097 G-098 G-099 G-100 G-101 G-102 G-103
// Language: Verilog-2001
// Verdict: GOOD —— 每处标记都示范推荐写法。
// Expected review findings: 无。
// N/A: G-097（Verilog-2001 没有 struct/typedef，见文件内说明）。

`timescale 1ns/1ps

// G-096 GOOD: 上下游统一采用 Ready/Valid 语义做 flow control，
//             不再自定义其它握手方式。
// G-098 GOOD: 仅在 foo_valid && foo_ready 的周期完成传输；valid 输出保持到
//             下游 ready，数据在握手前保持不变；ready 由内部寄存器产生，
//             输入到输出无组合路径。
module foo_reg_slice (
    input  wire        foo_clk,
    input  wire        foo_rst_ni,
    input  wire        foo_valid,
    output wire        foo_ready,
    input  wire [31:0] foo_data,
    output wire        foo_valid_next,
    output wire [31:0] foo_data_next,
    input  wire        foo_ready_next
);
  reg         full_q;
  reg  [31:0] data_q;

  assign foo_ready      = ~full_q;
  assign foo_valid_next = full_q;
  assign foo_data_next  = data_q;

  always @(posedge foo_clk or negedge foo_rst_ni) begin
    if (!foo_rst_ni) begin
      full_q <= 1'b0;
      data_q <= 32'd0;
    end else if (foo_valid && foo_ready) begin
      full_q <= 1'b1;
      data_q <= foo_data;
    end else if (foo_valid_next && foo_ready_next) begin
      full_q <= 1'b0;
    end
  end
endmodule

// G-097 N/A: Verilog-2001 没有 struct/typedef，无法把数据打包进结构体，因此
//             "struct 内不得混入 flow control" 这条规则不可表达。等效做法是
//             让每组数据端口各配独立的 valid/ready，见 foo_req_consumer。

// G-097 GOOD（等效）：数据与 flow control 在端口分离，bar_intr 用独立握手。
module foo_req_consumer (
    input  wire        foo_clk,
    input  wire        foo_rst_ni,
    input  wire        foo_valid,
    output wire        foo_ready,
    input  wire        foo_rw,
    input  wire [15:0] foo_addr,
    input  wire [31:0] foo_data,
    input  wire        bar_intr_valid,
    output wire        bar_intr_ready,
    input  wire [3:0]  bar_intr,
    output reg  [31:0] foo_wdata
);
  assign foo_ready      = 1'b1;
  assign bar_intr_ready = 1'b1;

  always @(posedge foo_clk or negedge foo_rst_ni) begin
    if (!foo_rst_ni) begin
      foo_wdata <= 32'd0;
    end else if (foo_valid && foo_ready && foo_rw) begin
      foo_wdata <= foo_data + {16'd0, foo_addr};
    end
  end
endmodule

// G-099 GOOD: Req/Ack 语义：请求方保持 req 直到看到 ack，
//             ack 可与 req 同周期置起。
module write_to_fifo (
    input  wire        clk,
    input  wire        rst_ni,
    input  wire [63:0] write_to_fifo_data,
    input  wire        write_to_fifo_req,
    output wire        write_to_fifo_ack,
    input  wire        fifo_full,
    output reg  [63:0] mem_q
);
  assign write_to_fifo_ack = write_to_fifo_req && !fifo_full;

  always @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      mem_q <= 64'd0;
    end else if (write_to_fifo_req && write_to_fifo_ack) begin
      mem_q <= write_to_fifo_data;
    end
  end
endmodule

// G-101 GOOD: foo 时钟域的全部逻辑封装在独立子模块内。
module foo_domain_ctl (
    input  wire foo_clk,
    input  wire foo_rst_ni,
    input  wire foo_start,
    output reg  foo_busy
);
  always @(posedge foo_clk or negedge foo_rst_ni) begin
    if (!foo_rst_ni) begin
      foo_busy <= 1'b0;
    end else begin
      foo_busy <= foo_start;
    end
  end
endmodule

// G-101 GOOD: bar 时钟域的全部逻辑封装在独立子模块内。
module bar_domain_ctl (
    input  wire bar_clk,
    input  wire bar_rst_ni,
    input  wire bar_req,
    input  wire foo_req_sync,
    output reg  bar_done
);
  always @(posedge bar_clk or negedge bar_rst_ni) begin
    if (!bar_rst_ni) begin
      bar_done <= 1'b0;
    end else begin
      bar_done <= bar_req && foo_req_sync;
    end
  end
endmodule

// G-100 GOOD: CDC 同步器只使用经过验证的设计库模块，不自行实现同步逻辑。
// G-101 GOOD: 实例化 CDC 的层次内没有任何未封装的组合/时序逻辑，
//             只做结构连接。
module module_foo_bar (
    input  wire foo_clk,
    input  wire foo_rst_ni,
    input  wire bar_clk,
    input  wire bar_rst_ni,
    input  wire foo_start,
    input  wire bar_req,
    output wire foo_busy,
    output wire bar_done
);
  wire foo_busy_sync;

  // cdc_bit_sync 来自经过验证的 CDC 库（不在此文件中实现）。
  cdc_bit_sync u_cdc_foo_to_bar (
      .src_clk(foo_clk),
      .src_rst_ni(foo_rst_ni),
      .src_level(foo_busy),
      .dst_clk(bar_clk),
      .dst_rst_ni(bar_rst_ni),
      .dst_level(foo_busy_sync)
  );

  foo_domain_ctl u_foo_domain_ctl (
      .foo_clk(foo_clk),
      .foo_rst_ni(foo_rst_ni),
      .foo_start(foo_start),
      .foo_busy(foo_busy)
  );

  bar_domain_ctl u_bar_domain_ctl (
      .bar_clk(bar_clk),
      .bar_rst_ni(bar_rst_ni),
      .bar_req(bar_req),
      .foo_req_sync(foo_busy_sync),
      .bar_done(bar_done)
  );
endmodule

// G-102 GOOD: 顶层只有子模块实例和简单的端口到信号映射，
//             没有逻辑也没有寄存器。
module chip_top (
    input  wire foo_clk,
    input  wire foo_rst_ni,
    input  wire bar_clk,
    input  wire bar_rst_ni,
    input  wire foo_start,
    input  wire bar_req,
    output wire foo_busy,
    output wire bar_done
);
  module_foo_bar u_module_foo_bar (
      .foo_clk(foo_clk),
      .foo_rst_ni(foo_rst_ni),
      .bar_clk(bar_clk),
      .bar_rst_ni(bar_rst_ni),
      .foo_start(foo_start),
      .bar_req(bar_req),
      .foo_busy(foo_busy),
      .bar_done(bar_done)
  );
endmodule

// G-103 GOOD: 模块边界寄存器放在输出上；输入假定来自前一级输出寄存器。
module foo_registered_out (
    input  wire        clk,
    input  wire        rst_ni,
    input  wire [15:0] din,
    output wire [15:0] dout
);
  reg [15:0] dout_q;

  always @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      dout_q <= 16'd0;
    end else begin
      dout_q <= din + 16'd1;
    end
  end

  assign dout = dout_q;
endmodule
