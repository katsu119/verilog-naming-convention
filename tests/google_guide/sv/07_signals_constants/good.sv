// ============================================================================
// Google Verilog Style Guide — 07 端口、信号与常量（正例）
// Coverage: G-067, G-068, G-070, G-072, G-075, G-076, G-077
// Language: SystemVerilog-2017
// Verdict: GOOD — 所有示例均符合 Google Verilog Style Guide。
// Expected review findings: none
// ============================================================================

// ---------------------------------------------------------------------------
// G-067 GOOD: 每个信号在使用前都以显式数据类型声明，不使用隐式线网。
// ---------------------------------------------------------------------------
module signal_declaration_example (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] data_in,
    output logic [7:0] data_out
);

  logic [7:0] data_q;
  logic [7:0] data_next;

  assign data_next = data_in;

  always_ff @(posedge clk) begin
    if (rst) begin
      data_q <= '0;
    end else begin
      data_q <= data_next;
    end
  end

  assign data_out = data_q;

endmodule

// ---------------------------------------------------------------------------
// G-068 GOOD: 可综合 RTL 使用 4 态 logic；仅连续赋值简写使用 wire。
// ---------------------------------------------------------------------------
module logic_usage_example (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [7:0] sum
);

  localparam logic [7:0] Mask = 8'h0F;

  wire  [7:0] masked_a = a & Mask;
  logic [7:0] masked_b;

  assign masked_b = b & Mask;
  assign sum      = masked_a + masked_b;

endmodule

// ---------------------------------------------------------------------------
// G-070 GOOD: 输入端口没有默认值；输出端口初始化是允许的。
// ---------------------------------------------------------------------------
module port_default_example (
    input  logic       clk,
    input  logic       d,
    output logic [7:0] q = '0
);

  always_ff @(posedge clk) q <= {q[6:0], d};

endmodule

// ---------------------------------------------------------------------------
// G-072 GOOD: 数值 86400 以符号常量 SecondsPerDay 表达。
// ---------------------------------------------------------------------------
module timer_compare (
    input  logic [31:0] elapsed_s,
    output logic        day_elapsed
);

  localparam logic [31:0] SecondsPerDay = 32'd86400;

  assign day_elapsed = (elapsed_s >= SecondsPerDay);

endmodule

// ---------------------------------------------------------------------------
// G-075 GOOD: union 成员名以 as_ 前缀标明其对应的具体视图。
// ---------------------------------------------------------------------------
typedef struct packed {
  logic [7:0] tag;
  logic [7:0] payload;
} read_id_t;

typedef struct packed {
  logic [7:0] tag;
  logic [7:0] payload;
} write_id_t;

typedef union packed {
  read_id_t  as_read_id;
  write_id_t as_write_id;
} id_t;

module union_member_example (
    input  id_t       cmd,
    output write_id_t write_id
);

  assign write_id = cmd.as_write_id;

endmodule

// ---------------------------------------------------------------------------
// G-076 GOOD: 枚举类型名以 _t 结尾，枚举值使用 kCamelCase。
// ---------------------------------------------------------------------------
typedef enum logic [1:0] {
  kIdle,
  kWrite,
  kRead,
  kError
} bus_access_t;

module enum_example (
    input  bus_access_t req_access,
    output logic        busy
);

  assign busy = (req_access != kIdle);

endmodule

// ---------------------------------------------------------------------------
// G-077 GOOD: 向量 typedef 声明在设计级包中，供多个模块复用。
// ---------------------------------------------------------------------------
package address_pkg;

  parameter int AddrWidth = 32;

  typedef logic [AddrWidth-1:0] addr_t;

endpackage

module vector_typedef_example (
    input  logic               clk,
    input  address_pkg::addr_t addr_in,
    output address_pkg::addr_t addr_out
);

  always_ff @(posedge clk) addr_out <= addr_in;

endmodule
