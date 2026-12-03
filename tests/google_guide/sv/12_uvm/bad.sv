// Google Verilog Style Guide —— UVM（12_uvm）反例
//
// Coverage: G-116 G-117 G-119 G-121 G-122
// Language: SystemVerilog-2017（UVM 1.2 宏与基类可未定义，语法必须合法）
// Verdict: BAD —— 每处标记都故意违反对应条目，语法本身仍然合法。
// Expected review findings:
//   G-116 重写 build_phase/run_phase 时没有调用 super.<phase>(phase)；
//   G-117 使用被禁止的 `uvm_warning 与 $display；
//   G-119 直接 new() 创建 component/object，绕过 factory；
//   G-121 uvm_object 的 name 默认值非空，uvm_component 的 name/parent 却带默认值；
//   G-122 向 run_test() 传入了测试名。

`timescale 1ns/1ps

package uvm_example_bad_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // G-121 BAD: uvm_object 的 name 默认值不是 ""。
  class foo_item extends uvm_object;
    rand bit [31:0] data;

    `uvm_object_utils(foo_item)

    function new(string name = "foo_item");
      super.new(name);
    endfunction
  endclass

  // G-121 BAD: uvm_component 的构造函数给了默认值。
  class foo_driver extends uvm_driver #(foo_item);
    `uvm_component_utils(foo_driver)

    function new(string name = "foo_driver", uvm_component parent = null);
      super.new(name, parent);
    endfunction

    // G-116 BAD: 重写 build_phase 却没有调用 super.build_phase(phase)。
    virtual function void build_phase(uvm_phase phase);
      // 缺少 super.build_phase(phase)，父类配置会被跳过。
    endfunction

    virtual task run_phase(uvm_phase phase);
      forever begin
        seq_item_port.get_next_item(req);
        // G-117 BAD: 使用 uvm_warning 与 $display 记录消息。
        `uvm_warning("DRV", "maybe wrong")
        $display("Debug: data=%0d", req.data);
        seq_item_port.item_done();
      end
    endtask
  endclass

  class my_test extends uvm_test;
    `uvm_component_utils(my_test)

    foo_driver drv_h;
    foo_item   item_h;

    function new(string name, uvm_component parent);
      super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
      // G-116 BAD: 没有调用 super.build_phase(phase)。
      // G-119 BAD: 直接用 new() 创建，factory 覆盖失效。
      drv_h  = new("drv_h", this);
      item_h = new("item_h");
    endfunction

    virtual task run_phase(uvm_phase phase);
      // G-116 BAD: 重写 run_phase 未调用 super.run_phase(phase)。
      phase.raise_objection(this);
      #100;
      phase.drop_objection(this);
    endtask
  endclass
endpackage

// G-122 BAD: 把测试名硬编码传给 run_test()。
module tb_top_bad;
  initial begin
    run_test("my_test");
  end
endmodule
