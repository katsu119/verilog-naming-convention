// Google Verilog Style Guide: tabular-alignment, dimension-spacing.
module declaration_alignment (
    input wire        clk,
    input wire [11:0] din
);

  typedef struct packed {
    logic [7:0]  addr;
    logic [31:0] data;
    logic        valid;
  } packet_t;

  typedef union packed {
    logic [39:0] raw;
    packet_t     fields;
  } packet_u;

  typedef enum logic [1:0] {
    kIdle = 2'd0,
    kRun  = 2'd1,
    kStop = 2'd2
  } state_e;

  logic    [7:0] short_name;
  wire     [7:0] mid_name;
  logic    [7:0] much_longer_name;
  packet_t       pkt;
  packet_u       upkt;
  logic          flag;
  state_e        state;
  logic    [3:0] selected;

  wire [3:0] a, b, c;

  assign {a, b, c}   = din[3:0] ^ {3{clk}};
  assign pkt.addr    = short_name;
  assign pkt.data    = much_longer_name[7:0];
  assign pkt.valid   = flag;
  assign upkt.fields = pkt;
  assign flag        = mid_name[0];
  assign selected    = din[3+:4];

endmodule
