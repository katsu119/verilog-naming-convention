# Google Verilog Style Guide 覆盖率与差距分析

> 口径：以 `verilogguide.zh-CN.md` 中带 `<span class="Summary">` 的规范条目为单位，共 **122** 条；其中 4 条为背景/术语/模板/章节概述，不计入可检查项。

## 总体结果

| 状态 | 数量 | 占可检查项（118） |
| --- | ---: | ---: |
| 完全自动（lint/formatter 可强制） | 34 | 28.8% |
| 部分自动（覆盖部分构造/场景） | 16 | 13.6% |
| 仅人工评审 | 68 | 57.6% |
| 不适用/信息性 | 4 | — |
| **至少部分自动** | **50** | **42.4%** |

> 说明：一个 Summary 条目可能包含多条细则（例如“命名概览”包含 10 多种构造的命名要求），因此“条目级”百分比会低估规则级覆盖。真正的设计类条目（CDC、FSM、flow control、延迟建模等）本身就不适合 lint，只能人工评审。

> **示例语料状态**：84 条 M/P 条目已经在 [../google_guide/](../google_guide/) 中提供 SystemVerilog / Verilog-2001 正反例（18 条 Verilog-2001 无法表达，标为 N/A）。本报告衡量的是“能否自动检查”，**有示例不等于可自动检查**，因此下面的覆盖率不因示例补齐而改变。

## 分章覆盖

| 章节 | 条目数 | 完全自动 | 部分自动 | 仅人工 | 不适用 | 自动化率（含部分） |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 基础 | 4 | 0 | 1 | 1 | 2 | 50% |
| 文件约定 | 7 | 1 | 1 | 4 | 1 | 33% |
| 美观与格式 | 25 | 17 | 5 | 3 | 0 | 88% |
| 命名约定 | 11 | 0 | 2 | 9 | 0 | 18% |
| 预处理指令与 pragma | 11 | 1 | 0 | 10 | 0 | 9% |
| 模块与包 | 8 | 1 | 3 | 4 | 0 | 50% |
| 端口、信号与常量 | 11 | 4 | 1 | 6 | 0 | 45% |
| 函数与任务 | 6 | 2 | 0 | 4 | 0 | 33% |
| 时序/组合逻辑 | 12 | 3 | 2 | 7 | 0 | 42% |
| 设计约定 | 8 | 0 | 0 | 8 | 0 | 0% |
| 验证 | 12 | 3 | 0 | 8 | 1 | 27% |
| UVM | 7 | 2 | 1 | 4 | 0 | 43% |

## 逐条明细

| # | 章节 | 条目 | 状态 | 检查手段 | 说明 |
| ---: | --- | --- | --- | --- | --- |
| 1 | 基础 | 风格指南例外 | 仅人工 | waiver 注释 | 例外理由需人工判断，可用 waiver 注释记录 |
| 2 | 基础 | 使用哪种 Verilog | 部分自动 | verible-verilog-syntax | 解析器支持 SV-2017，但无规则强制语言版本 |
| 3 | 基础 | 那 VHDL 呢？ | 不适用/信息性 | — | 背景说明，不是可检查规则 |
| 4 | 基础 | 可复用 IP | 不适用/信息性 | — | 术语定义 |
| 5 | 文件约定 | 文件扩展名 | 部分自动 | module-filename / package-filename | 间接要求 .sv/.svh；未单独检查扩展名 |
| 6 | 文件约定 | 文件名 | 完全自动 | module-filename, package-filename | 模块/包名与文件名一致；只覆盖一个设计元素 |
| 7 | 文件约定 | 标准设计文件 | 仅人工 | — | [design]_top.sv / [design]_pkg.sv 命名无规则 |
| 8 | 文件约定 | 文件结构 | 仅人工 | — | 头部注释/声明/实现顺序无规则 |
| 9 | 文件约定 | 头部注释 | 仅人工 | — | 文件头注释无规则 |
| 10 | 文件约定 | 基本模板 | 不适用/信息性 | — | 示例模板 |
| 11 | 文件约定 | 生成的代码 | 仅人工 | — | 生成代码的可重现性无规则 |
| 12 | 美观与格式 | 字符 | 部分自动 | verible-verilog-format (line_terminator=LF) | LF 可强制；ASCII 字符无检查 |
| 13 | 美观与格式 | POSIX 文件结尾 | 完全自动 | posix-eof |  |
| 14 | 美观与格式 | 行长度 | 完全自动 | line-length (100) + formatter column_limit |  |
| 15 | 美观与格式 | 不使用制表符 | 完全自动 | no-tabs + formatter |  |
| 16 | 美观与格式 | 不留行尾空格 | 完全自动 | no-trailing-spaces + formatter |  |
| 17 | 美观与格式 | 不写多余的分号 | 部分自动 | forbid-consecutive-null-statements, suspicious-semicolon | 覆盖连续空语句和可疑分号；普通多余分号不全 |
| 18 | 美观与格式 | 起止结构 | 仅人工 | — | 单行可省略 begin/end，语境外无法可靠判断；explicit-begin 会误报 |
| 19 | 美观与格式 | 缩进 | 完全自动 | formatter indentation_spaces=2 | golden 测试覆盖 |
| 20 | 美观与格式 | 预处理指令 | 完全自动 | formatter preprocessor-indentation | golden 测试覆盖 |
| 21 | 美观与格式 | 关键字周围的空格 | 完全自动 | formatter keyword spacing | golden 测试覆盖 |
| 22 | 美观与格式 | 二元运算符周围的空格 | 完全自动 | formatter binary operator spacing | golden 测试覆盖 |
| 23 | 美观与格式 | 逗号分隔的列表 | 完全自动 | formatter comma spacing | golden 测试覆盖 |
| 24 | 美观与格式 | 表格化对齐 | 完全自动 | formatter alignment=align | golden 测试覆盖 |
| 25 | 美观与格式 | 参数化类型 | 完全自动 | formatter parameterized type spacing | golden 测试覆盖 |
| 26 | 美观与格式 | 标签 | 完全自动 | formatter label spacing | golden 测试覆盖 |
| 27 | 美观与格式 | 模块头部空格 | 完全自动 | formatter module-header-spacing | golden 测试覆盖 |
| 28 | 美观与格式 | 模块 instantiation 的空格 | 完全自动 | formatter module-instantiation-spacing | golden 测试覆盖 |
| 29 | 美观与格式 | 函数与任务调用 | 完全自动 | formatter function/task call spacing | golden 测试覆盖 |
| 30 | 美观与格式 | 宏调用 | 完全自动 | formatter macro call spacing | golden 测试覆盖 |
| 31 | 美观与格式 | 行续接 | 部分自动 | formatter line-continuation | 宏续行可对齐；非宏续行由 forbid-line-continuations 禁用 |
| 32 | 美观与格式 | 括号 | 部分自动 | suggest-parentheses | 只覆盖部分优先级歧义场景 |
| 33 | 美观与格式 | 归约运算符 | 部分自动 | suggest-parentheses | 归约运算与其它运算符组合仅部分覆盖 |
| 34 | 美观与格式 | 三目表达式 | 完全自动 | suggest-parentheses | 嵌套三目已验证 |
| 35 | 美观与格式 | 注释 | 仅人工 | — | 注释风格无规则 |
| 36 | 美观与格式 | 标点、拼写与语法 | 仅人工 | — | 拼写/标点无法自动检查 |
| 37 | 命名约定 | 命名概览 | 部分自动 | signal/parameter/type/enum/struct/interface/macro/constraint-name-style | 实例、函数、任务、类、枚举值、module/package 大小写未覆盖 |
| 38 | 命名约定 | 优先使用正向使能 | 部分自动 | positive-meaning-parameter-name | 只覆盖参数，不覆盖信号/端口 |
| 39 | 命名约定 | 层次一致性 | 仅人工 | — | 层次一致性需跨模块评审 |
| 40 | 命名约定 | 时钟域前缀 | 仅人工 | — | 时钟域前缀需人工 |
| 41 | 命名约定 | 流水级前缀 | 仅人工 | — | 流水级前缀需人工 |
| 42 | 命名约定 | 低电平有效信号 | 仅人工 | — | _n 低有效后缀无规则 |
| 43 | 命名约定 | 差分对 | 仅人工 | — | _p/_n 差分对无规则 |
| 44 | 命名约定 | 寄存器信号后缀 | 仅人工 | — | _next/_le 后缀无规则 |
| 45 | 命名约定 | 延迟信号后缀 | 仅人工 | — | _d 延迟后缀无规则 |
| 46 | 命名约定 | 定点信号 | 仅人工 | — | _sMpN/_uMpN 定点后缀无规则 |
| 47 | 命名约定 | 后缀的顺序 | 仅人工 | — | 后缀顺序无规则 |
| 48 | 预处理指令与 pragma | 全局宏文件 | 仅人工 | — | 全局宏文件约束无规则 |
| 49 | 预处理指令与 pragma | 宏定义 | 完全自动 | macro-name-style |  |
| 50 | 预处理指令与 pragma | 宏定义 | 仅人工 | — | 局部宏单下划线前缀无规则 |
| 51 | 预处理指令与 pragma | 标准宏 | 仅人工 | — | 标准宏使用需人工 |
| 52 | 预处理指令与 pragma | assertion 宏 | 仅人工 | — | assertion 宏库使用需人工 |
| 53 | 预处理指令与 pragma | 综合 pragma | 仅人工 | — | 综合 pragma 无规则 |
| 54 | 预处理指令与 pragma | `` `ifdef `` 指令 | 仅人工 | — | ifdef 使用限制需人工；lint 不理解条件分支 |
| 55 | 预处理指令与 pragma | 包含文件 | 仅人工 | — | 包含文件约定需人工 |
| 56 | 预处理指令与 pragma | 包含指令 | 仅人工 | — | include 使用范围需人工 |
| 57 | 预处理指令与 pragma | Include Guard | 仅人工 | — | include guard 无规则 |
| 58 | 预处理指令与 pragma | 终止编译 | 仅人工 | — | `DIE() 宏无规则 |
| 59 | 模块与包 | 模块头部定义 | 部分自动 | formatter module header | 排版可自动；是否使用 Verilog-2001 完整端口风格未检查 |
| 60 | 模块与包 | 模块名 | 仅人工 | — | [design]_top/_test 模块名无规则 |
| 61 | 模块与包 | 模块 instance 名称 | 仅人工 | — | instance 名以模块名开头无规则 |
| 62 | 模块与包 | 使用命名端口 | 部分自动 | module-port | 仅多于 1 个端口时要求命名连接 |
| 63 | 模块与包 | 参数化模块 instantiation | 部分自动 | module-parameter | 仅多于 1 个参数时要求命名参数 |
| 64 | 模块与包 | 递归 instantiation | 仅人工 | — | 递归实例化无规则 |
| 65 | 模块与包 | Generate 结构 | 完全自动 | generate-label, generate-label-prefix, legacy-* |  |
| 66 | 模块与包 | 包的依赖 | 仅人工 | verible-verilog-project file-deps | 可列出依赖，但不检查环 |
| 67 | 端口、信号与常量 | 声明所有信号 | 仅人工 | — | 隐式线网声明无规则 |
| 68 | 端口、信号与常量 | 综合时使用 `logic` | 仅人工 | — | logic/wire 选择无规则 |
| 69 | 端口、信号与常量 | 信号命名 | 完全自动 | signal-name-style |  |
| 70 | 端口、信号与常量 | 默认端口值 | 仅人工 | — | 默认端口值无规则 |
| 71 | 端口、信号与常量 | 常量 | 完全自动 | proper-parameter-declaration, explicit-parameter-storage-type |  |
| 72 | 端口、信号与常量 | 避免魔法数字 | 仅人工 | — | 魔法数字无规则 |
| 73 | 端口、信号与常量 | unpacked 顺序 | 完全自动 | unpacked-dimensions-range-ordering |  |
| 74 | 端口、信号与常量 | 声明结构体和联合体 | 完全自动 | typedef-structs-unions |  |
| 75 | 端口、信号与常量 | 联合体成员命名 | 仅人工 | — | union 成员 as_* 前缀无规则 |
| 76 | 端口、信号与常量 | 枚举 | 部分自动 | enum-name-style, typedef-enums | 类型名/typedef 自动；枚举值 kCamelCase 未覆盖 |
| 77 | 端口、信号与常量 | 向量 typedef | 仅人工 | — | 向量 typedef 适度性需人工 |
| 78 | 函数与任务 | 在函数、任务与模块之间选择 | 仅人工 | — | 函数/任务/模块选择需人工 |
| 79 | 函数与任务 | 模板 | 仅人工 | — | 函数/任务模板需人工 |
| 80 | 函数与任务 | 生命周期 | 完全自动 | explicit-function-lifetime, explicit-task-lifetime |  |
| 81 | 函数与任务 | 函数数据类型 | 仅人工 | — | 函数返回类型无规则 |
| 82 | 函数与任务 | 参数类型 | 完全自动 | explicit-function-task-parameter-type |  |
| 83 | 函数与任务 | 参数方向 | 仅人工 | — | 参数方向一致性无规则 |
| 84 | 时序/组合逻辑 | 使用非阻塞赋值 | 完全自动 | always-ff-non-blocking |  |
| 85 | 时序/组合逻辑 | 时序逻辑（锁存器） | 仅人工 | — | 锁存器推断需综合/专门工具 |
| 86 | 时序/组合逻辑 | 时序逻辑（寄存器） | 部分自动 | formatter + always-ff-non-blocking | 格式可自动；标准时序块结构未完整检查 |
| 87 | 时序/组合逻辑 | 延迟建模 | 仅人工 | — | #delay 无规则 |
| 88 | 时序/组合逻辑 | 延迟与时间单位 | 仅人工 | — | 延迟时间单位无规则 |
| 89 | 时序/组合逻辑 | 有限状态机 | 仅人工 | — | FSM 两段式结构无规则 |
| 90 | 时序/组合逻辑 | 使用 `always_comb` 或 `assign` | 完全自动 | always-comb |  |
| 91 | 时序/组合逻辑 | 使用阻塞赋值 | 完全自动 | always-comb-blocking |  |
| 92 | 时序/组合逻辑 | 有符号运算 | 仅人工 | — | 有符号运算结构无规则 |
| 93 | 时序/组合逻辑 | 位宽 | 部分自动 | truncated-numeric-literal, undersized-binary-literal | 只覆盖字面量，通用位宽检查需人工/工具 |
| 94 | 时序/组合逻辑 | 隐式确定位宽的表达式 | 仅人工 | — | 隐式位宽表达式无规则 |
| 95 | 时序/组合逻辑 | 时间尺度 | 仅人工 | — | timescale 无规则 |
| 96 | 设计约定 | flow control | 仅人工 | — | Ready/Valid 约定需人工 |
| 97 | 设计约定 | 结构体用法 | 仅人工 | — | flow control 结构体约束需人工 |
| 98 | 设计约定 | Ready/Valid | 仅人工 | — | Ready/Valid 语义需人工 |
| 99 | 设计约定 | Req/Ack | 仅人工 | — | Req/Ack 语义需人工 |
| 100 | 设计约定 | 同步 | 仅人工 | — | CDC 同步器实现需人工 |
| 101 | 设计约定 | 同步 | 仅人工 | — | CDC 时钟域分离需人工 |
| 102 | 设计约定 | 顶层实现 | 仅人工 | — | 顶层实现原则需人工 |
| 103 | 设计约定 | 寄存输入与输出 | 仅人工 | — | 输出寄存器位置需人工 |
| 104 | 验证 | 概述 | 不适用/信息性 | — | 验证章节概述 |
| 105 | 验证 | assertion | 仅人工 | — | assertion 编写需人工 |
| 106 | 验证 | 单元测试与设计者测试 | 仅人工 | — | 单元测试/设计者测试需流程保证 |
| 107 | 验证 | 约束 | 完全自动 | constraint-name-style |  |
| 108 | 验证 | Plusarg 取值赋值 | 完全自动 | plusarg-assignment |  |
| 109 | 验证 | Plusarg 命名 | 仅人工 | — | plusarg 命名无规则 |
| 110 | 验证 | 显示的数字格式 | 完全自动 | numeric-format-string-style |  |
| 111 | 验证 | 字符串格式化 | 仅人工 | — | $sformatf 使用无规则 |
| 112 | 验证 | 循环操作符 | 仅人工 | — | foreach 偏好无规则 |
| 113 | 验证 | 关联数组 | 仅人工 | — | 关联数组 [*] 无规则 |
| 114 | 验证 | Program 块 | 仅人工 | — | program 块无规则 |
| 115 | 验证 | 仿真器特定代码 | 仅人工 | — | 仿真器特定代码保护无规则 |
| 116 | UVM | Phase 方法 | 仅人工 | — | UVM phase super 调用无规则 |
| 117 | UVM | UVM 日志 | 部分自动 | forbidden-macro | 只禁用 uvm_warning，未强制仅用 info/error/fatal |
| 118 | UVM | UVM 宏分号 | 完全自动 | uvm-macro-semicolon |  |
| 119 | UVM | 创建对象与组件 | 仅人工 | — | create() API 使用无规则 |
| 120 | UVM | UVM 命名 | 完全自动 | create-object-name-match |  |
| 121 | UVM | 类构造函数默认值 | 仅人工 | — | UVM 构造函数默认值无规则 |
| 122 | UVM | 测试执行 | 仅人工 | — | run_test() 参数无规则 |
## 部分自动的条目（16 条）—— 已覆盖一部分，仍有缺口

| # | 条目 | 已覆盖 | 缺口 |
| ---: | --- | --- | --- |
| 2 | 使用哪种 Verilog | verible-verilog-syntax | 解析器支持 SV-2017，但无规则强制语言版本 |
| 5 | 文件扩展名 | module-filename / package-filename | 间接要求 .sv/.svh；未单独检查扩展名 |
| 12 | 字符 | verible-verilog-format (line_terminator=LF) | LF 可强制；ASCII 字符无检查 |
| 17 | 不写多余的分号 | forbid-consecutive-null-statements, suspicious-semicolon | 覆盖连续空语句和可疑分号；普通多余分号不全 |
| 31 | 行续接 | formatter line-continuation | 宏续行可对齐；非宏续行由 forbid-line-continuations 禁用 |
| 32 | 括号 | suggest-parentheses | 只覆盖部分优先级歧义场景 |
| 33 | 归约运算符 | suggest-parentheses | 归约运算与其它运算符组合仅部分覆盖 |
| 37 | 命名概览 | signal/parameter/type/enum/struct/interface/macro/constraint-name-style | 实例、函数、任务、类、枚举值、module/package 大小写未覆盖 |
| 38 | 优先使用正向使能 | positive-meaning-parameter-name | 只覆盖参数，不覆盖信号/端口 |
| 59 | 模块头部定义 | formatter module header | 排版可自动；是否使用 Verilog-2001 完整端口风格未检查 |
| 62 | 使用命名端口 | module-port | 仅多于 1 个端口时要求命名连接 |
| 63 | 参数化模块 instantiation | module-parameter | 仅多于 1 个参数时要求命名参数 |
| 76 | 枚举 | enum-name-style, typedef-enums | 类型名/typedef 自动；枚举值 kCamelCase 未覆盖 |
| 86 | 时序逻辑（寄存器） | formatter + always-ff-non-blocking | 格式可自动；标准时序块结构未完整检查 |
| 93 | 位宽 | truncated-numeric-literal, undersized-binary-literal | 只覆盖字面量，通用位宽检查需人工/工具 |
| 117 | UVM 日志 | forbidden-macro | 只禁用 uvm_warning，未强制仅用 info/error/fatal |

## 完全没有自动检查的条目（68 条）

这些条目不是 Verible 规则遗漏，而是本质上需要设计评审、专用工具或流程保证：

### 基础

| # | 条目 | 说明 |
| ---: | --- | --- |
| 1 | 风格指南例外 | 例外理由需人工判断，可用 waiver 注释记录 |

### 文件约定

| # | 条目 | 说明 |
| ---: | --- | --- |
| 7 | 标准设计文件 | [design]_top.sv / [design]_pkg.sv 命名无规则 |
| 8 | 文件结构 | 头部注释/声明/实现顺序无规则 |
| 9 | 头部注释 | 文件头注释无规则 |
| 11 | 生成的代码 | 生成代码的可重现性无规则 |

### 美观与格式

| # | 条目 | 说明 |
| ---: | --- | --- |
| 18 | 起止结构 | 单行可省略 begin/end，语境外无法可靠判断；explicit-begin 会误报 |
| 35 | 注释 | 注释风格无规则 |
| 36 | 标点、拼写与语法 | 拼写/标点无法自动检查 |

### 命名约定

| # | 条目 | 说明 |
| ---: | --- | --- |
| 39 | 层次一致性 | 层次一致性需跨模块评审 |
| 40 | 时钟域前缀 | 时钟域前缀需人工 |
| 41 | 流水级前缀 | 流水级前缀需人工 |
| 42 | 低电平有效信号 | _n 低有效后缀无规则 |
| 43 | 差分对 | _p/_n 差分对无规则 |
| 44 | 寄存器信号后缀 | _next/_le 后缀无规则 |
| 45 | 延迟信号后缀 | _d 延迟后缀无规则 |
| 46 | 定点信号 | _sMpN/_uMpN 定点后缀无规则 |
| 47 | 后缀的顺序 | 后缀顺序无规则 |

### 预处理指令与 pragma

| # | 条目 | 说明 |
| ---: | --- | --- |
| 48 | 全局宏文件 | 全局宏文件约束无规则 |
| 50 | 宏定义 | 局部宏单下划线前缀无规则 |
| 51 | 标准宏 | 标准宏使用需人工 |
| 52 | assertion 宏 | assertion 宏库使用需人工 |
| 53 | 综合 pragma | 综合 pragma 无规则 |
| 54 | `` `ifdef `` 指令 | ifdef 使用限制需人工；lint 不理解条件分支 |
| 55 | 包含文件 | 包含文件约定需人工 |
| 56 | 包含指令 | include 使用范围需人工 |
| 57 | Include Guard | include guard 无规则 |
| 58 | 终止编译 | `DIE() 宏无规则 |

### 模块与包

| # | 条目 | 说明 |
| ---: | --- | --- |
| 60 | 模块名 | [design]_top/_test 模块名无规则 |
| 61 | 模块 instance 名称 | instance 名以模块名开头无规则 |
| 64 | 递归 instantiation | 递归实例化无规则 |
| 66 | 包的依赖 | 可列出依赖，但不检查环 |

### 端口、信号与常量

| # | 条目 | 说明 |
| ---: | --- | --- |
| 67 | 声明所有信号 | 隐式线网声明无规则 |
| 68 | 综合时使用 `logic` | logic/wire 选择无规则 |
| 70 | 默认端口值 | 默认端口值无规则 |
| 72 | 避免魔法数字 | 魔法数字无规则 |
| 75 | 联合体成员命名 | union 成员 as_* 前缀无规则 |
| 77 | 向量 typedef | 向量 typedef 适度性需人工 |

### 函数与任务

| # | 条目 | 说明 |
| ---: | --- | --- |
| 78 | 在函数、任务与模块之间选择 | 函数/任务/模块选择需人工 |
| 79 | 模板 | 函数/任务模板需人工 |
| 81 | 函数数据类型 | 函数返回类型无规则 |
| 83 | 参数方向 | 参数方向一致性无规则 |

### 时序/组合逻辑

| # | 条目 | 说明 |
| ---: | --- | --- |
| 85 | 时序逻辑（锁存器） | 锁存器推断需综合/专门工具 |
| 87 | 延迟建模 | #delay 无规则 |
| 88 | 延迟与时间单位 | 延迟时间单位无规则 |
| 89 | 有限状态机 | FSM 两段式结构无规则 |
| 92 | 有符号运算 | 有符号运算结构无规则 |
| 94 | 隐式确定位宽的表达式 | 隐式位宽表达式无规则 |
| 95 | 时间尺度 | timescale 无规则 |

### 设计约定

| # | 条目 | 说明 |
| ---: | --- | --- |
| 96 | flow control | Ready/Valid 约定需人工 |
| 97 | 结构体用法 | flow control 结构体约束需人工 |
| 98 | Ready/Valid | Ready/Valid 语义需人工 |
| 99 | Req/Ack | Req/Ack 语义需人工 |
| 100 | 同步 | CDC 同步器实现需人工 |
| 101 | 同步 | CDC 时钟域分离需人工 |
| 102 | 顶层实现 | 顶层实现原则需人工 |
| 103 | 寄存输入与输出 | 输出寄存器位置需人工 |

### 验证

| # | 条目 | 说明 |
| ---: | --- | --- |
| 105 | assertion | assertion 编写需人工 |
| 106 | 单元测试与设计者测试 | 单元测试/设计者测试需流程保证 |
| 109 | Plusarg 命名 | plusarg 命名无规则 |
| 111 | 字符串格式化 | $sformatf 使用无规则 |
| 112 | 循环操作符 | foreach 偏好无规则 |
| 113 | 关联数组 | 关联数组 [*] 无规则 |
| 114 | Program 块 | program 块无规则 |
| 115 | 仿真器特定代码 | 仿真器特定代码保护无规则 |

### UVM

| # | 条目 | 说明 |
| ---: | --- | --- |
| 116 | Phase 方法 | UVM phase super 调用无规则 |
| 119 | 创建对象与组件 | create() API 使用无规则 |
| 121 | 类构造函数默认值 | UVM 构造函数默认值无规则 |
| 122 | 测试执行 | run_test() 参数无规则 |

## 正文中未带 Summary、但属于强制要求的补充条目

以下要求不在上面的 122 条 Summary 口径内，部分已由规则覆盖，列出以免误以为遗漏：

| 要求 | 状态 | 手段/说明 |
| --- | --- | --- |
| 每个文件只声明一个设计元素 | 部分自动 | `one-module-per-file` 只统计 module，package/interface 未统计 |
| package 名 `lower_snake_case` + `_pkg` 后缀 | 仅人工 | `package-filename` 只检查文件名匹配，不检查 `_pkg` 后缀 |
| module 名 `lower_snake_case` | 仅人工 | `module-filename` 只检查与文件名一致，不检查大小写 |
| 禁止 `defparam` | 完全自动 | `forbid-defparam` |
| 枚举必须使用 4 态存储类型 | 仅人工 | 无对应规则 |
| 禁止匿名 enum | 完全自动 | `typedef-enums` |
| packed 维度必须递减 | 完全自动 | `packed-dimensions-range-ordering` |
| case 必须有 default（或 unique/unique0） | 完全自动 | `case-missing-default` |
| 禁止 `$random` / `$psprintf` / `$dist_*` / `$srandom` | 完全自动 | `invalid-system-task-function` |
| 忽略返回值时使用 `void'()` | 完全自动 | `void-cast` |
| 禁止通配符关联数组 `[*]` | 仅人工 | 无对应规则 |
| 优先使用 `foreach` | 仅人工 | 无对应规则 |
| 禁止 `program` 块 | 仅人工 | 无对应规则 |
| 字符串类型格式化使用 `$sformatf()` | 仅人工 | 无对应规则 |
| 禁止 `#delay` | 仅人工 | 无对应规则 |
| 禁止锁存器 | 仅人工 | 需综合工具 |
| FSM 使用两段式结构 | 仅人工 | 无对应规则 |
| 禁止综合 pragma | 仅人工 | 无对应规则 |
| 禁止 include guard | 仅人工 | 无对应规则 |
| 全局 define 只放在全局宏文件 | 仅人工 | 无对应规则 |
| 局部宏以单下划线开头 | 仅人工 | 无对应规则 |
| union 成员以 `as_` 开头 | 仅人工 | 无对应规则 |
| 宏内字符串拼接使用 `` `"..."` `` | 完全自动 | `macro-string-concatenation` |
| 数值字面量不得截断/二进制必须补零 | 完全自动 | `truncated-numeric-literal`、`undersized-binary-literal` |
| 禁止负数组维度 | 完全自动 | `forbid-negative-array-dim` |
| begin/end 标签必须匹配 | 完全自动 | `mismatched-labels` |
| 非宏场景禁止行续接 | 完全自动 | `forbid-line-continuations` |
| UVM 禁止 `` `uvm_warning `` | 完全自动 | `forbidden-macro` |

## 建议的补齐顺序

1. **先补命名类高价值缺口**：instance 名、function/task/class 名、枚举值 `kCamelCase`、package `_pkg`、信号后缀顺序。这些适合新增自定义 lint 规则（需要源码构建 Verible），或先用项目脚本/评审清单兜底。
2. **再补预处理与宏约束**：`ifdef` 使用范围、include guard、全局宏文件、综合 pragma、`DIE()`。可用脚本 + 评审。
3. **设计类条目交给流程**：CDC、FSM、锁存器、位宽、flow control、延迟建模应使用综合/CDC/断言/评审工具，而不是风格 linter。
4. **UVM 与验证类**：phase super、构造函数默认值、`run_test()` 参数、`create()` API 等适合自定义规则或 UVM 模板检查。

## 如何新增自定义规则

预编译二进制只能使用内置规则。要覆盖上表中的“仅人工”项，需要从源码构建 Verible：

1. 克隆 <https://github.com/chipsalliance/verible>；
2. 参考 <https://github.com/chipsalliance/verible/blob/master/doc/style_lint.md>；
3. 在 `verible/verilog/analysis/checkers/` 实现规则并注册；
4. 补充测试与文档，用 Bazel 构建新的 `verible-verilog-lint`。

> 现有 54 条规则的测试与覆盖映射见 [COVERAGE.md](./COVERAGE.md)。

