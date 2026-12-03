// Google Verilog Style Guide —— UVM（12_uvm）正例，Verilog-2001 表达
//
// Coverage: G-116 G-117 G-119 G-121 G-122（全部 N/A）
// Language: Verilog-2001
// Verdict: N/A —— UVM 是 SystemVerilog 类库，Verilog-2001 无法表达本节条目。
// Expected review findings: 无（本文件不含可检查的 RTL）。
//
// G-116 N/A: 需要 UVM phase 方法与类继承，Verilog-2001 无 class/phase 概念。
// G-117 N/A: 需要 UVM 日志宏，Verilog-2001 无 UVM 环境。
// G-119 N/A: 需要 type_id::create() 与 uvm_object/uvm_component，Verilog-2001 无类。
// G-121 N/A: 需要 UVM 类构造函数默认参数，Verilog-2001 无类与构造语义。
// G-122 N/A: 需要 run_test()，Verilog-2001 无 UVM 测试执行入口。
//
// 正例请见 tests/google_guide/sv/12_uvm/good.sv。
