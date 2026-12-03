// Google Verilog Style Guide: generate-constructs.
// GOOD: generate blocks are labeled with the "gen_" prefix, genvar is
// declared inline, there is no generate/endgenerate region and no
// floating begin-end block.
module generate_example (
    input  logic       clk,
    input  logic [3:0] d,
    output logic [3:0] q,
    output logic       q_upper
);

  for (genvar i = 0; i < 4; i++) begin : gen_bits
    assign q[i] = d[i];
  end

  if (1) begin : gen_upper
    assign q_upper = d[3];
  end else begin : gen_lower
    assign q_upper = d[0];
  end

endmodule
