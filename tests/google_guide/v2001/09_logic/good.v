// Coverage: G-085, G-086, G-087, G-088, G-089, G-092, G-093, G-094, G-095
//           (Google Verilog Style Guide: "时序逻辑" / sequential logic).
// Language: Verilog-2001 (IEEE 1364-2001).
// Verdict: GOOD.
// N/A notes:
//   * G-089: Verilog-2001 has no "typedef enum"; the closest expressible form
//     is parameter-encoded states feeding the same two-process split, shown in
//     frame_reader below.
//   * G-094: the sized-cast form (4'(...)) is SystemVerilog-only; only the
//     intermediate-variable form is expressible and is shown below.
// Expected review findings: none.

// G-095 GOOD: one project-wide timescale is declared once for the file, and
// every non-zero delay in non-synthesizable code carries a time unit.
`timescale 1ns / 1ps

// G-086 GOOD: Verilog-2001 has no always_ff; the standard clocked form is
// always @(posedge clk) with only non-blocking assignments.
// G-087 GOOD: no #delay appears anywhere in this synthesizable module.
// G-092 GOOD: signed operands are combined only after an explicit $signed
// conversion.
// G-093 GOOD: the 16-bit result is produced by an explicit widening, never by
// an implicit truncation.
module signed_accumulator (
    input  wire               clk,
    input  wire               rst,
    input  wire signed [7:0]  sample,
    input  wire               incr,
    input  wire               load,
    output reg  signed [15:0] acc
);

  reg signed [15:0] acc_next;

  always @* begin
    acc_next = acc + $signed({1'b0, incr});
    if (load) begin
      // G-093 GOOD: both sides are signed, so the 8-bit 'sample' is
      // sign-extended to 16 bits without hand-written replication.
      acc_next = sample;
    end
  end

  always @(posedge clk) begin
    if (rst) begin
      acc <= 16'sd0;
    end else begin
      acc <= acc_next;
    end
  end

endmodule

// G-092 GOOD: arithmetic right shift uses >>> so the sign bit is replicated.
module signed_halver (
    input  wire signed [7:0] value,
    output wire signed [7:0] halved
);

  assign halved = value >>> 1;

endmodule

// G-085 GOOD: no latch is inferred - every output gets a default value before
// the case statement, and the case covers all remaining branches.
module flag_decoder (
    input  wire [1:0] sel,
    output reg        flag_a,
    output reg        flag_b,
    output reg        flag_c
);

  always @* begin
    flag_a = 1'b0;
    flag_b = 1'b0;
    flag_c = 1'b0;
    case (sel)
      2'd0: flag_a = 1'b1;
      2'd1: flag_b = 1'b1;
      2'd2: flag_c = 1'b1;
      default: begin
        flag_a = 1'b0;
        flag_b = 1'b0;
        flag_c = 1'b0;
      end
    endcase
  end

endmodule

// G-089 GOOD: Verilog-2001 equivalent - states are encoded with parameters and
// the FSM is split into one combinational block (next state and outputs) and
// one clocked block (state register).
module frame_reader (
    input  wire clk,
    input  wire rst,
    input  wire frame_start,
    input  wire frame_end,
    output reg  busy
);

  localparam [1:0] kIdle       = 2'd0;
  localparam [1:0] kFrameStart = 2'd1;
  localparam [1:0] kData       = 2'd2;
  localparam [1:0] kFrameEnd   = 2'd3;

  reg [1:0] state;
  reg [1:0] state_next;

  always @* begin
    state_next = state;
    busy = 1'b0;
    case (state)
      // kIdle: wait for the beginning of a frame.
      kIdle: begin
        if (frame_start) begin
          state_next = kFrameStart;
        end
      end
      // kFrameStart: hold busy while the frame header is consumed.
      kFrameStart: begin
        busy = 1'b1;
        state_next = kData;
      end
      // kData: stream payload until the end of the frame is seen.
      kData: begin
        busy = 1'b1;
        if (frame_end) begin
          state_next = kFrameEnd;
        end
      end
      // kFrameEnd: release busy and return to idle.
      kFrameEnd: begin
        state_next = kIdle;
      end
      default: begin
        state_next = kIdle;
        busy = 1'b0;
      end
    endcase
  end

  always @(posedge clk) begin
    if (rst) begin
      state <= kIdle;
    end else begin
      state <= state_next;
    end
  end

endmodule

// G-093 GOOD: the literal is explicitly sized and the widening is written out.
module byte_to_word (
    input  wire [7:0]  byte_in,
    output wire [15:0] word_out
);

  assign word_out = {8'b0000_0000, byte_in};

endmodule

// G-094 GOOD: the shift subexpressions are split into explicitly sized
// intermediate results instead of relying on their 1-bit implicit width.
module bitmap_named (
    input  wire       en_a,
    input  wire       en_b,
    output wire [7:0] en_bitmap
);

  wire [3:0] en_a_bitmap;
  wire [3:0] en_b_bitmap;

  assign en_a_bitmap = en_a << 3;
  assign en_b_bitmap = en_b << 3;
  assign en_bitmap = {en_a_bitmap, en_b_bitmap};

endmodule

// G-088 GOOD: non-synthesizable delays always carry a time unit; only #0 is
// allowed without one.
module delay_unit_tb;

  reg d;
  reg q;
  integer wait_in_ns;

  initial begin
    d = 1'b1;
    q <= #10ns d;
    wait_in_ns = 5;
    #(wait_in_ns * 1ns);
    #0;
    $display("q=%b", q);
  end

endmodule
