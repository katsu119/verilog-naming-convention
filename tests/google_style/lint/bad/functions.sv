// Google Verilog Style Guide: function-task-explicit-lifetime, function-task-argument-types.
// BAD: function/task rules -- missing lifetime and parameter types.
module functions;
  function int add_one(value);
    return value + 1;
  endfunction

  task incr(value);
    value = value + 1;
  endtask
endmodule
