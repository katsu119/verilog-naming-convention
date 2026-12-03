// Google Verilog Style Guide: line-length, redundant-semicolons, line-continuation.
// GOOD: 行长度、续行写法与文件结尾格式符合规范。
module formatting;
  logic start_signal;

  function automatic string describe();
    return {"a really long ",
            "long long quoted string"};
  endfunction : describe

  initial begin : run_block
    start_signal = 1'b1;
  end : run_block
endmodule : formatting
