// Google Verilog Style Guide: uvm-naming, uvm-logging, uvm-macro-semicolon.
// GOOD: UVM 对象命名、日志宏与宏分号约定。
module uvm;
  class my_agent extends uvm_component;
    my_agent my_agent_h;

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction : new

    function void build_phase(uvm_phase phase);
      my_agent_h = my_agent::type_id::create("my_agent_h", this);
    endfunction : build_phase

    task run_phase(uvm_phase phase);
      `uvm_info("my_agent", "Running", UVM_LOW)
      `uvm_do(my_seq)
    endtask : run_phase
  endclass : my_agent
endmodule : uvm
