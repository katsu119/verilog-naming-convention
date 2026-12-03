// Google Verilog Style Guide: uvm-naming, uvm-logging, uvm-macro-semicolon.
// BAD: UVM 命名不匹配、使用被禁用的 `uvm_warning、日志宏后加分号。
module uvm;
  class my_agent extends uvm_component;
    my_agent my_agent_h;

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction : new

    function void build_phase(uvm_phase phase);
      my_agent_h = my_agent::type_id::create("wrong_name", this);
      `uvm_warning("my_agent", "Incorrect condition, maybe")
    endfunction : build_phase

    task run_phase(uvm_phase phase);
      `uvm_info("my_agent", "Running", UVM_LOW);
    endtask : run_phase
  endclass : my_agent
endmodule : uvm
