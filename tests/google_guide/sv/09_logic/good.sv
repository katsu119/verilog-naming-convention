// Coverage: G-085, G-086, G-087, G-088, G-089, G-092, G-093, G-094, G-095
//           (Google Verilog Style Guide: "时序逻辑" / sequential logic).
// Language: SystemVerilog-2017.
// Verdict: GOOD. Every snippet follows the rule named in its comment.
// Expected review findings: none.

// G-095 GOOD: one project-wide timescale is declared once for the file, and
// every non-zero delay in non-synthesizable code carries a time unit.
`timescale 1ns / 1ps

// G-086 GOOD: standard clocked block - always_ff, one register, and only
// non-blocking assignments.
// G-087 GOOD: no #delay appears anywhere in this synthesizable module.
// G-092 GOOD: signed operands are combined only through signed structures.
// G-093 GOOD: the 16-bit result is produced by an explicit widening, never by
// an implicit truncation.
module signed_accumulator (
    input  logic               clk,
    input  logic               rst,
    input  logic signed [7:0]  sample,
    input  logic               incr,
    input  logic               load,
    output logic signed [15:0] acc
);

  logic signed [15:0] acc_next;

  // G-092 GOOD: the unsigned 'incr' is cast to signed before it is added to a
  // signed value, so the sign of 'acc' is preserved.
  always_comb begin
    acc_next = acc + signed'({1'b0, incr});
    if (load) begin
      // G-093 GOOD: both sides are signed, so the assignment sign-extends the
      // 8-bit 'sample' to 16 bits without any hand-written replication.
      acc_next = sample;
    end
  end

  always_ff @(posedge clk) begin
    if (rst) begin
      acc <= 16'sd0;
    end else begin
      acc <= acc_next;
    end
  end

endmodule

// G-092 GOOD: arithmetic right shift uses >>> so the sign bit is replicated.
module signed_halver (
    input  logic signed [7:0] value,
    output logic signed [7:0] halved
);

  assign halved = value >>> 1;

endmodule

// G-085 GOOD: no latch is inferred - every output gets a default value before
// the case statement, and the case covers all remaining branches.
module flag_decoder (
    input  logic [1:0] sel,
    output logic       flag_a,
    output logic       flag_b,
    output logic       flag_c
);

  always_comb begin
    flag_a = 1'b0;
    flag_b = 1'b0;
    flag_c = 1'b0;
    unique case (sel)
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

// G-089 GOOD: states come from an enum, and the FSM is split into one
// combinational block (next state and outputs) and one clocked block (state).
module frame_reader (
    input  logic       clk,
    input  logic       rst,
    input  logic       frame_start,
    input  logic       frame_end,
    output logic       busy
);

  typedef enum logic [1:0] {
    kIdle,
    kFrameStart,
    kData,
    kFrameEnd
  } fsm_state_t;

  fsm_state_t state, state_next;

  always_comb begin
    state_next = state;
    busy = 1'b0;
    unique case (state)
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

  // G-086 GOOD: the state register only latches state_next.
  always_ff @(posedge clk) begin
    if (rst) begin
      state <= kIdle;
    end else begin
      state <= state_next;
    end
  end

endmodule

// G-093 GOOD: the literal is explicitly sized and the widening is written out.
module byte_to_word (
    input  logic [7:0]  byte_in,
    output logic [15:0] word_out
);

  assign word_out = {8'b0000_0000, byte_in};

endmodule

// G-094 GOOD: the subexpressions are explicitly sized with a cast, instead of
// relying on the 1-bit self-determined width of "en_a << 3".
module bitmap_cast (
    input  logic       en_a,
    input  logic       en_b,
    output logic [7:0] en_bitmap
);

  assign en_bitmap = {4'(en_a << 3), 4'(en_b << 3)};

endmodule

// G-094 GOOD: alternative form - the subexpressions are split into explicitly
// sized intermediate results.
module bitmap_named (
    input  logic       en_a,
    input  logic       en_b,
    output logic [7:0] en_bitmap
);

  logic [3:0] en_a_bitmap;
  logic [3:0] en_b_bitmap;

  assign en_a_bitmap = en_a << 3;
  assign en_b_bitmap = en_b << 3;
  assign en_bitmap = {en_a_bitmap, en_b_bitmap};

endmodule

// G-088 GOOD: non-synthesizable delays always carry a time unit; only #0 is
// allowed without one.
module delay_unit_tb;

  logic d;
  logic q;
  int   wait_in_ns;

  initial begin
    d = 1'b1;
    q <= #10ns d;
    wait_in_ns = 5;
    #(wait_in_ns * 1ns);
    #0;
    $display("q=%b", q);
  end

endmodule
