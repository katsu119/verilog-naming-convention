// ============================================================================
// Google Verilog Style Guide — 07 端口、信号与常量（正例）
// Coverage: G-067, G-068, G-070(N/A), G-072, G-075(N/A), G-076(N/A), G-077(N/A)
// Language: Verilog-2001
// Verdict: GOOD — 所有示例均符合 Google Verilog Style Guide。
// Expected review findings: none
// Note: G-070 默认端口值，以及 G-075/076/077 涉及的联合体、枚举、
//       类型别名均无法在 Verilog-2001 中表达，标记为 N/A。
// ============================================================================

// ---------------------------------------------------------------------------
// G-067 GOOD: 每个信号在使用前都以显式数据类型（wire/reg）声明。
// ---------------------------------------------------------------------------
module signal_declaration_example (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] data_in,
    output wire [7:0] data_out
);

  reg  [7:0] data_q;
  wire [7:0] data_next;

  assign data_next = data_in;

  always @(posedge clk) begin
    if (rst) begin
      data_q <= 8'd0;
    end else begin
      data_q <= data_next;
    end
  end

  assign data_out = data_q;

endmodule

// ---------------------------------------------------------------------------
// G-068 GOOD: 可综合 RTL 使用 wire（连续赋值）与 reg（过程赋值），
//             不使用 integer/tri 等容易引起误解的类型。
// ---------------------------------------------------------------------------
module logic_usage_example (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [7:0] sum
);

  localparam [7:0] Mask = 8'h0F;

  wire [7:0] masked_a;
  reg  [7:0] masked_b;

  assign masked_a = a & Mask;

  always @(*) begin
    masked_b = b & Mask;
  end

  assign sum = masked_a + masked_b;

endmodule

// ---------------------------------------------------------------------------
// G-070 N/A: Verilog-2001 的端口声明不支持默认值。
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// G-072 GOOD: 数值 86400 以符号常量 SecondsPerDay 表达。
// ---------------------------------------------------------------------------
module timer_compare (
    input  wire [31:0] elapsed_s,
    output wire        day_elapsed
);

  localparam [31:0] SecondsPerDay = 32'd86400;

  assign day_elapsed = (elapsed_s >= SecondsPerDay);

endmodule

// ---------------------------------------------------------------------------
// G-075 N/A: Verilog-2001 没有联合体类型。
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// G-076 N/A: Verilog-2001 没有枚举类型。
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// G-077 N/A: Verilog-2001 没有类型别名机制，无法声明向量类型别名。
// ---------------------------------------------------------------------------
