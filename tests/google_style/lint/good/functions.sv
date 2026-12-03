// Google Verilog Style Guide: function-task-explicit-lifetime, function-task-argument-types.
// GOOD: function/task rules -- explicit lifetime and parameter types.
module functions;
  function automatic int add_one(input int value);
    return value + 1;
  endfunction

  task automatic incr(inout int value);
    value = value + 1;
  endtask

  initial begin
    int x;
    x = add_one(1);
    incr(x);
  end
endmodule
