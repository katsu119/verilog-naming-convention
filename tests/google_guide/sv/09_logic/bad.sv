// Coverage: G-085, G-086, G-087, G-088, G-089, G-092, G-093, G-094, G-095
//           (Google Verilog Style Guide: "时序逻辑" / sequential logic).
// Language: SystemVerilog-2017.
// Verdict: BAD. Every snippet violates the rule named in its comment; the file
//          stays syntactically valid so that parsers and tools can read it.
// Expected review findings:
//   * G-085: incomplete combinational assignment infers a latch.
//   * G-086: clocked block uses "always" and a blocking assignment.
//   * G-087: #delay inside a synthesizable module.
//   * G-088: non-synthesizable delays without a time unit.
//   * G-089: FSM built from integer parameters in a single clocked process.
//   * G-092: signed and unsigned operands mixed without a cast, and ">>" used
//     on a signed value.
//   * G-093: truncated assignment and implicitly zero-extended literal.
//   * G-094: concatenation of implicitly sized shift subexpressions.
//   * G-095: no timescale declared, and delays use inconsistent units.
// Note: this file intentionally declares no `timescale directive (G-095).

// G-085 BAD: 'y' is not assigned on every path and the case has no default,
// so synthesis infers a latch that holds the previous value.
module glitch_filter_bad (
    input  logic       a,
    input  logic       b,
    input  logic [1:0] sel,
    output logic       y
);

  always @* begin
    case (sel)
      2'd0: y = a;
      2'd1: y = b;
    endcase
  end

endmodule

// G-086 BAD: the clocked block uses "always" instead of the standard clocked
// form, and it assigns the register with a blocking assignment.
module register_format_bad (
    input  logic clk,
    input  logic rst,
    input  logic d,
    output logic q
);

  always @(posedge clk) begin
    if (rst) begin
      q = 1'b0;
    end else begin
      q = d;
    end
  end

endmodule

// G-087 BAD: a synthesizable design module must not model delay at all.
module delay_in_rtl_bad (
    input  logic a,
    input  logic b,
    output logic y
);

  assign #2 y = a & b;

endmodule

// G-088 BAD: neither delay carries a time unit, so their meaning depends on
// whatever timescale the tool happens to inherit.
module delay_unit_bad_tb;

  logic d;
  logic q;
  int   wait_in_ns;

  initial begin
    d = 1'b1;
    q <= #10 d;
    wait_in_ns = 5;
    #wait_in_ns;
    $display("q=%b", q);
  end

endmodule

// G-089 BAD: states are plain integers instead of an enum, and the whole FSM
// lives in one clocked process instead of a combinational plus a clocked block.
module frame_reader_bad (
    input  logic       clk,
    input  logic       rst,
    input  logic       frame_start,
    output logic       busy
);

  localparam logic [1:0] kIdle       = 2'd0;
  localparam logic [1:0] kFrameStart = 2'd1;
  localparam logic [1:0] kData       = 2'd2;

  logic [1:0] state;

  always_ff @(posedge clk) begin
    if (rst) begin
      state <= kIdle;
      busy <= 1'b0;
    end else begin
      case (state)
        kIdle: begin
          busy <= 1'b0;
          if (frame_start) begin
            state <= kFrameStart;
          end
        end
        kFrameStart: begin
          busy <= 1'b1;
          state <= kData;
        end
        default: begin
          state <= kIdle;
          busy <= 1'b0;
        end
      endcase
    end
  end

endmodule

// G-092 BAD: mixing a signed value with an unsigned operand turns the whole
// expression unsigned, and ">>" shifts a zero into a signed value.
module signed_mix_bad (
    input  logic signed [7:0]  sample,
    input  logic               incr,
    input  logic signed [7:0]  offset,
    output logic signed [15:0] sum,
    output logic signed [7:0]  halved
);

  always_comb begin
    sum = sample + incr;
  end

  always_comb begin
    halved = offset >> 1;
  end

endmodule

// G-093 BAD: the 8-bit sum is truncated into a 4-bit output, and a 2-bit
// literal is implicitly zero-extended to 8 bits.
module width_bad (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [3:0] nibble,
    output logic [7:0] byte_out
);

  assign nibble = a + b;
  assign byte_out = 2'd2;

endmodule

// G-094 BAD: each shift subexpression has a self-determined width of one bit,
// so the concatenation always evaluates to zero.
module bitmap_bad (
    input  logic       en_a,
    input  logic       en_b,
    output logic [7:0] en_bitmap
);

  assign en_bitmap = {(en_a << 4), (en_b << 4)};

endmodule

// G-095 BAD: no timescale is declared for the file, and the delays below mix
// nanosecond and picosecond units in an ad-hoc way.
module mixed_timescale_bad_tb;

  logic d;

  initial begin
    #5ns d = 1'b1;
    #200ps d = 1'b0;
    $display("d=%b", d);
  end

endmodule
