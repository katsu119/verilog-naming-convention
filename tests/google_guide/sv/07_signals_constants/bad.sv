// ============================================================================
// Google Verilog Style Guide — 07 端口、信号与常量（反例）
// Coverage: G-067, G-068, G-070, G-072, G-075, G-076, G-077
// Language: SystemVerilog-2017
// Verdict: BAD — 每个示例故意违反对应条目，语法保持合法。
// Expected review findings:
//   G-067 undeclared_signal 未声明，被隐式推断为线网
//   G-068 使用 2 态 bit，并在可综合路径中不必要地混用 wire
//   G-070 输入端口 d 被赋予默认值 1'b0
//   G-072 直接使用魔法数字 32'd86400
//   G-075 union 成员名缺少 as_ 前缀
//   G-076 枚举类型名缺少 _t/_e 后缀，枚举值未使用 kCamelCase
//   G-077 为一次性使用的向量定义局部 typedef
// ============================================================================

// ---------------------------------------------------------------------------
// G-067 BAD: undeclared_signal 从未声明，依赖隐式线网。
// ---------------------------------------------------------------------------
module implicit_net_bad (
    input  logic       clk,
    input  logic [7:0] a,
    output logic [7:0] y
);

  assign y = a & undeclared_signal;

endmodule

// ---------------------------------------------------------------------------
// G-068 BAD: 使用 2 态 bit 表示 RTL 信号，并混用不必要的 wire。
// ---------------------------------------------------------------------------
module logic_usage_bad (
    input  logic [7:0] a,
    output logic [7:0] y
);

  bit  [7:0] two_state_value;
  bit  [7:0] another_two_state_value;
  wire [7:0] mixed_wire;

  assign two_state_value       = a;
  assign mixed_wire            = two_state_value;
  assign y                     = mixed_wire + another_two_state_value;

endmodule

// ---------------------------------------------------------------------------
// G-070 BAD: 输入端口 d 被赋予默认值。
// ---------------------------------------------------------------------------
module port_default_bad (
    input  logic       clk,
    input  logic       d = 1'b0,
    output logic [7:0] q
);

  always_ff @(posedge clk) q <= {q[6:0], d};

endmodule

// ---------------------------------------------------------------------------
// G-072 BAD: 直接使用未命名的数值常量 32'd86400。
// ---------------------------------------------------------------------------
module magic_number_bad (
    input  logic [31:0] elapsed_s,
    output logic        day_elapsed
);

  assign day_elapsed = (elapsed_s >= 32'd86400);

endmodule

// ---------------------------------------------------------------------------
// G-075 BAD: union 成员名缺少 as_ 前缀。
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
  read_id_t  read_id;
  write_id_t write_id;
} id_t;

module union_member_bad (
    input  id_t       cmd,
    output write_id_t write_id
);

  assign write_id = cmd.write_id;

endmodule

// ---------------------------------------------------------------------------
// G-076 BAD: 枚举类型名 bus_access 缺少 _t/_e 后缀，枚举值不是 kCamelCase。
// ---------------------------------------------------------------------------
typedef enum logic [1:0] {
  Write,
  Read,
  Error
} bus_access;

module enum_bad (
    input  bus_access req_access,
    output logic      busy
);

  assign busy = (req_access != Write);

endmodule

// ---------------------------------------------------------------------------
// G-077 BAD: 为仅在模块内使用一次的向量定义局部 typedef。
// ---------------------------------------------------------------------------
module vector_typedef_bad (
    input  logic [7:0] data_in,
    output logic [7:0] data_out
);

  typedef logic [7:0] local_data_t;

  local_data_t local_data;

  assign local_data = data_in;
  assign data_out   = local_data;

endmodule
