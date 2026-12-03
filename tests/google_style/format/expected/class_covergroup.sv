// Google Verilog Style Guide: parameterized-type-spacing, expand-coverpoints, tabular-alignment.
class class_covergroup #(
    int unsigned Width = 8
);
  int unsigned                  num_samples;
  bit                           enabled;
  logic                         clk;
  logic             [Width-1:0] last_value;
  rand int unsigned             value;

  constraint dist_c {
    value dist {
      0 := 1,
      1 := 2,
      2 := 3
    };
  }

  covergroup cg_value(ref logic [Width-1:0] value) @(posedge clk);
    option.per_instance = 1;
    cp_value: coverpoint value {
      bins low = {[0 : 'h3f]};
      bins mid = {['h40 : 'h7f]};
      bins high = {['h80 : 'hbf]};
      bins top = {['hc0 : 'hff]};
    }
  endgroup : cg_value

  function new();
    num_samples = 0;
    enabled     = 1'b1;
    cg_value    = new(last_value);
  endfunction : new

  task capture(logic [Width-1:0] value);
    last_value = value;
    num_samples++;
    cg_value.sample();
  endtask : capture
endclass : class_covergroup
