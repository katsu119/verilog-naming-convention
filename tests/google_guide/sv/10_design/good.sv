// Google Verilog Style Guide —— 设计约定（10_design）正例
//
// Coverage: G-096 G-097 G-098 G-099 G-100 G-101 G-102 G-103
// Language: SystemVerilog-2017
// Verdict: GOOD —— 每处标记都示范推荐写法。
// Expected review findings: 无。

`timescale 1ns/1ps

package foo_types_pkg;
  // G-097 GOOD: struct 只打包数据信号，flow control 信号留在 struct 之外，
  // 因此 struct 内所有数据必然共享同一组外部 flow control。
  typedef struct packed {
    logic        rw;
    logic [15:0] addr;
    logic [31:0] data;
  } foo_req_t;

  // 与 foo_req_t 无关的另一组数据，使用自己独立的 flow control。
  typedef struct packed {
    logic [3:0] irq_id;
    logic       level;
  } bar_intr_t;
endpackage

// G-096 GOOD: 上下游统一采用 Ready/Valid 语义做 flow control，
//             不再自定义其它握手方式。
// G-098 GOOD: 仅在 foo_valid && foo_ready 的周期完成传输；valid 置起后
//             保持到握手，数据在握手前保持不变；ready 由内部寄存器产生，
//             输入到输出无组合路径。
module foo_reg_slice (
    input  logic        foo_clk,
    input  logic        foo_rst_ni,
    // 上游接口
    input  logic        foo_valid,
    output logic        foo_ready,
    input  logic [31:0] foo_data,
    // 下游接口
    output logic        foo_valid_next,
    output logic [31:0] foo_data_next,
    input  logic        foo_ready_next
);
  logic        full_q;
  logic [31:0] data_q;

  assign foo_ready      = ~full_q;
  assign foo_valid_next = full_q;
  assign foo_data_next  = data_q;

  always_ff @(posedge foo_clk or negedge foo_rst_ni) begin
    if (!foo_rst_ni) begin
      full_q <= 1'b0;
      data_q <= '0;
    end else if (foo_valid && foo_ready) begin
      // 接收上游数据；在 foo_ready_next 置起前 valid/data 保持不变。
      full_q <= 1'b1;
      data_q <= foo_data;
    end else if (foo_valid_next && foo_ready_next) begin
      full_q <= 1'b0;
    end
  end
endmodule

// G-097 GOOD: 端口处数据与 flow control 分离；bar_intr 配自己的 valid/ready。
module foo_req_consumer (
    input  logic                    foo_clk,
    input  logic                    foo_rst_ni,
    input  logic                    foo_valid,
    output logic                    foo_ready,
    input  foo_types_pkg::foo_req_t foo_req,
    input  logic                    bar_intr_valid,
    output logic                    bar_intr_ready,
    input  foo_types_pkg::bar_intr_t bar_intr,
    output logic [31:0]             foo_wdata
);
  assign foo_ready      = 1'b1;
  assign bar_intr_ready = 1'b1;

  always_ff @(posedge foo_clk or negedge foo_rst_ni) begin
    if (!foo_rst_ni) begin
      foo_wdata <= '0;
    end else if (foo_valid && foo_ready && foo_req.rw) begin
      foo_wdata <= foo_req.data + {16'd0, foo_req.addr};
    end
  end

  // bar_intr 只在它自己的 flow control 握手成功时被采样。
  logic bar_intr_seen_q;
  always_ff @(posedge foo_clk or negedge foo_rst_ni) begin
    if (!foo_rst_ni) begin
      bar_intr_seen_q <= 1'b0;
    end else if (bar_intr_valid && bar_intr_ready) begin
      bar_intr_seen_q <= bar_intr.level;
    end
  end
endmodule

// G-099 GOOD: Req/Ack 语义：请求方保持 req 直到看到 ack，
//             ack 可与 req 同周期置起。
module write_to_fifo (
    input  logic        clk,
    input  logic        rst_ni,
    input  logic [63:0] write_to_fifo_data,
    input  logic        write_to_fifo_req,
    output logic        write_to_fifo_ack,
    input  logic        fifo_full
);
  // 接收方在有空间时于请求周期内置起 ack。
  assign write_to_fifo_ack = write_to_fifo_req && !fifo_full;

  logic [63:0] mem_q;
  always_ff @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      mem_q <= '0;
    end else if (write_to_fifo_req && write_to_fifo_ack) begin
      mem_q <= write_to_fifo_data;
    end
  end
endmodule

// G-101 GOOD: foo 时钟域的全部逻辑封装在独立子模块内。
module foo_domain_ctl (
    input  logic foo_clk,
    input  logic foo_rst_ni,
    input  logic foo_start,
    output logic foo_busy
);
  always_ff @(posedge foo_clk or negedge foo_rst_ni) begin
    if (!foo_rst_ni) begin
      foo_busy <= 1'b0;
    end else begin
      foo_busy <= foo_start;
    end
  end
endmodule

// G-101 GOOD: bar 时钟域的全部逻辑封装在独立子模块内。
module bar_domain_ctl (
    input  logic bar_clk,
    input  logic bar_rst_ni,
    input  logic bar_req,
    input  logic foo_req_sync,  // 已由 CDC 库同步到 bar 域
    output logic bar_done
);
  always_ff @(posedge bar_clk or negedge bar_rst_ni) begin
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
    input  logic foo_clk,
    input  logic foo_rst_ni,
    input  logic bar_clk,
    input  logic bar_rst_ni,
    input  logic foo_start,
    input  logic bar_req,
    output logic foo_busy,
    output logic bar_done
);
  logic foo_busy_sync;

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
//             没有逻辑也没有寄存器；信号名与端口名保持一致，
//             便于脚本化生成与检查。
module chip_top (
    input  logic foo_clk,
    input  logic foo_rst_ni,
    input  logic bar_clk,
    input  logic bar_rst_ni,
    input  logic foo_start,
    input  logic bar_req,
    output logic foo_busy,
    output logic bar_done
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
    input  logic        clk,
    input  logic        rst_ni,
    input  logic [15:0] din,
    output logic [15:0] dout
);
  logic [15:0] dout_q;

  always_ff @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      dout_q <= '0;
    end else begin
      dout_q <= din + 16'd1;
    end
  end

  assign dout = dout_q;
endmodule
