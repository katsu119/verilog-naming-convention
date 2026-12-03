// Google Verilog Style Guide —— UVM（12_uvm）反例，Verilog-2001 表达
//
// Coverage: G-116 G-117 G-119 G-121 G-122（全部 N/A）
// Language: Verilog-2001
// Verdict: N/A —— UVM 是 SystemVerilog 类库，Verilog-2001 无法构造本节反例。
// Expected review findings: 无（本文件不含可检查的 RTL）。
//
// G-116 N/A: 无 class/phase 方法，无法构造"重写 phase 未调用 super"的反例。
// G-117 N/A: 无 UVM 日志宏，无法构造 uvm_warning/$display 日志反例。
// G-119 N/A: 无 uvm_object/uvm_component，无法构造 new() 绕过 factory 的反例。
// G-121 N/A: 无类构造函数，无法构造默认参数错误的反例。
// G-122 N/A: 无 run_test()，无法构造传参调用反例。
//
// 反例请见 tests/google_guide/sv/12_uvm/bad.sv。
