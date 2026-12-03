// Google Verilog Style Guide —— UVM（12_uvm）正例
//
// Coverage: G-116 G-117 G-119 G-121 G-122
// Language: SystemVerilog-2017（UVM 1.2 宏与基类可未定义，语法必须合法）
// Verdict: GOOD —— 每处标记都示范推荐写法。
// Expected review findings: 无。

`timescale 1ns/1ps

package uvm_example_good_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // G-121 GOOD: 派生自 uvm_object 的类，name 默认值为 ""。
  class foo_item extends uvm_object;
    rand bit [31:0] data;

    `uvm_object_utils(foo_item)

    function new(string name = "");
      super.new(name);
    endfunction
  endclass

  // G-121 GOOD: 派生自 uvm_component 的类，构造函数不带任何默认值。
  class foo_driver extends uvm_driver #(foo_item);
    `uvm_component_utils(foo_driver)

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction

    // G-116 GOOD: 重写 build_phase 时先调用父类实现。
    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
    endfunction

    virtual task run_phase(uvm_phase phase);
      super.run_phase(phase);
      forever begin
        seq_item_port.get_next_item(req);
        // G-117 GOOD: 只用 uvm_info / uvm_error / uvm_fatal 报告消息。
        `uvm_info("DRV", $sformatf("drive 0x%0h", req.data), UVM_HIGH)
        if (req.data == 32'hdead_beef) begin
          `uvm_error("DRV", "reserved value was driven")
        end
        if ($isunknown(req.data)) begin
          `uvm_fatal("DRV", "undefined data reached the driver")
        end
        seq_item_port.item_done();
      end
    endtask
  endclass

  class base_test extends uvm_test;
    `uvm_component_utils(base_test)

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
    endfunction
  endclass

  class my_test extends base_test;
    `uvm_component_utils(my_test)

    foo_driver drv_h;
    foo_item   items[4];

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction

    // G-116 GOOD: 用户自定义基类（base_test）重写的 phase 必须调用 super。
    virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      // G-119 GOOD: 使用 type_id::create()，保留 factory 覆盖能力。
      drv_h = foo_driver::type_id::create("drv_h", this);
      foreach (items[i]) begin
        items[i] = foo_item::type_id::create($sformatf("items[%0d]", i));
      end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
    endfunction

    virtual task run_phase(uvm_phase phase);
      super.run_phase(phase);
      phase.raise_objection(this);
      #100;
      phase.drop_objection(this);
    endtask
  endclass
endpackage

// G-122 GOOD: run_test() 不带参数，测试名由 +UVM_TESTNAME 指定。
module tb_top_good;
  initial begin
    run_test();
  end
endmodule
