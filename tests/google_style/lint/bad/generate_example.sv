// Google Verilog Style Guide: generate-constructs.
// BAD: covers every generate/structural rule in this fixture set:
// legacy generate region, separate genvar declaration, a begin block
// inside a generate region, missing generate labels, wrong label prefix
// and a floating begin-end block at module level.
module generate_example (
    input  logic       clk,
    input  logic [3:0] d,
    output logic [3:0] q
);

  genvar i;

  generate
    begin : gen_bare
      assign q[2] = d[2];
    end

    for (i = 0; i < 4; i = i + 1) begin : bad_label
      assign q[i] = d[i];
    end
  endgenerate

  if (1) begin
    assign q[0] = d[0];
  end

  begin : floating_block
    assign q[1] = d[1];
  end

endmodule
