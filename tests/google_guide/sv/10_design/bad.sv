// Google Verilog Style Guide —— 设计约定（10_design）反例
//
// Coverage: G-096 G-097 G-098 G-099 G-100 G-101 G-102 G-103
// Language: SystemVerilog-2017
// Verdict: BAD —— 每处标记都故意违反对应条目，语法本身仍然合法。
// Expected review findings:
//   G-096 valid-only 接口，缺少 ready，下游无法反压；
//   G-097 flow control 信号嵌进数据 struct，无关数据不受同一 flow control 限定；
//   G-098 valid 只脉冲一拍、未保持到 ready，握手前数据已改变；
//   G-099 只有 req 没有 ack，请求方无法确认；
//   G-100 直接在目的时钟域采样跨时钟域信号，无同步器；
//   G-101 在实例化 CDC 的模块内混入两个时钟域的未封装逻辑；
//   G-102 顶层含组合逻辑、寄存器与硬编码常量；
//   G-103 组合逻辑直接驱动模块输出。

`timescale 1ns/1ps

// G-096 BAD: 自定义 valid-only 握手，没有 ready，无背压，数据被覆盖丢失。
module foo_valid_only (
    input  logic        clk,
    input  logic        foo_valid,
    input  logic [31:0] foo_data,
    output logic [31:0] foo_seen
);
  always_ff @(posedge clk) begin
    if (foo_valid) begin
      foo_seen <= foo_data;  // 上一拍数据可能还没被消费就被覆盖
    end
  end
endmodule

// G-097 BAD: 把 valid 以及另一组不受该 valid 限定的数据都塞进同一个 struct。
typedef struct packed {
  logic        rw;
  logic [15:0] addr;
  logic [31:0] data;
  logic        valid;  // 错误：flow control 信号与数据同处一个 struct
  logic [3:0]  intr;   // 错误：该数据不受上面的 valid 限定
} foo_bad_t;

module foo_bad_struct_consumer (
    input  logic          clk,
    input  logic          rst_ni,
    input  foo_bad_t      foo_bad,
    output logic [31:0]   foo_wdata,
    output logic [3:0]    foo_intr_seen
);
  always_ff @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      foo_wdata     <= '0;
      foo_intr_seen <= '0;
    end else if (foo_bad.valid) begin
      // 误用：把 intr 也当成受 foo_bad.valid 保护的数据。
      foo_wdata     <= foo_bad.data + {16'd0, foo_bad.addr};
      foo_intr_seen <= foo_bad.intr;
    end
  end
endmodule

// G-098 BAD: valid 只脉冲一个周期且不等待 ready；未握手时数据已写入，
//            握手语义被破坏。
module foo_pulse_valid (
    input  logic        clk,
    input  logic        rst_ni,
    input  logic        foo_valid,  // 上游只脉冲一拍
    output logic        foo_ready,
    input  logic [31:0] foo_data,
    output logic [31:0] foo_seen
);
  logic full_q;

  assign foo_ready = ~full_q;

  always_ff @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      full_q   <= 1'b0;
      foo_seen <= '0;
    end else if (foo_valid) begin
      // 错误：不检查 foo_ready；valid 撤销后这次传输就消失了。
      full_q   <= 1'b1;
      foo_seen <= foo_data;
    end else begin
      full_q <= 1'b0;
    end
  end
endmodule

// G-099 BAD: 只有 req 没有 ack，请求方无法确认请求是否被接收。
module write_to_fifo_no_ack (
    input  logic        clk,
    input  logic [63:0] write_to_fifo_data,
    input  logic        write_to_fifo_req,
    output logic [63:0] mem_q
);
  always_ff @(posedge clk) begin
    if (write_to_fifo_req) begin
      mem_q <= write_to_fifo_data;  // 溢出/丢弃都无法上报
    end
  end
endmodule

// G-100 BAD: 直接在 foo 域采样 bar 域信号，没走验证过的同步器库。
module foo_samples_bar (
    input  logic foo_clk,
    input  logic bar_level,  // 来自 bar 时钟域
    output logic foo_seen
);
  always_ff @(posedge foo_clk) begin
    foo_seen <= bar_level;  // 亚稳态与位偏斜风险
  end
endmodule

// G-101 BAD: 实例化 CDC 的同一层次里混入 foo/bar 两个域的未封装逻辑。
module module_foo_bar_flat (
    input  logic foo_clk,
    input  logic foo_rst_ni,
    input  logic bar_clk,
    input  logic bar_rst_ni,
    input  logic foo_start,
    input  logic bar_req,
    output logic foo_busy,
    output logic bar_done,
    output logic bar_xor
);
  logic foo_busy_sync;

  cdc_bit_sync u_cdc_foo_to_bar (
      .src_clk(foo_clk),
      .src_rst_ni(foo_rst_ni),
      .src_level(foo_busy),
      .dst_clk(bar_clk),
      .dst_rst_ni(bar_rst_ni),
      .dst_level(foo_busy_sync)
  );

  // 错误：foo 域的未封装组合逻辑。
  always_comb begin
    foo_busy = foo_start;
  end

  // 错误：bar 域的未封装时序逻辑。
  always_ff @(posedge bar_clk or negedge bar_rst_ni) begin
    if (!bar_rst_ni) begin
      bar_done <= 1'b0;
    end else begin
      bar_done <= bar_req;
    end
  end

  // 错误：在实例化 CDC 的模块内用 assign 推断组合逻辑。
  assign bar_xor = ^foo_busy_sync;
endmodule

// G-102 BAD: 顶层含寄存器、组合逻辑和硬编码常量，端口映射混乱。
module chip_top_bad (
    input  logic clk,
    input  logic rst_ni,
    input  logic host_req,
    output logic host_done
);
  logic [7:0] cnt_q;

  always_ff @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      cnt_q <= 8'd0;
    end else if (host_req) begin
      cnt_q <= cnt_q + 8'd1;  // 错误：顶层出现逻辑与寄存器
    end
  end

  // 错误：顶层内联胶合逻辑。
  assign host_done = host_req & cnt_q[7];

  chip_core u_chip_core (
      .clk(clk),
      .rst_n(rst_ni),
      .go(host_req),
      .cnt(cnt_q)
  );
endmodule

// G-103 BAD: 加法组合逻辑直接出模块边界，没有输出寄存器。
module foo_comb_out (
    input  logic [15:0] din,
    input  logic [15:0] mask,
    output logic [15:0] dout
);
  assign dout = din + mask + 16'd1;  // 组合路径直达端口
endmodule
