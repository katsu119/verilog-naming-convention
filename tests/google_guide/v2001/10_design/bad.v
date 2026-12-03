// Google Verilog Style Guide —— 设计约定（10_design）反例，Verilog-2001 表达
//
// Coverage: G-096 G-097 G-098 G-099 G-100 G-101 G-102 G-103
// Language: Verilog-2001
// Verdict: BAD —— 每处标记都故意违反对应条目，语法本身仍然合法。
// Expected review findings:
//   G-096 valid-only 接口，缺 ready，下游无法反压；
//   G-098 valid 只依赖单拍写入，ready 未参与握手，数据可能被覆盖；
//   G-099 只有 req 没有 ack，请求方无法确认；
//   G-100 直接在目的时钟域采样跨时钟域信号，无同步器；
//   G-101 在实例化 CDC 的模块内混入两个时钟域的未封装逻辑；
//   G-102 顶层含组合逻辑与寄存器；
//   G-103 组合逻辑直接驱动模块输出。
// N/A: G-097（Verilog-2001 没有 struct/typedef，见文件内说明）。

`timescale 1ns/1ps

// G-096 BAD: 自定义 valid-only 握手，没有 ready，无背压，数据被覆盖丢失。
module foo_valid_only (
    input  wire        clk,
    input  wire        foo_valid,
    input  wire [31:0] foo_data,
    output reg  [31:0] foo_seen
);
  always @(posedge clk) begin
    if (foo_valid) begin
      foo_seen <= foo_data;
    end
  end
endmodule

// G-097 N/A: Verilog-2001 没有 struct/typedef，无法构造"struct 内混入 flow control"的
//             反例；该条目的违例形态只能在 SystemVerilog 示例中体现。

// G-098 BAD: ready 未参与握手；valid 撤销后传输即丢失，
//            握手前数据可能被改写。
module foo_pulse_valid (
    input  wire        clk,
    input  wire        rst_ni,
    input  wire        foo_valid,
    output wire        foo_ready,
    input  wire [31:0] foo_data,
    output reg  [31:0] foo_seen
);
  reg full_q;

  assign foo_ready = ~full_q;

  always @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      full_q   <= 1'b0;
      foo_seen <= 32'd0;
    end else if (foo_valid) begin
      full_q   <= 1'b1;
      foo_seen <= foo_data;
    end else begin
      full_q <= 1'b0;
    end
  end
endmodule

// G-099 BAD: 只有 req 没有 ack，请求方无法知道请求何时/是否被接收。
module write_to_fifo_no_ack (
    input  wire        clk,
    input  wire [63:0] write_to_fifo_data,
    input  wire        write_to_fifo_req,
    output reg  [63:0] mem_q
);
  always @(posedge clk) begin
    if (write_to_fifo_req) begin
      mem_q <= write_to_fifo_data;
    end
  end
endmodule

// G-100 BAD: 直接在 foo 域采样 bar 域信号，没走验证过的同步器库。
module foo_samples_bar (
    input  wire foo_clk,
    input  wire bar_level,
    output reg  foo_seen
);
  always @(posedge foo_clk) begin
    foo_seen <= bar_level;
  end
endmodule

// G-101 BAD: 实例化 CDC 的同一层次里混入 foo/bar 两个域的未封装逻辑。
module module_foo_bar_flat (
    input  wire foo_clk,
    input  wire foo_rst_ni,
    input  wire bar_clk,
    input  wire bar_rst_ni,
    input  wire foo_start,
    input  wire bar_req,
    output reg  foo_busy,
    output reg  bar_done,
    output wire bar_xor
);
  wire foo_busy_sync;

  cdc_bit_sync u_cdc_foo_to_bar (
      .src_clk(foo_clk),
      .src_rst_ni(foo_rst_ni),
      .src_level(foo_busy),
      .dst_clk(bar_clk),
      .dst_rst_ni(bar_rst_ni),
      .dst_level(foo_busy_sync)
  );

  // 错误：foo 域未封装组合逻辑。
  always @(foo_start) begin
    foo_busy = foo_start;
  end

  // 错误：bar 域未封装时序逻辑。
  always @(posedge bar_clk or negedge bar_rst_ni) begin
    if (!bar_rst_ni) begin
      bar_done <= 1'b0;
    end else begin
      bar_done <= bar_req;
    end
  end

  // 错误：在实例化 CDC 的模块内推断组合逻辑。
  assign bar_xor = ^foo_busy_sync;
endmodule

// G-102 BAD: 顶层包含寄存器与内联逻辑，端口映射也不再是一一对应。
module chip_top_bad (
    input  wire clk,
    input  wire rst_ni,
    input  wire host_req,
    output wire host_done
);
  reg [7:0] cnt_q;

  always @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) begin
      cnt_q <= 8'd0;
    end else if (host_req) begin
      cnt_q <= cnt_q + 8'd1;
    end
  end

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
    input  wire [15:0] din,
    input  wire [15:0] mask,
    output wire [15:0] dout
);
  assign dout = din + mask + 16'd1;
endmodule
