<a id="google-verilog-style-guide"></a>

# Google Verilog 风格指南

> 本文档是 [Google Verilog Style Guide](https://google.github.io/styleguide/verilogguide.html) 的简体中文译本。代码示例保持原样，仅其中的说明性注释已译为中文。

## 目录

- [基础](#basics)
    - [概述](#basics-summary)
    - [术语约定](#terminology-conventions)
    - [风格 lint 工具](#style-linter)
    - [风格指南例外](#style-guide-exceptions)
    - [包容性语言](#inclusive-language)
        - [外部 IP 中的非包容性语言](#non-inclusive-language-in-external-ip)
    - [使用哪种 Verilog](#which-verilog-to-use)
    - [那 VHDL 呢？](#what-about-vhdl)
    - [可复用 IP](#reusable-ip)
- [文件约定](#file-conventions)
    - [概述](#file-conventions-summary)
    - [文件扩展名](#file-extensions)
    - [文件名](#file-names)
    - [标准设计文件](#standard-files)
    - [文件结构](#file-structure)
        - [头部注释](#header)
    - [基本模板](#basic-template)
    - [生成的代码](#generated-code)
- [美观与格式](#formatting)
    - [概述](#formatting-summary)
    - [文件总体外观](#general-file-appearance)
        - [字符](#characters)
        - [POSIX 文件结尾](#posix-file-endings)
        - [行长度](#line-length)
        - [不使用制表符](#tabs)
        - [不留行尾空格](#trailing-spaces)
        - [不写多余的分号](#redundant-semicolons)
    - [起止结构](#eschatology)
    - [缩进](#indentation)
        - [缩进的结构](#indented-sections)
        - [换行](#line-wrapping)
        - [预处理指令](#preprocessor-indentation)
    - [空格](#spacing)
        - [关键字周围的空格](#space-around-keywords)
        - [二元运算符周围的空格](#expressions)
        - [逗号分隔的列表](#comma-spacing)
        - [表格化对齐](#tabular-alignment)
        - [声明中的数组维度](#dimension-spacing)
        - [参数化类型](#parameterized-type-spacing)
        - [标签](#label-spacing)
        - [case 项](#case-item-spacing)
        - [模块头部空格](#module-header-spacing)
        - [模块 instantiation 的空格](#module-instantiation-spacing)
        - [函数与任务调用](#function-task-call-spacing)
        - [宏调用](#macro-call-spacing)
        - [行续接](#line-continuation)
    - [括号](#parentheses)
        - [归约运算符](#reduction-operator)
        - [三目表达式](#ternary-expressions)
    - [注释](#comments)
        - [标点、拼写与语法](#spelling)
        - [死代码](#dead-code)
- [命名约定](#naming-conventions)
    - [命名概览](#naming-overview)
    - [使用描述性的名称](#descriptive-names)
    - [优先使用正向使能](#binary-parameters)
    - [层次一致性](#ports)
    - [时钟与复位](#clock-and-reset-names)
    - [前缀](#signal-prefixes)
        - [时钟域前缀](#clock-domains)
        - [源-目的前缀](#src-dest-prefix)
        - [流水级前缀](#pipelines)
    - [后缀](#signal-suffixes)
        - [指定单位](#signal-units)
        - [常量的单位](#constant-units)
        - [低电平有效信号](#active-low-signals)
        - [差分对](#differential-pairs)
        - [Valid 限定后缀](#valid)
        - [寄存器信号后缀](#registers)
        - [延迟信号后缀](#delayed-signal)
        - [定点信号](#fixed-point-signals)
        - [后缀的顺序](#suffix-ordering)
- [预处理指令与 pragma](#macros)
    - [全局宏文件](#global-macro-files)
    - [宏定义](#defines)
    - [标准宏](#standard-macros)
        - [STRINGIFY 宏](#stringify-macro)
        - [BOUNDED\_LOOKUP 宏](#bounded-lookup-macro)
        - [X\_OF\_TYPE 宏](#x-of-type-macro)
        - [assertion 宏](#assertion-macros)
    - [综合 pragma](#synthesis-pragmas)
    - [`` `ifdef `` 指令](#ifdef-directives)
        - [`` `ifdef SIMULATION ``](#ifdef-simulation)
        - [`` `ifdef ASSERT_ON ``](#ifdef-assert_on)
        - [`` `ifdef FPV_ON ``](#ifdef-fpv_on)
        - [`` `ifdef <simulator> ``](#ifdef-simulator)
        - [`` `ifdef <technology> ``](#ifdef-technology)
        - [`` `ifdef `` 反模式](#ifdef-antipatterns)
        - [`` `ifdef `` 例外](#ifdef-exceptions)
    - [包含](#includes)
        - [包含文件](#include-files)
        - [包含指令](#include-directives)
        - [Include Guard](#include-guards)
    - [终止编译](#stopping-compilation)
- [模块](#modules)
    - [模块头部定义](#module-header-definition)
        - [模块头部定义示例](#module-header-definition-examples)
        - [模块名](#module-names)
        - [参数化模块](#parameterized-module-declaration)
        - [何时使用参数化](#when-to-parameterize)
        - [命名模块参数](#naming-module-parameters)
        - [使用 ANSI 风格的参数端口列表](#parameter-port-lists)
        - [参数默认值](#parameter-defaults)
        - [指定参数数据类型](#parameter-data-type)
        - [模块 instance 名称](#module-instance-names)
        - [使用命名端口](#module-instance-named-ports)
        - [instance 连接位宽](#port-connections-on-module-instances-must-always-match-widths-correctly)
        - [参数化模块 instantiation](#module-instantiation)
    - [Generate 结构](#generate-constructs)
        - [悬空的 begin-end 块](#problematic-floating-begin-end)
- [包](#packages)
    - [包的声明](#package-declaration)
        - [包名](#package-names)
    - [包的依赖](#package-dependencies)
    - [包的导入](#package-imports)
- [接口](#interfaces)
    - [概述](#interfaces-overview)
- [端口、信号与常量](#ports-and-signals)
    - [声明所有信号](#declare-all-signals)
    - [综合时使用 `logic`](#use-logic-for-synthesis)
    - [信号命名](#signal-naming)
    - [默认端口值](#port-defaults)
    - [常量](#constants)
        - [常量命名](#naming-constants)
        - [指定常量数据类型](#constant-data-type)
        - [避免魔法数字](#magic-numbers)
    - [packed 与 unpacked](#packed-unpacked)
    - [正的数组边界](#positive-array-bounds)
    - [packed 顺序](#packed-ordering)
    - [unpacked 顺序](#unpacked-ordering)
    - [结构体与联合体](#structs-unions)
    - [枚举](#enumerations)
    - [向量 typedef](#vector-typedefs)
- [函数与任务](#functions-and-tasks)
    - [在函数、任务与模块之间选择](#choosing-function-task-module)
    - [模板](#function-task-templates)
    - [函数内部的锁存器](#function-latches)
    - [生命周期](#function-task-explicit-lifetime)
    - [函数数据类型](#function-data-types)
    - [参数类型](#function-task-argument-types)
    - [参数方向](#function-task-argument-directions)
    - [`always_ff` 与 `always` 的对比](#always_ff-vs-always)
    - [使用非阻塞赋值](#seq-logic-use-non-blocking)
    - [时序逻辑（锁存器）](#sequential-logic-latches)
    - [时序逻辑（寄存器）](#sequential-logic-registers)
    - [复位](#resets)
    - [延迟建模](#delays)
        - [延迟与时间单位](#delay-units)
    - [有限状态机](#finite-state-machines)
- [组合逻辑](#comb-logic)
    - [使用 `always_comb` 或 `assign`](#comb-logic-use-always-comb)
    - [使用阻塞赋值](#comb-logic-use-blocking-assignments)
    - [X 传播](#x-propagation)
        - [逻辑运算与 `if` 语句](#logical-operations-and-if-statements)
        - [case 语句中的 X 传播](#x-prop-case-statements)
        - [数组索引](#x-prop-array-indexing)
        - [时钟与复位](#x-prop-clocks-and-resets)
        - [延伸阅读](#further-discussion)
    - [don't-care 赋值](#dont-care-assignments)
            - [显式赋值中的 don't-care](#dont-care-explicit-assignments)
            - [case 语句中的 don't-care](#dont-care-in-case-statements)
            - [数组索引中的 don't-care](#dont-care-in-array-indexing)
    - [tri-state 逻辑](#tri-state-logic)
    - [Case 语句](#case-statements)
        - [case 项中的通配符](#wildcards-in-case-items)
            - [case 语句中的 don't-care](#dont-care-in-case-statements2)
            - [倒置（upside-down）的 unique case 语句](#upside-down-unique-case-statements)
            - [综合 pragma](#synthesis-pragmas-in-case)
    - [有符号运算](#signed-arithmetic)
            - [混合符号算术运算](#mixed-sign-arithmetic-operations)
            - [混合符号比较运算](#mixed-sign-comparison-operations)
            - [算术右移运算](#arithmetic-right-shift-operations)
    - [位宽](#signal-widths)
        - [始终明确数字字面量的位宽。](#number-literals)
        - [不要在布尔上下文中使用多位信号](#do-not-use-multi-bit-signals-in-a-boolean-context)
        - [单比特信号优先使用逻辑运算符](#prefer-logical-operators-single-bit-signals)
        - [处理位宽溢出](#handling-width-overflow)
    - [bit slicing](#bit-slicing)
    - [alias 语句](#alias-statement)
    - [隐式确定位宽的表达式](#implicitly-sized-expressions)
- [设计约定](#conventions)
    - [概述](#design-conventions-summary)
    - [时间尺度](#timescale)
    - [总线协议](#bus-protocol-naming)
    - [flow control](#flow-control)
        - [结构体用法](#struct-usage)
        - [Ready/Valid](#ready-valid)
        - [Credit/Valid](#credit-valid)
        - [Req/Ack](#req-ack)
    - [同步](#synchronization)
    - [顶层实现](#top-level-implementation)
    - [寄存输入与输出](#registered-inputs-and-outputs)
- [验证](#verification)
    - [概述](#verification-summary)
    - [assertion](#assertions)
    - [单元测试与设计者测试](#unit-tests)
        - [单元测试命名](#naming-unit-tests)
        - [最低测试要求](#minimum-testing-requirements)
    - [约束](#constraints)
    - [Plusargs](#plusargs)
        - [Plusarg 取值赋值](#plusarg-value-assignment)
        - [Plusarg 命名](#plusarg-naming)
    - [文本格式化](#text-formatting)
        - [显示的数字格式](#number-formatting)
        - [字符串格式化](#string-formatting)
        - [字符串字面量的续行](#forbid-line-continuations)
    - [循环操作符](#loops)
    - [Void 转换](#void-casts)
    - [关联数组](#associative-arrays)
    - [Program 块](#program-block)
    - [仿真器特定代码](#simulator-specific)
    - [禁用的系统任务与系统函数](#forbidden-system-functions)
    - [UVM](#uvm)
        - [Phase 方法](#uvm-phase-super-convention)
        - [UVM 日志](#uvm-logging)
        - [UVM 宏分号](#uvm-macro-semicolon)
        - [序列与 Sequence_items](#sequences-and-sequence_items)
        - [创建对象与组件](#uvm-create)
        - [UVM 命名](#uvm-naming)
        - [类构造函数默认值](#uvm-class-constructor-default-values)
        - [测试执行](#uvm-test-execution)

<a id="basics"></a>

## 基础

<a id="basics-summary"></a>

### 概述

Verilog 是 Google 主要的逻辑设计语言。

Verilog 可以用差异极大的风格编写，这可能导致代码冲突与代码评审延迟。本风格指南旨在促进各团队之间的 Verilog 可读性。引用 C++ 风格指南的话：“创建通用、必需的惯用法和模式，能让代码更容易理解。”

本指南定义了 Verilog 的 Google 风格。其目标是：

*   促进硬件开发项目之间的一致性
*   推广最佳实践
*   增加代码共享与复用

本风格指南定义了符合 SystemVerilog 的代码的风格。此外，本风格指南同时定义了可综合代码与 testbench（测试平台）代码的风格。

<a id="terminology-conventions"></a>

### 术语约定

除非另有说明，以下术语约定适用于本风格指南：

*   ***必须***一词表示强制性要求。类似地，***不要***表示禁止。祈使句和陈述句对应于***必须***。
*   ***建议***一词表示某种做法更受青睐或最为合适。类似地，***不建议***表示某种做法不合适，但并未禁止。可能存在使用其他选项的理由，但必须充分理解这样做的含义与原因。
*   ***可以***一词表示某种做法是被允许且可选的。
*   ***能够***一词表示在材料、物理或因果约束下，某种做法是可能的。

<a id="style-linter"></a>

### 风格 lint 工具

可以使用以下风格 lint 工具自动检查代码是否违反本风格指南的强制性要求：

*   [Verible Verilog Style Linter](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/lint)

<a id="style-guide-exceptions"></a>

### 风格指南例外

<span class="Summary">为所有例外提供注释说明理由。</span>

没有风格指南是完美的。有时，通往可工作设计的最佳路径，或绕过工具问题的方法，就是干脆快刀斩乱麻，编写与本风格指南不一致的代码。因必要而偏离风格指南总是可以的，只要该必要性通过简短的注释清楚地说明了理由，并在适当之处配有 [风格 lint 工具](#style-linter) 豁免 pragma。

<a id="inclusive-language"></a>

### 包容性语言

在所有代码中，包括命名和注释，使用包容性语言，避免使用他人可能认为不尊重或冒犯的术语（例如“master”和“slave”、“blacklist”和“whitelist”，或“redline”），即使这些术语表面上也有中性的含义。类似地，除非你在指代某个具体的人（并使用其人称代词），否则应使用性别中立的语言。例如，对性别不明的人使用“they”、“them”或“their”（即使是单数），对软件、计算机以及其他非人的事物使用“it”或“its”。

[总线协议](#bus-protocol-naming) 一节针对该常见情形给出了替换非包容性术语的额外约定。

<a id="non-inclusive-language-in-external-ip"></a>

#### 外部 IP 中的非包容性语言

在某些情况下，非包容性术语作为名称或关键字嵌入在行业标准或第三方 IP（或类似内容）中。只要可能，就尽量减少对该术语的使用（从而避免将其作为专业术语传播），同时仍为读者提供清晰的文档说明。

常见场景与首选方法：

*   第三方 IP 的顶层模块或端口名称包含非包容性术语。为该顶层模块创建一个包装器，将非包容性术语替换为首选术语。在包装器中，清楚地记录术语映射。该模块的所有使用都 instantiate 该包装器，而不是直接 instantiate 有问题的模块。不要直接修改第三方代码。

*   某个行业标准接口用非包容性术语命名其信号。使用该标准时，在代码中使用首选术语。在信号声明旁的注释中，记录术语映射。

<a id="which-verilog-to-use"></a>

### 使用哪种 Verilog

<span class="Summary">优先使用 SystemVerilog-2017。</span>

所有 RTL 和测试都必须使用 SystemVerilog 开发，遵循 [SystemVerilog-2017 standard]。

[SystemVerilog-2017 standard]: https://ieeexplore.ieee.org/document/8299595

<a id="what-about-vhdl"></a>

### 那 VHDL 呢？

<span class="Summary">Google 使用 Verilog 进行逻辑设计。</span>

先例已经确立：Verilog 是 Google 逻辑设计的选择。

<a id="reusable-ip"></a>

### 可复用 IP

<span class="Summary">打算跨多个项目使用的通用 RTL 被称为可复用 IP。</span>

<a id="project_conventions"></a>

<a id="file-conventions"></a>

## 文件约定

<a id="file-conventions-summary"></a>

### 概述

本节涵盖文件约定，主要是文件如何[命名](#file-names)。

<a id="file-extensions"></a>

### 文件扩展名

<span class="Summary">SystemVerilog 文件使用 `.sv` 和 `.svh` 文件扩展名。</span>

文件扩展名具有以下含义：

*   `.sv` 表示定义模块或包的 SystemVerilog 文件。
*   `.svh` 表示 SystemVerilog [全局宏文件](#global-macro-files)或[包含文件](#include-files)。
*   `.v` 表示定义模块或包的 Verilog-2001 文件。
*   `.vh` 表示 Verilog-2001 [全局宏文件](#global-macro-files)或[包含文件](#include-files)。

<a id="file-names"></a>

### 文件名

<span class="Summary">文件名必须与设计元素名称匹配，并指明 Verilog 方言。</span>

如果源文件声明了一个设计元素，则文件名必须以该设计元素的名称开头。例如，声明名为 `interconnect` 的模块的文件必须命名为 `interconnect.sv`。

每个文件只声明一个设计元素。根据 IEEE 1800-2017 第 3.2 节，设计元素可以是模块、包、程序、接口、检查器、原语或配置。

对于设计元素的变体，允许在设计元素名称与文件扩展名之间插入以点分隔的字符串，以指明该文件所包含的特定变体。例如，包含互连模块门级模型的文件可以命名为 `interconnect.gate.sv`。

<a id="standard-files"></a>

### 标准设计文件

<span class="Summary">以下文件名是特殊的：`[design]_top.sv`、`[design]_pkg.sv`。</span>

每个设计必须有两个标准文件，`[design]_top.sv` 和 `[design]_pkg.sv`，其中 `[design]` 是设计的唯一名称。

*   `[design]_top.sv` 是设计的顶层模块。
*   `[design]_pkg.sv` 定义一个名为 `[design]_pkg` 的包，其中包含与该设计相关的声明。

这里的“设计”是以下层级元素之一：项目顶层、集群（设计块的集合）或设计块。

“设计块”是设计的基本架构或微架构构建块。每个设计块的黑盒行为都完全指定。特别地，设计块的接口在文档中完全指定（包括端口列表和每个端口的行为）。

<a id="file-structure"></a>

### 文件结构

<span class="Summary">SystemVerilog 文件的整体结构必须以[头部](#header)开始，随后是声明，然后是实现。</span>

<a id="header"></a>

#### 头部注释

<span class="Summary">每个文件必须以头部注释开始。</span>

头部注释包含对设计元素的简短描述，解释它解决了什么问题。附加文字必须概述此特定实现的运行原理中任何不明显的部分。

<a id="basic-template"></a>

### 基本模板

<span class="Summary">一个展示了风格指南中详述的许多条目的模板。</span>

模板：

<div class='goodcode'></div>

```verilog
// 此处给出设计元素的简要描述。它的意图是什么，
// 以及一般的运行原理。

module my_module #(
    parameter int Width = 80,
    parameter int Height = 24
) (
    input logic clk,
    input logic rst,
    ...
);

  ...

endmodule
```

<a id="generated-code"></a>

### 生成的代码

<span class="Summary">生成的代码必须附带自动重现生成输出所需的所有输入文件和脚本。</span>

生成器包括 Verilog 预处理器，以及从 Haskell、Chisel、C 或 C++ 等其他来源创建 Verilog 的程序。

就地操作 Verilog 文件的代码生成工具不得剥离生成宏，并且必须在文件中（换言之，以注释形式）保留这些配方。以这种方式操作的代码生成器必须幂等且可重复。

用 `/**` 和 `**/` 注释行包裹的注释保留给生成器使用。

生成的代码必须符合风格指南。

<a id="formatting"></a>

## 美观与格式

<a id="formatting-summary"></a>

### 概述

美观与格式一节讨论风格中纯粹属于美观层面的内容，主要包括：

-   [每行在 100 个字符处换行](#line-length)。
-   [每级缩进两个空格](#indentation)，[不使用制表符](#tabs)。
-   [所有关键字和二元运算符都用空格分隔](#spacing)。
-   [优先使用 `// Comment` 风格的注释](#comments)。

<a id="general-file-appearance"></a>

### 文件总体外观

<a id="characters"></a>

#### 字符

<span class="Summary">只使用 ASCII 字符，行结尾使用 UNIX 风格（“\\n”）。</span>

<a id="posix-file-endings"></a>

#### POSIX 文件结尾

<span class="Summary">非空文件的所有行都必须以换行符（“\\n”）结尾。</span>

[POSIX 标准](http://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_206)
要求每一行都以换行符结尾，这包括每个文件的最后一行。

<a id="line-length"></a>

#### 行长度

<span class="Summary">代码每行在 100 个字符处换行。</span>

符合本风格指南的 Verilog 代码，每行最大长度为 100 个字符。

例外情况：

-   任何无法换行的位置（例如，include 路径可能超过 100 个字符）。

[换行](#line-wrapping) 一节给出了关于如何拆分长行的更多指导。

<a id="tabs"></a>

#### 不使用制表符

<span class="Summary">任何地方都不要使用制表符。</span>

使用空格来缩进或对齐文本。关于缩进和换行的规则见[缩进](#indentation)。

要在任意文件中把制表符转换为空格，可以使用
[UNIX `expand`](http://linux.die.net/man/1/expand) 工具。

<a id="trailing-spaces"></a>

#### 不留行尾空格

<span class="Summary">删除每行末尾的多余空白。</span>

<a id="redundant-semicolons"></a>

#### 不写多余的分号

<span class="Summary">删除多余的分号。</span>

在 SystemVerilog 中，分号可以表示空语句或空条目。一个就足够了；连续的分号（`;;`）很可能是笔误。

<a id="eschatology"></a>

### 起止结构

<span class="Summary">除非整条语句能放在一行内，否则使用 `begin` 和 `end`。</span>

如果一条以分号结尾的完整语句能放在一行内，可以省略 `begin` 和 `end`，否则要用 `begin` 和 `end` 将其括起来。

<div class='goodcode'></div>

```verilog
// 换行书写的过程块需要 begin 和 end。
always @(posedge clk) begin
  q <= d;
end
```

<div class='goodcode'></div>

```verilog
// 例外情况：整个结构能放在一行内，因此可以省略 begin 和 end。
always @(posedge clk) q <= d;
```

<div class='badcode'></div>

```verilog
// 错误：换行书写的语句必须有 begin 和 end。
always @(posedge clk)
  q <= d;
```

假定任何宏调用都可能展开为多条语句，并在需要时用 `begin` 和 `end` 将它们括起来（例如，在条件块和循环块内部）。

<div class='goodcode'></div>

```verilog
// 被调用宏的内容被安全地括起并受到控制。
if (expr) begin
  `MACRO(...);
end

if (expr) ...;
else begin
  `MACRO(...);
end
```

<div class='badcode'></div>

```verilog
// 多语句宏将只有第一条语句受到控制：
if (expr) `MACRO(...);

if (expr) ...;
else `MACRO(...);
```

`begin` 必须与前一个关键字位于同一行，并作为该行的结尾。`end` 必须另起一行。`end else begin` 必须在同一行上。唯一的例外是：如果 `end` 带有标签，则其后的 `else` 必须另起一行。

<div class='goodcode'></div>

```verilog
// "end else begin" 位于同一行。
if (condition) begin
  foo = bar;
end else begin
  foo = bum;
end
```

对于单语句块，如果语句能放在一行内，可以省略 `begin` 和 `end`。两种风格（包含或省略 `begin` 和 `end`）都可以接受。

<div class='goodcode'></div>

```verilog
// 因为每条以分号结尾的语句都能放在一行内，所以可以省略 begin/end
// （两种风格都可以接受）。
if (condition) foo = bar;
else foo = bum;
```

<div class='badcode'></div>

```verilog
// 错误："else" 必须与 "end" 位于同一行。
if (condition) begin
  foo = bar;
end
else begin
  foo = bum;
end
```

<div class='goodcode'></div>

```verilog
// 带标签的块是例外。
if (condition) begin : a
  foo = bar;
end : a
else begin : b
  foo = bum;
end : b
```

上述风格同样适用于 case 语句中的各个 case 项。如果整个 case 项（case 表达式及关联语句）能放在一行内，可以省略 `begin` 和 `end`。否则，在与 case 表达式相同的行上使用 `begin` 关键字。

<div class='goodcode'></div>

```verilog
// 对每个 case 项一致地使用 begin 和 end 是好的做法。
unique case (state)
  kIdle: begin
    state_next = kA;
  end
  kA: begin
    state_next = kB;
  end
  kB: begin
    state_next = kIdle;
    foo = bar;
  end
  default: begin
    state_next = kIdle;
  end
endcase
```

<div class='goodcode'></div>

```verilog
// 能放在一行内的 case 项可以省略 begin 和 end。
unique case (state)
  kIdle: state_next = kA;
  kA: state_next = kB;
  kB: begin
    state_next = kIdle;
    foo = bar;
  end
  default: state_next = kIdle;
endcase
```

<div class='badcode'></div>

```verilog
unique case (state)
  kIdle:              // 这些行是错误的，因为我们不能在块边界处
    state_next = kA;  // 拆分 case 项而不使用 begin 和 end。case 项必须
  kA:                 // 能放在一行内，否则过程块必须使用 begin 和
    state_next = kB;  // end。
  kB: begin
    foo = bar;
    state_next = kIdle;
  end
  default: begin
    state_next = kIdle;
  end
endcase
```

<a id="indentation"></a>

### 缩进

<span class="Summary">每级缩进两个空格。</span>

每级缩进两个空格，不使用制表符。（将编辑器配置为在按下 Tab 键时输出空格。）

<a id="indented-sections"></a>

#### 缩进的结构

对于所有成对关键字，始终为其包裹的小节额外增加一级缩进。SystemVerilog 关键字对的例子：

-   `begin` 和 `end`
-   `module` 和 `endmodule`
-   `package` 和 `endpackage`
-   `class` 和 `endclass`
-   `function` 和 `endfunction`
-   以及类似的关键字对。

结构体、联合体和枚举声明的所有成员都缩进两个空格。

<div class='goodcode'></div>

```verilog
typedef struct packed {
  logic bar;
} foo_t;
```

<a id="line-wrapping"></a>

#### 换行

对长表达式换行时，续行部分缩进四个空格，如下所示：

<div class='goodcode'></div>

```verilog
assign zulu = enabled && (
    alpha < bravo &&
    charlie < delta);

assign addr = addr_gen_function_with_many_params(
    thing, other_thing, long_parameter_name, x, y,
    extra_param1, extra_param2);

assign structure = '{
    src: src,
    dest: dest,
    default: '0};

assign foo = function_with_structure(model[offset].very.long.
    structure.name);

module my_module (
    input clk,  // 这是模块头部定义的换行
    output bar
);

my_module my_module (
    .clk(clk),  // 这是模块实例化的换行
    .bar(bar)
);
```

或者，如果这样能提高可读性，可以把表达式的续行部分与分组的左圆括号或左花括号对齐。类似地，包含嵌套结构体的表达式可以与第一个结构体成员名对齐。在没有其他考虑的情况下，使用最少的行数。

<div class='goodcode'></div>

```verilog
assign zulu = enabled && (alpha < bravo &&
                          charlie < delta);

assign addr = addr_gen_function(thing, other_thing,
                                long_parameter_name,
                                x, y);

assign structure = '{src: src,
                     dest: dest,
                     default: '0};
assign foo = function_with_structure(model[offset].very.long.
                                                   structure.name);
```

换行表达式中，运算符可以放在每行的末尾或开头，但在同一个文件中必须保持一致。

<a id="preprocessor-indentation"></a>

#### 预处理指令

<span class="Summary">分支型预处理指令保持左对齐且不缩进。</span>

分支型预处理指令（`` `ifdef ``, `` `ifndef ``, `` `else ``,
`` `elsif ``, `` `endif ``）即使嵌套也要左对齐。文本的条件分支按预处理指令不存在的方式缩进。非分支型预处理指令必须遵循与常规代码相同的缩进规则。

<div class='goodcode'></div>

```verilog
package foo_pkg;
`ifdef FOO              // 好：分支指令左对齐
  `include "foo.svh"    // 非分支指令使用正常缩进
  parameter int A = 1;  // 常规代码使用正常缩进
`ifdef BAR              // 好：分支指令左对齐
  parameter int A = 2;
`else
  parameter int A = 3;
`endif  // BAR
`endif  // FOO
endpackage : foo_pkg
```

<div class='badcode'></div>

```verilog
package foo_pkg;
  `ifdef FOO            // 差：需要取消缩进
  `include "foo.svh"
  parameter int A = 1;
  `ifdef BAR            // 差：需要取消缩进
  parameter int A = 2;
  `else                 // 差：需要取消缩进
  parameter int A = 3;
  `endif  // BAR
  `endif  // FOO
endpackage : foo_pkg
```

<div class='badcode'></div>

```verilog
package foo_pkg;
  `ifdef FOO              // 差：需要取消缩进
    `include "foo.svh"    // 差：多了一层缩进
    parameter int A = 1;  // 差：多了一层缩进
    `ifdef BAR
      parameter int A = 2;
    `else
      parameter int A = 3;
    `endif  // BAR
  `endif  // FOO
endpackage : foo_pkg
```

不缩进的分支型预处理指令会打断阅读的流，从而强调此处存在条件文本。让条件分支的文本保持不缩进，可使预处理之后的文本看起来具有正确的缩进。

<a id="spacing"></a>

### 空格

<a id="space-around-keywords"></a>

#### 关键字周围的空格

<span class="Summary">在 SystemVerilog 关键字的前后都加上空白。</span>

关键字必须用空白分隔，即使语法上并不要求。

不要在以下位置加空白：

-   紧跟在分组开符号（例如左圆括号）之后的关键字之前。
-   位于行首的关键字之前。
-   位于行尾的关键字之后。

例如：

<div class='goodcode'></div>

```verilog
// if 之前使用正常缩进。if 之后加一个空格。
if (foo) begin
end
// always 之后加一个空格，但 posedge 之前不加。
always @(posedge clk) begin
end
```

<a id="expressions"></a>

#### 二元运算符周围的空格

<span class="Summary">所有二元运算符的两侧都要有空白。</span>

在所有二元运算符周围使用空格。添加足够的空白以提升可读性。

例如：

<div class='goodcode'></div>

```verilog
assign a = ((addr & mask) == MyAddress) ? b[1] : ~b[0];
parameter int Width = Msb - Lsb;
function logic crc(input logic [7:0] data, mask = 8'hff);
```

<div class='badcode'></div>

```verilog
assign a=((addr&mask)==MyAddress)?b[1]:~b[0];  // 差：运算符周围没有空格
parameter int Width=Msb - Lsb;  // 差：'=' 周围没有空格
function automatic logic crc(input logic [7:0] data, mask=8'hff);  // 差：'=' 周围没有空格
```

**例外：** 在声明位向量，或对数组进行索引或切片时，对简单表达式可以使用紧凑写法。例如：

<div class='goodcode'></div>

```verilog
logic [Width-1:0] foo;          // 声明：紧凑写法可以接受
logic [Width - 1 : 0] foo;      // 声明：加空格的写法也可以
assign foo = bar[Width-1:0];    // 切片：紧凑写法可以接受
assign foo = bar[Width - 1:0];  // 切片：加空格的写法也可以
```

对于数组索引中更复杂的表达式，所有二元运算符都要用空格分隔。

<div class='goodcode'></div>

```verilog
assign foo = bar[Factor1 - Factor0 - 1:0]; // 好：运算符用空格分隔
```

<div class='badcode'></div>

```verilog
assign foo = bar[Factor1-Factor0-1:0]; // 差：复杂表达式没有空格
```

把选择表达式拆分为多行时，采用与等价的 if-then-else 行类似的格式。例如：

<div class='goodcode'></div>

```verilog
assign a = ((addr & mask) == MyAddress)
           ? matches_value
           : doesnt_match_value;
```

<a id="comma-spacing"></a>

#### 逗号分隔的列表

<span class="Summary">当一行中有多个条目时，逗号与下一个字符之间必须有一个空格。</span>

为提高可读性，允许增加额外的空白。

<div class='goodcode'></div>

```verilog
bus = {addr, parity, data};
a = myfunc(lorem, ipsum, dolor, sit, amet, consectetur, adipiscing, elit,
           rhoncus);
mymodule mymodule (.a(a), .b(b));
```

<div class='badcode'></div>

```verilog
{parity,data} = bus;
a = myfunc(a,b,c);
mymodule mymodule (.a(a),.b(b));
```

<a id="tabular-alignment"></a>

#### 表格化对齐

<span class="Summary">建议添加空白来对齐相关的条目。</span>

在合理的情况下，将一组两条或更多相似的行对齐，使相同的部分正对在同一列上。这种对齐可以让人一眼看出各行之间哪些字符相同、哪些字符不同。

[使用空格，不要使用制表符](#indentation)。

例如：

<div class='goodcode'></div>

```verilog
logic [7:0]  my_interface_data;
logic [15:0] my_interface_address;
logic        my_interface_enable;
```

<a id="dimension-spacing"></a>

#### 声明中的数组维度

在 packed（打包）维度周围加一个空格。

不要在以下位置加空格：

-   标识符与 unpacked（非打包）维度之间。
-   多个维度之间。

这适用于 packed 数组和 unpacked 数组，以及动态数组、关联数组和队列。

<div class='goodcode'></div>

```verilog
logic [7:0][3:0] data[128][2];
typedef logic [31:0] word_t;
bit bit_array[512];
data_t some_array[];
data_t some_map[addr_t];
data_t some_q[$];
```

<div class='badcode'></div>

```verilog
// 维度之间不能有空格。
logic [7:0] [3:0] data[128] [2];
// 打包维度周围必须有空格。
typedef logic[31:0]word_t;
// 标识符与非打包维度之间不能有空格。
bit bit_array [512];
// 动态数组、关联数组和队列的“维度”与非打包维度同等对待。不能有空格。
data_t some_array [];
data_t some_map [addr_t];
data_t some_q [$];
```

<a id="parameterized-type-spacing"></a>

#### 参数化类型

<span class="Summary">在类型参数前加一个空格，除非该类型是限定名称的一部分。</span>

限定名称至少包含一个连接其各段的 `::` 作用域运算符。限定名称中的空格会破坏对同一符号引用的连续性，因此不能添加。参数列表必须遵循[逗号后加空格](#comma-spacing)的规则。

<div class='goodcode'></div>

```verilog
my_fifo #(.Width($bits(nibble_t)), .Depth(2)) my_fifo_nibble(.in, .out);

class foo extends bar #(32, 8);  // 非限定基类
  ...
endclass

foo_h = my_class#(.X(1), .Y(0))::type_id::create("foo_h");  // 静态方法调用

my_pkg::x_class#(8, 1) bar;  // 包限定的名称
```

<div class='badcode'></div>

```verilog
my_fifo#(.Width(4), .Depth(2)) my_fifo_2by4(.in, .out);  // 实例化

class foo extends bar#(32, 8);  // 非限定基类
  ...
endclass

foo_h = my_class #(.X(1), .Y(0))::type_id::create("foo_h");  // 静态方法调用

my_pkg::x_class #(8, 1) bar;  // 包限定的名称
```

<a id="label-spacing"></a>

#### 标签

<span class="Summary">代码块标签的冒号前后各有一个空格。语句标签的冒号前没有空格，冒号后有一个空格。</span>

例如：

<div class='goodcode'></div>

```verilog
begin : foo
  my_statement_label: assert(ptr > 0);
end : foo
```

<div class='badcode'></div>

```verilog
end:bar              // 块标签的冒号前后都必须有空格。
endmodule: foobar    // 块标签的冒号前必须有空格。

my_assert : assert(ptr > 0);  // 语句标签的冒号前不能有空格。
```

<a id="case-item-spacing"></a>

#### case 项

case 项的冒号前不能有空白；冒号后必须至少有一个空格。

`default` case 项必须包含冒号。

例如：

<div class='goodcode'></div>

```verilog
unique case (my_state)
  kInit:   $display("Shall we begin");
  kError:  $display("/this is fine meme");
  default: begin
    my_state = kInit;
    interrupt = 1;
  end
endcase
```

<div class='badcode'></div>

```verilog
unique case (1'b1)
  (my_state == kError)  : interrupt = 1;  // 冒号前有多余空白
  default:begin end                       // 冒号后缺少空格
endcase
```

<a id="module-header-spacing"></a>

#### 模块头部空格

<span class="Summary">模块头部定义中，模块名之后、参数列表与端口列表之间都要有空格。</span>

例如：

<div class='goodcode'></div>

```verilog
module my_module (
    ...
);

module my_module #(
    ...
) (
    ...
);
```

<div class='badcode'></div>

```verilog
module my_module( // 模块名之后必须有空格。
    ...
);

module my_module #(
    ...
)( // 参数列表与端口列表之间必须有空格。
    ...
);
```

<a id="module-instantiation-spacing"></a>

#### 模块 instantiation 的空格

<span class="Summary">模块 instance 中，instance 名称之后、参数列表与端口列表之间都要有空格。</span>

例如：

<div class='goodcode'></div>

```verilog
my_module #(...) my_module (...);
my_module my_module (...);
```

<div class='badcode'></div>

```verilog
// 实例名之后的空格缺失。
my_module #(...) my_module(...);
my_module my_module(...);
```

<a id="function-task-call-spacing"></a>

#### 函数与任务调用

<span class="Summary">函数调用和任务调用的函数名或任务名与左圆括号之间不能有任何空格。</span>

例如：

<div class='goodcode'></div>

```verilog
process_packet(pkt);
```

<div class='badcode'></div>

```verilog
process_packet (pkt);  // "(" 之前不能有空格
```

<a id="macro-call-spacing"></a>

#### 宏调用

<span class="Summary">宏调用的宏名与左圆括号之间不能有任何空格。</span>

例如：

<div class='goodcode'></div>

```verilog
`uvm_error(ID, "you fail")
`ASSERT(name_A, a & b, clk, rst)
```

<div class='badcode'></div>

```verilog
`uvm_error (ID, "you fail")  // "(" 之前不能有空格
`ASSERT (name_A, a & b, clk, rst)
```

<a id="line-continuation"></a>

#### 行续接

<span class="Summary">建议将行续接符右对齐。</span>

将行续接符（'`\ `' 字符）对齐，有助于在视觉上标出多行宏的结束位置。对齐的位置只需超出多行宏最右侧至少一个空格，且该处不得拆分任何 token，同时不得超过最大行长度。

<div class='goodcode'></div>

```verilog
`define REALLY_LONG_MACRO(arg1, arg2, arg3) \
    do_something(arg1);                     \
    do_something_else(arg2);                \
    final_action(arg3);
```

<a id="parentheses"></a>

### 括号

<span class="Summary">使用括号使运算无歧义。</span>

在任何情况下，如果需要正常人费神思考或查阅运算符优先级表，就应改用括号，使运算顺序无歧义。

<a id="reduction-operator"></a>

#### 归约运算符

<span class="Summary">当归约运算紧接在其他运算符之后时，必须用括号将其隔离。</span>

<div class='goodcode'></div>

```verilog
logic [7:0] a;
logic b;
logic c;
assign c = b & (&a);  // 括号使意图清晰
```

<div class='badcode'></div>

```verilog
logic [7:0] a;
logic b;
logic c;
assign c = b & &a;  // 差：这很容易是笔误，但仍然是合法的 SystemVerilog
```

<a id="ternary-expressions"></a>

#### 三目表达式

<span class="Summary">嵌套的三目表达式必须用括号括起来。</span>

例如：

<div class='goodcode'></div>

```verilog
assign state_next = condition_b
    ? (condition_a
       ? a_and_b
       : b_and_not_a)
    : state;
```

虽然下面这个嵌套三目表达式对编译器来说只有一种含义，但对人来说含义可能不清晰且容易出错：

<div class='badcode'></div>

```verilog
assign state_next = condition_b
    ? condition_a
    ? a_and_b
    : b_and_not_a
    : state;
```

<a id="comments"></a>

### 注释

<span class="Summary">强烈建议单行和多行注释使用 C++ 风格注释（`// foo`）。`/**` 记号保留给生成器使用。</span>

代码块上方的独立注释用于解释该代码。行内注释用于解释与注释处于同一行的代码。

例如：

<div class='goodcode'></div>

```verilog
// 这是一条多行注释，说明下面模块的基本功能和关键特性。
module foo;
  ...
endmodule : foo

localparam bit Baz = 1;  // 这条注释描述左侧的条目。如果使用
                         // 多行，必须清楚说明注释指的是哪
                         // 一行代码。
```

<div class='badcode'></div>

```verilog
/* 用 grep 搜索这一行，看起来像注释。
   用 grep 搜索这一行，看起来不像注释。
   这令人困惑。 */
```

以 `/**` 开头的注释保留给生成器指令使用。

<a id="spelling"></a>

#### 标点、拼写与语法

<span class="Summary">在注释中保持一致且正确的[标点、拼写与语法](https://google.github.io/styleguide/cppguide.html#Punctuation,_Spelling_and_Grammar)。</span>

注意标点、拼写和语法；写得好的注释比写得差的注释更易读。

注释必须像叙述性文本一样易读，使用正确的大小写和标点。在许多情况下，完整的句子比句子片段更易读。较短的注释（例如代码行末尾的注释）有时可以不太正式，只要风格保持一致即可。

尽管代码审查者指出你把分号写成了逗号可能会让人沮丧，但源代码保持高度的清晰性和可读性非常重要。正确的标点、拼写和语法有助于实现这一目标。

<a id="dead-code"></a>

#### 死代码

不要保留被注释掉的代码或不可达的代码。相反，应依靠版本控制系统来保存代码的旧版本。如果“死代码”可能是为特殊目的而保留的，请清楚地说明其意图。

<a id="naming-conventions"></a>

## 命名约定

<a id="naming-overview"></a>

### 命名概览

<span class="Summary">除非下表中另有说明，所有标识符均采用 `lower_snake_case` 风格。</span>

> “计算机科学中只有两件难事：缓存失效和命名。” —— Phil Karlton

除下表中汇总的构造之外，所有标识符都采用 `lower_snake_case` 风格：

构造                                                                                               | 风格
-------------------------------------------------------------------------------------------------- | -----
[`` `define `` 宏](#defines)                                                                       | `ALL_CAPS`
[参数化模块、类和接口的可调参数](#naming-module-parameters)                                        | `UpperCamelCase`
[常量](#naming-constants)                                                                          | `UpperCamelCase`
[类型 `parameter`](#naming-module-parameters)                                                      | `lower_snake_case_t`
[结构体和联合体类型](#structs-unions)                                                              | `lower_snake_case_t`
[约束](#constraints)                                                                               | `lower_snake_case_c`
接口声明                                                                                           | `lower_snake_case_if`
[枚举类型](#enumerations)                                                                          | `lower_snake_case_t` 或 `lower_snake_case_e`
[枚举值名称](#enumerations)                                                                        | `kUpperCamelCase`
[芯片主 IO](#signal-naming)                                                                        | `UPPER_SNAKE_CASE` 或 `lower_snake_case`

其他所有内容，包括
[声明（module、class、package）](#module-names)、
[instance（实例）名称](#module-instance-names)、
[信号（线网和端口）](#signal-naming)、[genvar](#generate-constructs)、
[label](#label-spacing)、函数、任务以及其他变量，都必须按照
`lower_snake_case` 约定命名。

外部库的标识符以及在用户代码中对其的重写，即使违反了上述命名约定，也是允许的。例如：UVM 的
`convert2string()` 可以直接使用，无需重命名。

当标识符采用 `UpperCamelCase` 风格时，允许用下划线分隔其中的数值。例如，`IndexedThing_5_12`。

此外，还有若干关于信号、常量和端口的命名约定，将在后续小节中更详细地说明。

<a id="signal-descriptive"></a>

<a id="descriptive-names"></a>

### 使用描述性的名称

名称必须描述某个元素的用途。为了可读性，应使用即使对其他团队的成员也清晰易懂的名称。

使用能够描述对象用途或意图的名称。不必担心节省水平空间，因为让新读者能立刻理解代码要重要得多。尽量减少使用项目外部人员很可能不熟悉的缩写（尤其是首字母缩写词和首字母缩写）。不要通过删除单词内部的字母来缩写。作为经验法则，如果某个缩写能在 Wikipedia 上查到，那它大概是可以接受的。如果必须使用其他缩写，请确保项目具有一份可接受缩写的术语表。

描述性的程度建议与名称的可见范围成正比。例如，在只有 5 行的函数中，`n` 可能是个不错的名称，但在 1000 行模块的范围内，它很可能过于含糊。

在为信号声明添加注释时，请考虑一个更好的信号名是否更合适。

不要为了便利而复用变量。而应创建一个具有唯一、描述性名称的新变量。

<div class='badcode'></div>

```verilog
logic temp;  // 错误：temp 不是描述性的名称

always_comb begin
  temp = a ^ b;
  c = ~temp + 1'b1;

  temp = d | e;  // 错误：temp 被复用了。应改为声明一个新信号
  f = temp + 1'b1;
end

function automatic logic foo(logic bar);
  bar = !bar;  // 错误：复用了函数的输入变量
  return bar;
endfunction
```

<a id="binary-parameters"></a>

### 优先使用正向使能

<span class="Summary">信号、端口和参数必须以正向方式命名。</span>

所有布尔信号都假定为高电平有效，除非显式地以 `_n` 后缀命名，以表示该[信号为低电平有效](#active-low-signals)。不建议使用低电平有效信号。

为布尔参数命名时，优先使用正向使能的名称（“Foo” 或 “EnableFoo”），而不是禁止式名称（“DisableFoo”）。

<div class='goodcode'></div>

```verilog
// 正确：二进制参数/localparam 以正向方式命名（"Enable"），
// 与它们的默认值无关。
parameter bit EnableFoo = 0;
parameter bit EnableBar = 1;
```

<div class='badcode'></div>

```verilog
// 错误：参数名以反向方式命名。名称和取值都必须改为相反的形式。
parameter bit DisableFoo = 1;
parameter bit DisableBar = 0;
```

<a id="ports"></a>

### 层次一致性

<span class="Summary">同一信号在层次结构中的任何层级都必须具有相同的名称。</span>

连接到某个 instance 端口的信号，必须与该端口同名。按此方式处理，直接相连的信号在层次结构的任何层级都能保持相同的名称。

此约定存在预期中的例外，例如：

*   将端口连接到信号数组的某个元素时。

*   将通用端口名映射到更贴合具体设计的名称时。例如，两个通用模块，一个具有 `requester_bus` 端口，另一个具有 `completer_bus` 端口，它们之间可能通过 `foo_bar_bus` 信号相连。

在每种例外情况下，都必须仔细保证端口名到信号名的映射尽可能明确且一致。

该原则的一个推论是：当信号的含义发生变化时，其名称也必须改变。例如，如果 `write_address` 信号在某个层次上表示 “字节索引”，而在某个子模块内表示 “字索引”，那么这些信号必须使用不同的名称来体现差异（例如，`write_byte_address` 和 `write_word_address`）。

<a id="clocks"></a>

<a id="clock-and-reset-names"></a>

### 时钟与复位

<span class="Summary">这些信号必须命名为 `clk`、`rst` 和 `arst`。
</span>

时钟和复位必须遵循以下命名规则：

*   时钟命名为 `clk`。
*   同步复位命名为 `rst`，且为高电平有效。
*   异步复位命名为 `arst`，且为高电平有效。

这些名称可选地加上前缀，以指明更具体的用途。最常见的情况是，这些信号会加上表示时钟域的助记前缀，正如 [时钟域前缀](#clock-domains) 小节所要求的。

例如：

<div class='goodcode'></div>

```verilog
input logic       smbus_clk,  // 为 "smbus" 时钟域提供时钟。
input logic       smbus_rst,  // 同步复位，由 smbus_clk 同步
input logic       smbus_arst,  // 异步复位，撤销由 smbus_clk 同步
input logic [7:0] smbus_byte,  // 与 smbus_clk 同步
input logic       smbus_valid,  // 与 smbus_clk 同步
```

### 避免以“下划线加数字”结尾的信号名

信号名绝不能以下划线后跟数字结尾（例如，`foo_1`、`foo_2` 等）。许多综合工具会用这种命名约定将总线映射为线网，因此在查看综合后的网表时，名称相似的线网可能造成混淆。

### 避免使用保留关键字作为信号名

Verilog 或 SystemVerilog 的保留关键字绝不能用作名称（保留关键字的完整列表请参见 [SystemVerilog-2017 standard] 的表 22.1-22.6）。

与其他语言互操作时，注意不要使用其他语言的关键字。

<a id="signal-prefixes"></a>

### 前缀

使用公共前缀来标识协同工作的一组信号。例如，AXI-S 接口的所有元素都会共享一个前缀：`foo_valid`、`foo_ready` 和 `foo_data`。

此外，对于任何具有多个时钟的模块，必须使用前缀来清晰地标明每个信号属于哪个时钟组。更多细节请参见[时钟域](#clock-domains)小节。

示例：

-   与控制 blockram 相关的信号可以共享 `bram_` 前缀。
-   与 `dram_clk`（而不是 `clk`）同步的信号必须共享 `dram_` 前缀。

代码示例：

<div class='goodcode'></div>

```verilog
module fifo_controller (
    input logic clk,
    input logic rst,

    // writer interface
    input  logic [15:0] in_data,
    input  logic        in_valid,
    output logic        in_ready,

    // reader interface
    output logic [15:0] out_data,
    output logic        out_valid,
    output logic [7:0]  out_fullness,
    input  logic        out_ack,

    // memory interface:
    output logic [7:0]  mem_addr,
    output logic [15:0] mem_wdata,
    output logic        mem_we,
    input  logic [15:0] mem_rdata
);
```

这一命名约定使得用简单且一致的规则把端口名映射到相似的信号名变得更加容易。更多信息请参见[层次一致性](#ports)小节。

<a id="clock-domains"></a>

#### 时钟域前缀

<span class="Summary">如果模块包含多个时钟，则所有信号都必须加上时钟域助记前缀。</span>

一般来说，建议这样组织模块：使大多数模块只具有单个时钟域（完全同步）。对于必须跨越多个时钟域的模块，要求模块内的每个端口和信号都加上前缀，以唯一地将每个信号关联到某个时钟域。该前缀必须与相关时钟命名时使用的前缀相同。

即使是异步复位，也必须在特定时钟域下同步撤销，因此也必须相应地命名。

例如：

<div class='goodcode'></div>

```verilog
module foo_to_bar_cdc_fifo (
  // 本模块有两个时钟：foo 和 bar：
  input  logic       foo_clk,
  input  logic       foo_arst,  // foo_clk 域中触发器的复位
  input  logic       bar_clk,
  input  logic       bar_arst,  // bar_clk 域中触发器的复位

  // 这些信号全部属于 foo_clk 域：
  input  logic [7:0] foo_payload_data,
  input  logic       foo_payload_valid,
  output logic       foo_payload_ready,

  // 这些信号全部属于 bar_clk 域：
  output logic [7:0] bar_payload_data,
  output logic       bar_payload_valid,
  input  logic       bar_payload_ready
);

// 内部线网也必须全部标注：
wire foo_transfer = foo_payload_valid && foo_payload_ready;
```

<a id="src-dest-prefix"></a>

#### 源-目的前缀

有时在信号名中记录模块之间预期的连接关系是很有用的。表示这种连接关系的约定是
`<src>_<dest>__`，其中 `<src>` 和 `<dest>` 是通信两端（至少从顶层视角来看）的便利缩写。端点缩写必须指明某个具体 instance，或者如果具体 instance 未知，则使用合理的通用名称。

`<src>` 端点必须始终是给定*通信*的*生产者*或*请求者*（该通信可以是个别的 flow control（流控）通道，也可以是协议层面的一组个别 flow control 通道）。`<dest>` 必须始终是该通信的*消费者*或*完成者*。通信方向不一定等同于每个信号的方向。这样，一组共同构成模块间某项独立通信的相关信号就始终具有相同的前缀。通信的范围（换言之，通道或通道组）必须通过注释明确记录下来，以免产生命名歧义。

源-目的前缀从来不是强制的，只应在能够澄清设计意图的层次上使用。在层次边界处从信号名中去掉该前缀时，`__` 分隔符右侧的部分必须保持不变。

一个例子：

<div class='goodcode'></div>

```verilog
module foo (
    input logic clk,
    input logic rst,

    // 这是一个来自端点 bar 的简单独立控制信号。
    input  logic  bar_foo__enable,

    // 这是一个协议层面的 Ready/Valid 流控通道组，
    // 其中 foo 是请求方端点，bar 是完成方端点。
    // 正确：此请求通道中的所有信号都具有相同的 <src>_<dest>
    // 前缀，与信号方向无关。
    input  logic  foo_bar__req_ready,
    output logic  foo_bar__req_valid,
    output req_t  foo_bar__req,

    // 正确：虽然此响应通道的流向相反，但它与上面的
    // 请求通道属于同一个协议接口，因此 <src>_<dest>
    // 前缀仍然是 "foo_bar"。
    output logic  foo_bar__resp_ready,
    input  logic  foo_bar__resp_valid,
    input  resp_t foo_bar__resp
);
```

<div class='badcode'></div>

```verilog
module foo (
    input logic clk,
    input logic rst,

    // 错误：ready 信号的前缀必须是 "foo_bar"。<src>_<dest>
    // 前缀取决于端点的角色，而不是信号方向。
    input  logic  bar_foo__req_ready,
    output logic  foo_bar__req_valid,
    output req_t  foo_bar__req,

    // 错误：虽然此响应通道的流向相反，但它与请求通道
    // 属于同一个协议接口，其中 foo 是请求方端点，
    // bar 是完成方端点。因此 <src>_<dest> 前缀仍必须是
    // "foo_bar"。
    output logic  bar_foo__resp_ready,
    input  logic  bar_foo__resp_valid,
    input  resp_t bar_foo__resp
);
```

<a id="pipelines"></a>

#### 流水级前缀

<span class="Summary">清晰地标注你的流水级变量。</span>

在实现多级流水线时，请标注变量，使每个变量与哪个流水级的关联关系一目了然。例如，一个三级流水线可以使用前缀 `p1_`、`p2_` 和 `p3_` 来指示哪个信号关联到哪一级。

清晰地标注信号所属的流水级，有助于检测和避免这样的 bug：在某个流水级中有效的信号被误用到了另一个流水级。

示例：

<div class='goodcode'></div>

```verilog
// 流水级 1：
always @(posedge clk) begin
  p1_x <= in_x;
  p1_y <= in_y;
  p1_valid <= in_valid;
end

// 流水级 2：
always @(posedge clk) begin
  p2_product <= p1_x * p1_y;
  p2_valid <= p1_valid;
end

// 流水级 3：
always @(posedge clk) begin
  p3_accumulator <= p3_accumulator + p2_product;
  p3_valid <= p2_valid;
end
```

注意：本指南区分*延迟信号*与*流水线*。*延迟信号*是独立存在、延迟若干个时钟周期的信号。*流水线*是如上一示例那样跨若干时钟周期的一组信号。在该示例中，valid 信号是原始 in_valid 信号的延迟版本，但其他信号并不是延迟信号。流水线命名约定强调的是将同一级中的信号归为一组，而不是它们相对于源头的延迟量。对流水级使用前缀、对延迟信号使用后缀，使得这一区分清晰明了。详见[延迟信号后缀](#delayed-signal)。

<a id="signal-suffixes"></a>

### 后缀

对于具有特殊含义的信号，存在一些标准后缀。只有当确实打算表达这些标准含义时，信号才可以以这些后缀结尾。

以下汇总了一些常见的后缀约定：

*   尽可能以[单位](#signal-units)作为后缀。
*   `_n` 后缀表示[低电平有效信号](#active-low-signals)。
*   成对使用时，`_n` 和 `_p` 后缀表示[差分信号对](#differential-pairs)。
*   `_ready`、`_valid` 和 `_valid_next` 后缀应当符合标准化的 [Ready/Valid 语义](#ready-valid)。
*   `_req` 和 `_ack` 后缀应当符合标准化的[请求/应答语义](#req-ack)。
*   `_next` 和 `_le` 后缀表示[时钟寄存器](#registers)的[数据输入和加载使能输入](#registers)。
*   `_d` 后缀表示[信号延迟一个时钟周期的副本](#delayed-signal)。
*   `_sMpN` 和 `_uMpN` 后缀（其中 M 和 N 是整数）表示[定点信号](#fixed-point-signals)。
*   在单个信号上组合多个后缀时，遵循标准化的[后缀顺序](#suffix-ordering)。

<a id="signal-units"></a>

#### 指定单位

与[常量](#constant-units)一样，应在信号的符号名中包含该信号的单位。计数器必须指明它在计数什么。地址信号必须命名成能指示被索引对象的字长的形式。

无单位的信号（例如，`foo_is_enabled`）不受此规则约束。此外，一些标准接口（例如 AXI-M）具有标准化的信号命名。在这种语境下，标准化的信号名（`waddr`）比更精确的名称（`write_byte_address`）更可取。

对于逻辑向量类型的信号，优先按最低有效位为 0 的假设来指定单位。如果这样做不实际且需要 bit slicing（位切片），那么信号名必须编码该位向量范围。

示例：

*   `write_byte_address` 比 `write_address` 更清晰。

*   `max_mibytes_per_sec` 比 `max_rate` 更清晰。

*   `packet_size_beats` 或 `packet_size_kibytes` 比 `packet_size` 更清晰。

*   `cycle_counter` 或 `transfer_counter` 比 `counter` 更清晰。

*   对于一个 64 位信号 `foo_byte_address`，假定其定义为
    `logic [63:0] foo_byte_address`。那么以 4B 地址为单位的相应信号切片可以定义为
    `logic [61:0] foo_4byte_address` 或
    `logic [63:2] foo_63_2_byte_address`。

<a id="constant-units"></a>

#### 常量的单位

与[信号](#signal-units)一样，应在常量的符号名中包含该常量的单位（最好作为后缀）。此规则的例外情况是本质上无单位的常量，或者该常量描述的是默认单位类型 “位”。

示例：

<div class='goodcode'></div>

```verilog
localparam int InterfaceWidth = 64;  // 位
localparam int InterfaceWidthBytes = (InterfaceWidth + 7) / 8;
localparam int InterfaceWidth64bWords = (InterfaceWidth + 63) / 64;
localparam int ImageWidthPixels = 640;
localparam int Mega = 1000 * 1000;  // 无单位
localparam int Mebi = 1024 * 1024;  // 无单位
localparam int SystemClockHz = 200 * Mega;
```

<a id="active-low-signals"></a>

#### 低电平有效信号

<span class="Summary">`_n` 后缀表示低电平有效信号。</span>

建议避免使用低电平有效信号。如果使用了低电平有效信号，其名称中必须带有 `_n` 后缀。否则，所有信号都假定为高电平有效。

<a id="differential-pairs"></a>

#### 差分对

<span class="Summary">使用 `_p` 和 `_n` 后缀表示差分对。</span>

例如，`in_p` 和 `in_n` 构成一组差分对。

<a id="valid"></a>

#### Valid 限定后缀

<span class="Summary">`foo_valid` 指示 `foo_*` 信号何时有效。
</span>

以 “\_valid” 后缀命名的信号指示一组相关信号何时有效。由 “foo\_valid” 信号所标注的信号，必须全部具有相同的 “foo\_” 前缀。

以 “\_valid_next” 后缀命名的信号指示一组相关信号在下一个时钟周期何时有效（有别于
[`_next` 寄存器后缀](#registers)）。接口可以使用 `_valid_next` 代替 `_valid`，以提供提前的有效指示；以下适用于 `_valid` 的所有规则同样适用于 `_valid_next`。

当 “foo\_valid” 未被 assert 时，必须忽略 “foo\_” 组中的信号。

请注意，若同时存在以 `_ready` 结尾的信号，则表示使用了 [ready/valid flow control 语义](#ready-valid)。

例如：

<div class='goodcode'></div>

```verilog
output logic [`DATA_WORD] data,
output logic              data_valid,

output logic [`COMMAND_OP_WORD] command_operation,
output logic [`OPERAND_WORD]    command_operand_a,
output logic [`OPERAND_WORD]    command_operand_b,
output logic                    command_valid,
```

<a id="registers"></a>

#### 寄存器信号后缀

<span class="Summary">`_next` 和 `_le` 后缀具有与寄存器相关的标准含义。</span>

`_next` 后缀表示作为寄存器 D 输入的信号。因此，允许在接口信号和模块端口上使用 `_next` 后缀，以表示跨越层次边界传递的次态信号。

`_le` 后缀表示寄存器可选的加载使能信号。

示例：

<div class='goodcode'></div>

```verilog
logic [15:0] foo;  // 某寄存器的 Q 输出
logic [15:0] foo_next;  // 同一寄存器的 D 输入
logic        foo_le;  // foo 寄存器的加载使能

always @(posedge clk) begin
  if (foo_le) begin
    foo <= foo_next;
  end
end
```

此外：

`_inc` 后缀在实现计数器时表示递增使能信号。

`_clear` 后缀表示寄存器专用的同步清零操作。

<a id="delayed-signal"></a>

#### 延迟信号后缀

<span class="Summary">延迟单个时钟周期的信号必须以 `_d` 后缀结尾。</span>

如果某个信号只是另一个信号的延迟版本，则必须使用 `_d` 后缀来表示这种关系。

如果该信号再延迟一个时钟周期，则下一个信号必须用 `_d2` 后缀标识，然后是 `_d3`，依此类推。

示例：

<div class='goodcode'></div>

```verilog
always @(posedge clk) begin
  data_valid_d <= data_valid;
  data_valid_d2 <= data_valid_d;
  data_valid_d3 <= data_valid_d2;
end
```

注意：本指南区分*延迟信号*与*流水线*。*延迟信号*是独立存在、延迟若干个时钟周期的信号。*流水线*是跨若干时钟周期的一组信号。
[流水线具有不同的风格。](#pipelines)

<a id="fixed_point_signals"></a>

<a id="fixed-point-signals"></a>

#### 定点信号

<span class="Summary">用于定点运算的信号可以加后缀，以指示其符号、整数位数（对于有符号信号，包含符号位）以及小数位数。</span>

在具有多种定点数据类型的模块中，为信号名添加后缀可能有助于清晰地表达预期的设计行为。如果使用后缀，有符号信号的信号名必须采用 `_sMpN` 形式，无符号信号采用 `_uMpN` 形式。“N” 表示小数位数。“M” 表示整数位数，对于有符号信号包含符号位。此格式基于 [Q 表示法](https://en.wikipedia.org/wiki/Q_(number_format))。

示例：

<div class='goodcode'></div>

```verilog
// 有符号，3 位整数，12 位小数
logic signed [14:0] foo_s3p12;
// 无符号，4 位整数，9 位小数
logic [12:0] bar_u4p9;

// foo 和 bar 信号的加法结果
// 有符号，6 位整数，12 位小数
logic signed [17:0] foo_bar_s6p12;
assign foo_bar_s6p12 = foo_s3p12 + signed'({1'b0, bar_u4p9, 3'd0});
```

<a id="suffix-ordering"></a>

#### 后缀的顺序

<span class="Summary">在单个信号上组合多个后缀时，请按从内层语义限定符到外层时序限定符的顺序排列。</span>

当多个标准后缀适用于同一信号时，必须按以下顺序追加：

1.  **单位 / 语义限定符**：功能性限定符和单位（例如，`_bytes`、`_valid`、`_ready`、`_req`、`_ack`）。
2.  **定点格式**：定点格式说明符（`_sMpN`、`_uMpN`）。
3.  **低电平有效极性**：低电平有效指示（`_n`）。
4.  **差分极性**：差分对极性（`_p`、`_n`）。
5.  **级 / 延迟 / 寄存器限定符**：时序限定符（`_next`、`_le`、`_inc`、`_clear`、`_d`、`_d<N>`）。

示例：

<div class='goodcode'></div>

```verilog
// 语义/单位限定符位于寄存器/延迟后缀之前
logic foo_valid_d;
logic [15:0] packet_len_bytes_next;

// 定点格式位于寄存器/延迟后缀之前
logic signed [14:0] coeff_s3p12_next;

// 低电平有效位于寄存器/延迟后缀之前
logic rst_n_d;

// 低电平有效位于差分对之前
logic sync_n_p,  // 低电平有效同步对的正端
logic sync_n_n,  // 低电平有效同步对的负端

// 完整的多层链：语义限定符 -> 低电平有效 -> 延迟
logic dma_req_n_d;
```

<div class='badcode'></div>

```verilog
// 错误：寄存器/延迟后缀放在了语义或定点后缀之前
logic in_d_valid;
logic [15:0] packet_len_next_bytes;
logic signed [14:0] coeff_next_s3p12;

// 错误：差分后缀放在了低电平有效后缀之前
logic sync_p_n,
// 无法确定第二个 _n 表示差分还是低电平有效
logic sync_n_n,
```

<a id="macros"></a>

## 预处理指令与 pragma

本节给出关于使用 Verilog 预处理指令与 pragma 的指导。

<a id="global-macro-files"></a>

### 全局宏文件

<span class="Summary">全局宏文件是只包含[全局 define](#defines) 的文件。全局 define 只允许出现在全局宏文件中。</span>

全局宏文件与[包含文件](#include-files)不同。全局宏文件不得使用 `` `include `` 包含。它们的设计目标是让项目中所有源文件都能看到。

<a id="defines"></a>

### 宏定义

<span class="Summary">宏名必须为 `ALL_CAPS`（即只包含大写字母、数字或下划线）。</span>

**全局 define** 是[全局宏文件](#global-macro-files)中由反引号定义的宏，供项目中所有源文件共享。为减少命名空间冲突，全局 define 必须以一组相关宏的名称作为前缀，并在其后跟一对下划线：

<div class='goodcode'></div>

```verilog
// 以下是 DMA 块中 FOO 命名空间（可选）
// 的 BAR 宏。
`define DMA_FOO__BAR(params) \
    ...
```

对于 UVM 库中某个结构的自然扩展或缩写的全局 define，可豁免上述规则——可以用与 UVM 库相同的约定（即 `lower_snake_case`）来定义这类宏。

<span class="Summary">局部宏必须以单个下划线为前缀。</span>

**局部 define** 是反引号定义的宏，只能用于单个局部文件的作用域内。使用后必须显式 undefined，以避免污染全局宏命名空间。为表明某个宏仅供局部作用域使用，宏名必须以单个下划线为前缀。

为确保局部 define 始终保持局部，请注意不要在宏定义与 `` `undef `` 之间 `` `include `` 其他文件。

示例：

<div class='goodcode'></div>

```verilog
`define _MAKE_THING(_x) \
    thing i_thing_##_x (.clk(clk), .i(i##_x) .o(o##_x));
`_MAKE_THING(a)
`_MAKE_THING(b)
`_MAKE_THING(c)
`undef _MAKE_THING
```

<a id="standard-macros"></a>

### 标准宏

<span class="Summary">在可用时使用标准宏。</span>

只要可能，就复用标准宏库，而不要自行编写。本风格指南为下列标准宏提供了参考实现。

<a id="stringify-macro"></a>

#### STRINGIFY 宏

`STRINGIFY` 宏提供了一种将宏参数转换为字符串的标准方式。

<div class='goodcode'></div>

```verilog
`define STRINGIFY(_x) `"_x`"
```

例如：

<div class='goodcode'></div>

```verilog
`define DISPLAY_VALUE(_x) $display("%s: %p", `STRINGIFY(_x), (_x))
```

不要自行发明替代实现：

<div class='badcode'></div>

```verilog
// 这在所有工具上都无法工作，请改用 STRINGIFY：
`define BAD_DISPLAY_VALUE(_x) $display("%s: %p", "_``_x``_", (_x))
```

<a id="bounded-lookup-macro"></a>

#### BOUNDED\_LOOKUP 宏

`BOUNDED_LOOKUP` 宏提供了一种标准方式，用于在数组大小小于索引最大可能值时，构造对数组进行索引的右值。

Verilog 表达式 `array[index]` 对越界索引会返回 `'X`。此替代实现具有以下特性：

*   高效：索引中不必要的高位会被丢弃（对数组形成别名）。
*   安全：对其他所有越界索引都返回 '0。

<div class='goodcode'></div>

```verilog
`define BOUNDED_LOOKUP(__arr, __idx) \
    (($size(__arr) == 1'b1) ? __arr[$high(__arr)] \
    : (__idx[(($high(__arr) == 0) ? 1 : $clog2($high(__arr) + 1)) - 1 : 0] < $low(__arr) || \
       __idx[(($high(__arr) == 0) ? 1 : $clog2($high(__arr) + 1)) - 1 : 0] > $high(__arr)) ? '0 \
    : __arr[__idx[(($high(__arr) == 0) ? 1 : $clog2($high(__arr) + 1)) - 1 : 0]])
```

<a id="x-of-type-macro"></a>

#### X\_OF\_TYPE 宏

`X_OF_TYPE` 宏提供了一种将 `'X` 类型转换的标准方式。

<div class='goodcode'></div>

```verilog
`define X_OF_TYPE(__type) \
  (__type'({$bits(__type){1'bx}}))
```

<a id="assertion-macros"></a>

#### assertion 宏

<span class="Summary">使用 assertion（断言）库在整个设计中强制统一实现。</span>

以下是本文档所用标准 assertion 宏的参考实现。

<div class='goodcode'></div>

```verilog
// 并发断言，用于检查某个性质未被违反。
// 若复位有效，则该断言被禁用。采样事件为
// 时钟的上升沿。
`define ASSERT(__name, __prop, __clk, __rst) \
`ifdef ASSERT_ON \
  __name: assert property ( \
      @(posedge __clk) disable iff (__rst !== 0) (__prop)); \
`endif

// 并发断言，用于检查在非复位状态下某个表达式的求值结果是否为已知值
// （所有位均为 '0 或 '1）。
`define ASSERT_KNOWN(__name, __expr, __clk, __rst) \
  `ASSERT(__name, ~$isunknown(__expr), __clk, __rst)

// 静态断言，在精化（elaboration）阶段求值，用于检查某个表达式是否为真。
// 主要用于校验模块参数。
`define ASSERT_STATIC(__name, __expr) \
  `ifdef ASSERT_ON \
    if (!(__expr)) \
      $fatal(2, "Failed static assertion: %s: (%s) is not true.", \
        `"__name`", `"__expr`"); \
  `endif  // ASSERT_ON
```

<a id="synthesis-pragmas"></a>

### 综合 pragma

<span class="Summary">不要使用可能导致仿真与综合差异的综合 pragma。</span>

有一些 pragma 会影响设计数据库的生成，导致不同工具推断出不同的功能。它们可能引发难以调试的仿真-综合不匹配，而（视方法学而定）逻辑等价检查可能无法发现这些问题。这类 pragma 包括 `translate_off` 与 `translate_on`、`synthesis_off` 与 `synthesis_on`、`read_comments_as_hdl on` 与 `read_comments_as_hdl off`、`parallel case` 以及 `full case`。不要使用这些 pragma。

<a id="ifdef-directives"></a>

### `` `ifdef `` 指令

<span class="Summary">除非在规定的场景下，否则不要使用 `` `ifdef ``、`` `else ``、`` `elsif `` 或 `` `ifndef `` 编译指令。</span>

应尽可能避免使用 `` `ifdef ``。误用 `` `ifdef `` 风格的编译指令会对代码覆盖率产生负面影响，并可能导致仿真与综合之间出现不一致。对于大多数用例，独立的源单元或 generate-if 语句是更好的解决方案。

允许以下例外。

<a id="ifdef-simulation"></a>

#### `` `ifdef SIMULATION ``

只能以增量方式使用，用于添加调试逻辑或日志语句。SIMULATION 通常在仿真环境中定义，且绝不会在任何其他环境中定义。

不要使用 SIMULATION 宏在 RTL 与行为模型之间进行选择（参见[反模式](#ifdef-antipatterns)）。不要使用 SIMULATION 宏来包裹简单 assertion（参见 [ASSERT_ON](#ifdef-assert_on)）。

例如：

<div class='goodcode'></div>

```verilog
`ifdef SIMULATION

state_t prev_state = IDLE;
always @(state) begin
  $display("%t: %m: state transition: %s -> %s",
           $time, prev_state.name(), state.name());
  prev_state = state;
end

`endif  // SIMULATION
```

<a id="ifdef-assert_on"></a>

#### `` `ifdef ASSERT_ON ``

只能以增量方式使用，用于添加 assertion 或 assertion 专用的建模代码。这样在需要更快仿真时，可以方便地关闭 assertion。实现该开关的宏参见[assertion 宏](#assertion-macros)一节。

例如：

<div class='goodcode'></div>

```verilog
`ifdef ASSERT_ON

int outstanding_credits = 0;
always @(posedge clk) begin
  if (credit) outstanding_credits += 1;
  if (valid)  outstanding_credits -= 1;
  if (rst)    outstanding_credits = 0;
end

credits_never_underflow: assert property (
  @(posedge clk) disable iff (rst)
  outstanding_credits >= 0);

`endif  // ASSERT_ON
```

<a id="ifdef-fpv_on"></a>

#### `` `ifdef FPV_ON ``

只能以增量方式使用，用于添加仅供形式化性质验证（formal property verification）工具使用的监视器与逻辑。

<a id="ifdef-simulator"></a>

#### `` `ifdef <simulator> ``

某些仿真器具有需要预处理保护的仿真器专用调试特性。任何功能性 RTL 都绝不能被 `` `ifdef <simulator> `` 块包裹。

用于标识受支持仿真器的合法名称为：

*   `VCS`：用于 Synopsys VCS 仿真器。
*   `INCA`：用于 Cadence Incisive 仿真器。
*   `XCELIUM`：用于 Cadence Xcelium 仿真器。
*   `DSIM`：用于 Metrics DSim 仿真器。

<div class='goodcode'></div>

```verilog
`ifdef VCS
  $stack();
`endif  // VCS
```

<a id="ifdef-technology"></a>

#### `` `ifdef <technology> ``

允许使用 `` `ifdef `` 指令在由特定技术（标准单元库、仿真加速、工艺、FPGA 架构）启用的实现之间进行选择。

若使用，则必须始终存在描述默认实现的有效 `` `else `` 分支。还必须有针对所有技术分支的单元测试。

部分标准名称为：

*   `EMULATION`：用于仿真加速专用的代码。
*   `FPGA`：用于 FPGA 专用的代码。

<a id="ifdef-antipatterns"></a>

#### `` `ifdef `` 反模式

不要用 `` `ifdef `` 启用特性。请改用参数与 generate-if 语句。

不要使用类似 `` `ifdef DISABLED `` 的指令来禁用代码块。请改为删除死代码。

不要使用 include guard。请使用顺序正确的编译文件列表（flist），从而无需 include guard。详情参见 [Include Guard](#include-guards) 一节。

<a id="ifdef-exceptions"></a>

#### `` `ifdef `` 例外

总会有无法预料的特殊情况。如果你的项目必须使用非标准的 `` `ifdef `` 指令，请遵循以下准则：

*   实际部署的规范设计，就是在不设置任何 define 时所表示的设计。

*   在项目文档中清楚地说明并论证你的宏（不要使用“临时”的 `` `ifdef `` 宏）。

*   为宏名加上唯一的项目命名空间标识作为前缀。例如，为避免项目之间的命名空间冲突，`FOOBAR__DEBUG` 优于 `DEBUG`。

*   选择蕴含正向启用语义的宏名。例如，`FOOBAR__PERF_COUNTERS` 优于 `FOOBAR__DISABLE_PERF_COUNTERS`。

<a id="includes"></a>

### 包含

<a id="include-files"></a>

#### 包含文件

<span class="Summary">供 [`` `include ``](#include-directives) 使用的文件称为“包含文件”。</span>

<a id="include-directives"></a>

#### 包含指令

<span class="Summary">仅将 `` `include `` 指令用于把文件包含进 Verilog package 文件，或用于包含带代码片段的文件。</span>

不得使用包含指令来让每个文件都能独立编译。请改用顺序正确的编译文件列表与多文件编译单元（Multi-File Compilation Unit，MFCU）模式。

只有少数几种情况允许使用包含指令：

1.  允许将文件包含进 Verilog package 文件。每个文件只能被包含进一个 package。

    <div class='goodcode'></div>
    
    ```verilog
    package foo_pkg;
      // 好：将大型 package 拆分为更小的文件是可以的。
      `include "foo_functions.svh"
    endpackage
    ```

    <div class='badcode'></div>
    
    ```verilog
    // 因为模块 'foo_top' 依赖 'foo_pkg'，所以包含该 package。
    // 差：可能导致 package 被重复声明。
    `include "foo_pkg.sv"
    module foo_top;
      localparam foo_pkg::data_t data = 0;
    endmodule
    ```

1.  仅在代码片段无法包装进其自身的模块或 package 时，才允许包含带代码片段的文件。

    <div class='goodcode'></div>
    
    ```verilog
    module foo (
        `include "generated_signals.svh"  // 好：无法被包装的代码片段
    );
    endmodule
    ```

    <div class='badcode'></div>
    
    ```verilog
    module foo ();
      `include "common_assertions.svh"  // 差：应改为包装到模块中
    endmodule
    ```

<a id="include-guards"></a>

#### Include Guard

<span class="Summary">不要使用 include guard。</span>

Include guard 用于防止在同一翻译单元内的重复展开。不得使用它们，因为本风格指南关于 [include](#include-directives) 使用的现行规则已经能避免这种情况发生。

<div class='badcode'></div>

```verilog
// 差：不需要 include guard。
`ifndef PATH_TO_MY_CODE_VH_
`define PATH_TO_MY_CODE_VH_
...
`endif  // PATH_TO_MY_CODE_VH_
```

<a id="stopping-compilation"></a>

### 终止编译

<span class="Summary">使用 `` `DIE() `` 宏来使编译失败。</span>

使用这个（未定义的）宏，可以让缺少预处理能力的工具（例如代码搜索与 IDE 大纲生成器）也能解析源文件。以字符串形式向 `` `DIE `` 传入说明。此约定不依赖任何其他宏文件。

<div class='goodcode'></div>

```verilog
`ifndef USING_SIMULATOR_A
`ifndef USING_SIMULATOR_B
`DIE("Unknown or unsupported simulator.")
`endif  // USING_SIMULATOR_B
`endif  // USING_SIMULATOR_A
```

<div class='badcode'></div>

```verilog
`ifndef USING_SIMULATOR_A
`ifndef USING_SIMULATOR_B
Error: intentional syntax error makes this unparseable without preprocessing
`endif  // USING_SIMULATOR_B
`endif  // USING_SIMULATOR_A
```

<a id="modules-and-packages"></a>

<a id="modules"></a>

## 模块

<a id="module-header-definition"></a>

### 模块头部定义

<span class="Summary">使用 Verilog-2001 的完整端口声明风格，并采用以下格式。</span>

使用 Verilog-2001 的端口与 I/O 合并声明风格。不要使用 Verilog-95 的列表风格。模块头部中的端口声明必须完整声明端口名、类型与方向。

时钟端口必须声明在端口列表的最前面，其后是所有复位输入。

对于带声明的端口列表或参数列表，每个列表的右括号必须单独成行，且位于第零列。左括号必须与模块名或前一个列表的右括号位于同一行。以下规则为例外：

*   如果某个列表没有声明，则括号是可选的。若使用括号，则左右括号必须位于同一行。
*   如果使用了 import 语句，则其后列表的左括号必须单独成行。

每条 [import 语句](#package-imports)都必须单独占用一行代码。

<a id="module-header-definition-examples"></a>

#### 模块头部定义示例

不带参数的模块头部示例：

<div class='goodcode'></div>

```verilog
module foo (
    input  logic clk,
    input  logic rst,
    input  logic [7:0] d,
    output logic [7:0] q
);
```

带[参数声明](#parameterized-module-declaration)的模块头部示例：

<div class='goodcode'></div>

```verilog
module foo #(
    parameter int Width = 8
) (
    input  logic clk,
    input  logic rst,
    input  logic [Width-1:0] d,
    output logic [Width-1:0] q
);
```

带 [import 语句](#package-imports)的模块头部示例：

<div class='goodcode'></div>

```verilog
module foo
  // 导入该 package 以便在头部定义中使用。
  // 这是模块内的完整语句，因此缩进一级。
  import foo_pkg::AddrWidth;
#(
    parameter int DataWidth = 8
) (
    input  logic clk,
    input  logic rst,
    input  logic [AddrWidth-1:0] addr,
    input  logic [DataWidth-1:0] d,
    output logic [DataWidth-1:0] q
);
```

不要使用 Verilog-95 风格：

<div class='badcode'></div>

```verilog
module foo (a, b, c, d);
  input  logic [2:0] a;
  output logic b;
...
```

<a id="module-names"></a>

#### 模块名

<span class="Summary">设计的顶层模块 `[design]` 必须命名为 `[design]_top`。单元测试模块名以 `_test` 结尾。</span>

模块名必须使用 `lower_snake_case`，并且只能包含小写字母数字字符与下划线。即使模块名包含专有名词（例如项目名称），也应使用小写。

顶层模块必须命名为 `[design]_top`。例如，Snout 的顶层模块必须命名为 `snout_top`。在此语境下，“顶层模块”是指逻辑设计层次中可能的最高层级，即引脚级接口。

单元测试模块必须以字符串 “\_test” 结尾。例如，`dma_controller_test`。

<a id="parameterized-objects"></a>

<a id="parameterized-module-declaration"></a>

#### 参数化模块

<a id="when-to-parameterize"></a>

#### 何时使用参数化

使用模块参数来创建可定制的模块。

使用参数化模块的示例如下：

-   当某个模块将被 instantiate 多次，且需要由参数加以区分时。
-   作为一种针对特定总线宽度特化模块的手段。
-   作为一种记录哪些设计级参数允许在模块内修改的手段。

不要使用模块参数在设计层次中传递常量（请使用 [package 常量](#constants)），也不要用于声明作用域局限于模块内部的常量（请使用 [`localparam`](#constants)）。

如需进一步阅读，请参见 [New Verilog-2001 Techniques for Creating Parameterized Models](https://opencw.aprende.org/courses/electrical-engineering-and-computer-science/6-884-complex-digital-systems-spring-2005/related-resources/parameter_models.pdf)。

<a id="naming-module-parameters"></a>

#### 命名模块参数

`UpperCamelCase` 是模块参数名推荐使用的风格，但以下情况除外：

*   出于历史原因，可以允许使用 `ALL_CAPS`，且
*   对于类型参数，为与其他[类型的命名](#structs-unions)保持一致，要求使用 `lower_snake_case_t`。

<a id="parameter-port-lists"></a>

#### 使用 ANSI 风格的参数端口列表

使用参数端口列表来声明参数化模块，而不要使用 `defparam`。

<div class='goodcode'></div>

```verilog
module foo #(
    parameter int ParameterName = 1,
    parameter type type_parameter_name_t = logic
) (
    input  type_parameter_name_t ib_headward,
    ...etc...
```

<a id="parameter-defaults"></a>

#### 参数默认值

赋予可调参数的默认值必须是合理的（即默认值必须代表一个有效的设计）。

如果省略参数的默认值赋值有助于缓解潜在的集成缺陷，则允许省略。

例如，[可复用 IP](#reusable-ip) 的时钟频率参数可能在大多数 instantiation 中都会被重新赋值。在这种情况下，设计者可以选择省略默认值，以消除无意中遗留某个参数未赋值的可能性。

由于工具支持不一致，不允许为复合类型参数省略默认值。

<a id="parameter-data-type"></a>

#### 指定参数数据类型

显式声明参数的类型。对所有简单的数值型参数（例如数量），使用类型 “int”（有符号整数）。始终编写 assertion 来校验参数（边界检查等）。参考实现参见[assertion 宏](#assertion-macros)一节。

例如：

<div class='goodcode'></div>

```verilog
module cdc_fifo #(
    parameter int Width = 16,
    parameter int Depth = 4
) (
    ...
);

  `ASSERT_STATIC(width_must_be_positive_A, Width > 0)
  `ASSERT_STATIC(depth_greater_than_1_A,   Depth > 1)
```

### 模块 instance

<a id="module-instance-names"></a>

#### 模块 instance 名称

<span class="Summary">所有模块 instance 名称都必须以所 instantiate 的模块作为开头。</span>

所有模块 instance 名称都必须等于模块名再加上一个可选的唯一后缀。该唯一后缀可视情况为字符串或数字。此命名约定的目的是便于将 instance 名称映射到模块名，尤其是在模块名不易获得的场景中（例如综合报告、assertion 等）。

若此风格会降低代码的总体可读性（例如处理过长且难以阅读的库模块名时），可以例外处理。在这种情况下，模块名必须遵循项目特定的模式，以便能容易地识别出原始模块。

合法 instance 名称的一些示例：

<div class='goodcode'></div>

```verilog
// 模块内 my_decoder 的单个实例：
my_decoder my_decoder ( ... );

// 一组带编号的实例：
my_counter my_counter0 ( ... );
my_counter my_counter1 ( ... );

// 一组以符号命名的实例：
my_fifo my_fifo_foo ( ... );
my_fifo my_fifo_bar ( ... );

// 描述性后缀：
nand nand_this_that (.a(this), .b(that), .y(not_this_and_that));
register #(10) register_foo (.d(foo_next), .q(foo), .clk, .rst);
sram sram_bar (.address(bar_address), .data(bar_data), .clk, .rst);
```

<a id="module-instance-named-ports"></a>

#### 使用命名端口

<span class="Summary">使用命名端口来完整指定所有 instantiation（实例化）。</span>

在 instantiation 时把信号连接到端口，请使用命名端口风格，如下所示：

<div class='goodcode'></div>

```verilog
my_module my_module(
    .clk(clk),
    .rst(rst),
    .in(from_here),
    .out(to_there)
);
```

如果端口与所连接的信号同名，可以使用 `.port` 语法（不带括号）来表示连接关系。例如：

<div class='goodcode'></div>

```verilog
my_module my_module(
    .clk,
    .rst,
    .in(from_here),
    .out(to_there)
);
```

所有已声明的端口都必须出现在 instantiation 块中。未使用的输出必须显式写为不连接（例如：`.output_port()`），未使用的输入必须显式接零（例如：`.unused_input_port(8'd0)`）。

不允许使用 `.*`。

不要使用位置参数把信号连接到端口。

请按端口在模块中定义的顺序 instantiate 端口。

<a id="port-connections-on-module-instances-must-always-match-widths-correctly"></a>

#### instance 连接位宽

模块 instance 上的端口连接必须始终正确匹配位宽。

只要实际可行，建议使用显式位宽，而不要依赖 Verilog 的隐式零扩展与截断操作。

示例：

<div class='goodcode'></div>

```verilog
my_module my_module (
    .thirty_two_bit_input({16'd0, sixteen_bit_word})
);
```

<div class='badcode'></div>

```verilog
my_module my_module (
    // 错误地从 16 位隐式扩展到 32 位
    .thirty_two_bit_input(sixteen_bit_word)
);
```

<a id="module-instantiation"></a>

#### 参数化模块 instantiation

<span class="Summary">对所有 instantiation 都使用命名参数。</span>

instance 必须按[模块 instance 名称](#module-instance-names)中的规定来命名。

在参数化 instance 时，不要按位置指定参数。请按如下方式使用命名参数风格指定参数：

<div class='goodcode'></div>

```verilog
my_module #(
    .Height(5),
    .Width(10)
) my_module (...);
```

<div class='badcode'></div>

```verilog
my_module #(5, 10) my_module (...);
```

不要使用 `defparam`。

#### 递归 instantiation

<span class="Summary">不要递归地 instantiate。</span>

模块不得递归地 instantiate 自身。

<a id="generate-constructs"></a>

### Generate 结构

<span class="Summary">始终为 generate 结构块命名。块名必须以 “gen_” 前缀开头。</span>

使用 generate 结构时，始终为每个生成的代码块显式命名。为 generate if 语句的每个可能结果命名，并为 generate for 语句的迭代块命名。

所有 generate 结构块名都必须以 “gen_” 前缀开头。

这可以确保不同工具所生成的层次化信号名保持一致。

条件式 generate 结构的示例：

<div class='goodcode'></div>

```verilog
if (TypeIsPosedge) begin : gen_posedge_type
  always @(posedge clk) foo <= bar;
end else begin : gen_negedge_type
  always @(negedge clk) foo <= bar;
end
```

循环式 generate 结构的示例：

<div class='goodcode'></div>

```verilog
for (genvar bus = 0; bus < NumberOfBuses; bus++) begin : gen_my_buses
  my_bus #(.index(bus)) my_bus (.foo(foo), .bar(bar[bus]));
end
```

不要用额外的 `begin` 块包裹 generate 结构。

不要使用 generate 区域（`generate`、`endgenerate`）。

<a id="problematic-floating-begin-end"></a>

#### 悬空的 begin-end 块

除用于 `loop`、`if` 或 `case` generate 结构之外，使用 generate 块不符合 LRM。虽然某些工具可能接受此类用法，但本指南禁止这类“裸”generate 块。请注意，类似的“顺序块”（sequential block）结构符合 LRM，是允许的。

<div class='badcode'></div>

```verilog
module foo (
    input  logic bar,
    output logic foo
);
  begin  // 非法的 generate 块
    assign foo = bar;
  end
endmodule
```

<a id="packages"></a>

## 包

<a id="package-declaration"></a>

### 包的声明

关于包的声明没有特殊的指导。

<a id="package-names"></a>

#### 包名

包名必须使用 `lower_snake_case`，并且只能包含小写字母数字字符和下划线。包名必须以 `_pkg` 后缀结尾。

<a id="package-dependencies"></a>

### 包的依赖

<span class="Summary">包之间不得存在循环依赖。</span>

包文件可以依赖其他包文件中的常量和类型，但不得存在任何循环依赖。也就是说：如果包 A 依赖包 B 中的某个常量，那么包 B 不得依赖包 A 中的任何内容。虽然 SystemVerilog 语言规范允许循环依赖，但使用循环依赖可能会导致某些工具出现问题。

例如：

<div class='badcode'></div>

```verilog
package foo_pkg;
  parameter int PageSizeBytes = 16 * bar_pkg::Kibi;
  ...
endpackage

package bar_pkg;
  // Bad: 循环依赖，包 "bar_pkg" 不得
  // 依赖 "foo_pkg" 中的任何内容
  import foo_pkg::PageSizeBytes;
  ...
endpackage
```

<a id="package-imports"></a>

### 包的导入

允许在局部作用域（例如模块或包）中导入包。建议使用显式导入，因为这样可以清楚地看出每个内容的来源。如果有合理的理由认为降低冗余度可以增强可读性，则允许使用通配符导入。

不得将包导入全局作用域，因为这会增加冲突的风险。

<div class='goodcode'></div>

```verilog
module foo
  import bar_pkg::AddressWidth; // Good: 允许在端口列表中使用包对象
(
    input bar_pkg::data_t data,  // 在端口列表中使用完全限定名
    input logic [AddressWidth-1:0] addr,  // 在端口列表中使用导入的参数
    ...
);
  import foo_pkg::*;  // Good: 但要注意潜在的冲突
  import bar_pkg::PageSizeBytes;  // Good: 优先使用显式导入
```

<div class='badcode'></div>

```verilog
import foo_pkg::*;  // Bad: 污染全局命名空间
module foo
(
    input  data_t data,
    ...
);
```

<a id="interfaces"></a>

## 接口

<a id="interfaces-overview"></a>

### 概述

业界普遍希望可在综合的代码中采用接口（DV 代码可以且确实在使用接口）。然而在实践中，项目发现使用接口时会遇到若干特殊行为和挑战。这些包括：

-   工具支持（尽管这方面正在不断改善）。
-   全局作用域（如何仅通过接口 ECO 修复单个模块）。
-   与顶层物理设计流程（例如，强制位展开/bit-blasting）之间具有挑战性的交互。
-   声明和 instantiate 时需要大量的“额外输入”。

由于接口的许多优点都可以通过结构体实现，因此允许使用接口所带来的成本超过了其收益。或许可以定义一套最佳实践，以发挥接口的潜力。采用接口需要将此类最佳实践纳入风格指南。

<a id="declarations"></a>

<a id="ports-and-signals"></a>

## 端口、信号与常量

### 概述

*   [声明所有信号](#declare-all-signals) 并
    [使用 `logic`](#use-logic-for-synthesis)：`logic foo;`
*   [信号使用 lower_snake_case 命名](#signal-naming)。
*   [避免默认端口值](#port-defaults)。
*   [如何声明常量](#constants)。
*   [如何声明结构体和联合体](#structs-unions)。
*   [如何声明枚举](#enumerations)。
*   [使用 packed 数组和结构体](#packed-unpacked)。
*   [packed 数组为小端序](#packed-ordering)：`logic [7:0] byte;`
*   [unpacked 数组为大端序](#unpacked-ordering)：`byte_t arr[0:N-1];`

此外，特定命名约定的语义在单独的[命名约定](#naming-conventions)章节中详述。

<a id="declare-all-signals"></a>

### 声明所有信号

<span class="Summary">信号必须先声明后使用。这意味着不得使用隐式线网声明。</span>

所有信号都必须在使用前显式声明。所有已声明的信号都必须指定数据类型。正确的设计中不包含推断出的线网。

在模块内部，建议将信号、类型、枚举和 localparam 声明在靠近其首次使用的位置。这样便于读者找到声明并查看信号类型。

<a id="use-logic-for-synthesis"></a>

### 综合时使用 `logic`

<span class="Summary">综合时使用 `logic`。必要时允许使用 `wire`。</span>

可综合 RTL 中的所有信号都必须以 4 态数据类型实现。这意味着所有信号最终都必须由存储类型为 `logic` 的线网构成。虽然 SystemVerilog 确实提供了其他具有 4 态存储的数据原语（例如 `integer`），但这些原语容易引起误解和误用。

例如：

<div class='goodcode'></div>

```verilog
logic signed [31:0] x_velocity;  // 明确表达意图：一个有符号 32 位整数。
typedef logic [7:0] byte_t;
```

<div class='badcode'></div>

```verilog
bit signed [63:0] stars_in_the_sky;  // 2 态逻辑不属于 RTL
int grains_of_sand;  // 或者等等，我是指 integer 吗？很容易混淆！
```

允许使用 wire 作为同时声明线网并执行连续赋值的简写形式。注意不要将连续赋值与初始化混淆。例如：

<div class='goodcode'></div>

```verilog
wire [7:0] sum = a + b;  // 连续赋值

logic [7:0] acc = '0;  // 初始化
```

在某些不适合使用 `logic` 的场合存在例外。例如，连接到双向（`inout`）端口的线网必须使用 `wire` 声明。这些例外必须用简短的注释说明理由。

DV 可以使用 2 态逻辑，但 4 态信号与 2 态信号之间的所有接口都必须在解析为 2 态变量之前对 4 态线网进行 `X` 检查 assertion。

<a id="signal-conventions"></a>

<a id="signal-naming"></a>

### 信号命名

<span class="Summary">命名信号时使用 `lower_snake_case`。</span>

在此上下文中，**信号**指的是 SystemVerilog 设计中的线网、变量或端口。

信号名可以包含小写字母数字字符和下划线。

**直接**连接到芯片主 IO 焊盘（例如 die IO、ASIC 封装 IO 或 FPGA IO 缓冲）的端口可以使用 `UPPER_SNAKE_CASE`。

<div class='goodcode'></div>

```verilog
module chip_top (
    input logic RESET_N,
    output logic LINK_LED,
    inout wire SPI_DATA
);
```

有许多与信号命名相关的命名约定，这些约定相当复杂，值得在[风格指南中单独用一节](#naming-conventions)来阐述。

<a id="port-defaults"></a>

### 默认端口值

<span class="Summary">不要使用默认端口值。</span>

默认端口值是赋给模块输入端口的一个常量表达式。被赋予常量表达式的输出端口不视为默认值，是允许的。

<div class='goodcode'></div>

```verilog
module foo (
    // 输入 d 必须在该模块被实例化时赋值
    input logic d,
    // 这是对输出 q 的初始化，是可以的
    output logic q = '0
);
```

<div class='badcode'></div>

```verilog
module foo (
    // Bad: 不要为输入端口赋予默认值
    input logic d = '0,
    ...
);
```

<a id="constants"></a>

### 常量

<span class="Summary">在设计包文件中使用 parameter 声明设计级常量。使用 `localparam` 声明局部常量。</span>

在此上下文中，**常量**与诸如[参数化模块](#parameterized-module-declaration)、类等对象的可调参数是不同的。

#### 声明常量

声明常量时：

*   在包内，使用 `parameter`。
*   在模块或类内，使用 `localparam`。

推荐的定义常量的方法是声明一个 `package`，并在该包内将所有常量声明为 `parameter`。

在设计的设计[包文件](#standard-files)中定义设计级常量。

其他包也可以声明自己的 `parameter` 常量，以便于创建[可复用 IP](#reusable-ip)。

<a id="naming-constants"></a>

#### 常量命名

对于不可变常量，推荐使用 `UpperCamelCase` 风格。例外情况是：

*   声明[枚举类型](#enumerations)时，使用 `kCamelCase` 声明枚举常量。

<a id="constant-data-type"></a>

#### 指定常量数据类型

显式声明常量的类型。对于所有简单的数值参数（例如数量），使用 “int” 类型（有符号整数）。

<a id="magic-numbers"></a>

#### 避免魔法数字

<span class="Summary">建议使用以符号命名的[常量](#constants)来代替未命名的数值常量（即魔法数字）。</span>

尽量为常用的常量赋予符号名称，而不是反复键入魔法数字。

<div class='goodcode'></div>

```verilog
// 为值 0xD5 声明一个以符号命名的常量
localparam logic [DataWidthBits-1:0] StartFrameDelimiter = 8'hD5;
...
// 具名常量有助于使代码更清晰
if (data == StartFrameDelimiter) begin
  next_state = kRxData;
end
```

<div class='badcode'></div>

```verilog
// Bad: 这个数字有什么含义？
if (data == 8'hD5) begin
  next_state = kRxData;
end
```

在添加符号名称没有带来任何价值的情况下，未命名的数值常量是可以接受的。这类常量不视为魔法数字。

<div class='goodcode'></div>

```verilog
// 计数器使用了未命名常量 1，但其含义显而易见
cycle_cnt <= cycle_cnt + 1;
```

#### 参数端口列表中的 `localparam`

通常，模块作用域内的常量（包括由[模块参数](#parameterized-module-declaration)派生的常量）会在模块体内[靠近首次使用处](#declare-all-signals)声明为 localparam。有时会有这样的需求：使用模块作用域内的常量（可能由模块参数派生）来控制模块端口的尺寸。应在模块端口列表中将这类常量声明并定义为 `localparam`，以防止它们在模块被 instantiate 时被覆盖。

<div class='goodcode'></div>

```verilog
module foo #(
    parameter int NumEntries = 1,  // 可调参数
    localparam int IndexWidth = $clog2(NumEntries)  // 不得被覆盖
) (
    input [IndexWidth-1:0] foo
);

  localparam int Bar = 7;
...
endmodule
```

<div class='badcode'></div>

```verilog
module foo #(
    localparam int Bar = 7,  // Bad: Bar 是常量，应放在靠近使用处的位置
    parameter int NumEntries = 1,
    parameter int IndexWidth = $clog2(NumEntries)  // Bad: IndexWidth 与 NumEntries 相关联
) (
    input [IndexWidth-1:0] foo
);
  ...
endmodule
```

<a id="packed-unpacked"></a>

### packed 与 unpacked

对于可综合的信号，使用 packed 数组和结构体。unpacked 数组适用于 SRAM 的行为模型和 DV 代码。

<a id="positive-array-bounds"></a>

### 正的数组边界

声明向量和数组时，msb 和 lsb 必须为非负值。

<div class='goodcode'></div>

```verilog
logic [14:0] foo;
```

<div class='badcode'></div>

```verilog
logic [13:-1] foo;
```

<a id="packed-ordering"></a>

### packed 顺序

<span class="Summary">位向量和 packed 数组必须为小端序。
</span>

声明位向量和 packed 数组时，最高有效边界（冒号左侧）的索引必须大于或等于最低有效边界（冒号右侧）的索引。这种位向量声明风格使 packed 变量保持小端序。

例如：

<div class='goodcode'></div>

```verilog
typedef logic [7:0] u8_t;
logic [31:0] u32_word;
u8_t [1:0] u16_word;
u8_t byte3, byte2, byte1, byte0;
assign u16_word = {byte1, byte0};
assign u32_word = {byte3, byte2, u16_word};
```

<a id="unpacked-ordering"></a>

### unpacked 顺序

<span class="Summary">unpacked 数组必须为大端序。</span>

声明 unpacked 数组时，冒号左侧的索引必须小于或等于冒号右侧的索引。

使用更简短的记法 `[size]` 声明从零开始的 unpacked 数组。可以理解 `[size]` 等价于大端序声明 `[0:size-1]`。

直接对整个 unpacked 数组进行赋值是可以接受的，但不推荐，因为将大端序的 unpacked 数组与小端序的 packed 数组混用容易发生顺序颠倒的错误。尽可能按索引逐个赋值元素（对于参数数组，在没有常量函数的情况下无法逐元素赋值，此时可以谨慎地直接初始化 unpacked 数组）。

<div class='goodcode'></div>

```verilog
// Good: 按索引逐个赋值非打包数组元素，以避免
// 顺序颠倒的错误。
logic [15:0] word_array[3];
assign word_array[0] = word0;
assign word_array[1] = word1;
assign word_array[2] = word2;

// 可以接受，但不建议用于信号：避免对整个非打包
// 数组赋值。结果：word_array[0] == word0、word_array[1] == word1、
// word_array[2] == word2。
assign word_array = '{word0, word1, word2};

// 对参数可以接受，但要注意大端序（[0:3]）的顺序。
// 结果：Vec[0] == 0、Vec[1] == 1、Vec[2] == 2、Vec[3] == 3。
parameter int Vec[4] = '{0, 1, 2, 3};
```

*理由：* 对于 unpacked 数组，选择大端序而不是小端序，是因为：

*   unpacked 数组优先使用类 C 的 `[size]` 声明，它等价于 `[0:size-1]`。
*   `foreach` 结构的典型用法要求使用大端序，因为该结构会创建一个增量为正的循环变量。

此规则仅适用于变量和参数，不适用于 instance 数组等其他内容。instance 数组的声明必须使 instance 的顺序与 packed 端口的顺序一致。

<a id="struct-union-conventions"></a>

<a id="structs-unions"></a>

### 结构体与联合体

#### 声明结构体和联合体

<span class="Summary">使用 typedef 为结构体和联合体命名。</span>

始终使用 `typedef` 为 `struct` 和 `union` 类型命名。不允许使用匿名类型，因为它们不可复用。结构体类型名只能包含小写字母数字字符和下划线，并以 `_t` 结尾。

<div class='goodcode'></div>

```verilog
typedef struct packed {
  logic  dir;
  int    value;
} data_t;  // 创建了新的具名类型

data_t packet;
```

<div class='badcode'></div>

```verilog
struct packed {  // 缺少 typedef
  logic  dir;
  int    value;
} packet;  // 匿名结构体类型
```

#### 联合体成员命名

<span class="Summary">联合体成员名必须以 as_* 为前缀。</span>

始终以 `as_*` 为联合体成员名加前缀。一致的命名约定使联合体类似类型转换的行为更加明确，从而减少理解具有深层嵌套结构体或联合体类型层级的 RTL 所需的精力。

<div class='goodcode'></div>

```verilog
typedef union packed {
  read_id_t   as_read_id;  // as_read_id 前缀用于引用 read_id_t 类型。
  write_id_t  as_write_id;
} id_t;

assign write_id = cmd.id.as_write_id;
```

<div class='badcode'></div>

```verilog
typedef union packed {
  read_id_t   read_id;  // 缺少 as_*
  write_id_t  write_id;
} id_t;

assign write_id = cmd.id.write_id;
```

<a id="enumerations"></a>

### 枚举

<span class="Summary">将枚举类型命名为 `snake_case_t`（或 `snake_case_e`）。将枚举常量命名为 `kCamelCase`。</span>

始终使用 `typedef` 为 `enum` 类型命名。必须指定任何枚举类型的存储类型。对于可综合的枚举，存储类型必须是 4 态数据类型（`logic` 而非 `bit`）。

不允许使用匿名 `enum` 类型，因为它们会使该类型难以在项目中的其他地方以及跨项目使用。

枚举类型名只能包含小写字母数字字符和下划线。可以为枚举类型名添加 `_t` 或 `_e` 后缀，只要该后缀在项目内保持一致即可。

枚举值名称（常量）必须为 `kCamelCase`，例如 `kReadyToSend`。这表明这些值既不可覆盖也不可赋值。

<div class='goodcode'></div>

```verilog
typedef enum logic {  // 4 态存储类型
  kWrite,
  kRead
} access_t;  // 创建了新的具名类型
access_t req_access, resp_access;
```

<div class='badcode'></div>

```verilog
enum {  // 缺少 typedef，缺少存储类型。
  Write,
  Read
} req_access, resp_access;  // 匿名枚举类型
```

<a id="vector-typedefs"></a>

### 向量 typedef

<span class="Summary">除非被广泛使用，否则尽量不要为单个向量定义 typedef。</span>

不要使用 `typedef` 定义局部或一次性使用的向量类型。为仅在有限范围内使用的向量定义新类型会增加不必要的间接层。应直接使用原始向量类型。

对于在多个模块或包中广泛使用的向量（例如全局地址类型），建议使用 `typedef` 定义具名类型以确保一致性。

<div class='goodcode'></div>

```verilog
// 在包中声明设计级向量 typedef。
package my_pkg;
  typedef logic [AddrWidth-1:0] addr_t;
endpackage

module my_module (
  ...
);
  // Good: 对广泛使用的向量使用设计级 typedef。
  my_pkg::addr_t addr;
  ...
endmodule
```

<div class='badcode'></div>

```verilog
module my_module (
  ...
);
  // Bad: 为一次性使用的向量定义不必要的局部 typedef。
  typedef logic [DataWidth-1:0] local_data_t;
  local_data_t local_data;
  ...
endmodule
```

在定义有符号 packed 数组时存在例外，此时需要使用 `typedef` 将符号性应用于数组的元素而不是整个数组（参见[混合符号算术运算](#mixed-sign-arithmetic-operations)）。

<div class='goodcode'></div>

```verilog
// Good: 使用局部 typedef 将符号性应用于打包数组的元素。
typedef logic signed [DataWidth - 1:0] data_t;
data_t [NumChannels - 1:0] my_channel_data;
```

<div class='badcode'></div>

```verilog
// Bad: 符号性应用于整个打包数组，而不是元素。
logic signed [NumChannels - 1:0][DataWidth - 1:0] my_channel_data;
```

<a id="functions-and-tasks"></a>

## 函数与任务

<a id="choosing-function-task-module"></a>

### 在函数、任务与模块之间选择

<span class="Summary">在可综合 RTL 中，默认使用模块作为封装行为的构造。任务不得用于可综合 RTL。函数可用于具有单一输出的简短、简单的组合逻辑。</span>

*   **模块**：默认使用模块作为封装设计行为的机制。
*   **任务**：不要在可综合 RTL 中使用任务；应改用模块。testbench 中允许使用任务。
*   **函数**：对于简单的组合逻辑，函数可作为模块的轻量级替代方案。
    *   当只有一个输出，且输入与输出之间的关系可用直接赋值表达时，优先使用函数而非模块（例如 `assign foo = check_foo(bar);`）。
    *   当存在多个输出时，优先使用模块而非函数。
    *   函数可定义在包中，以获得更广泛的复用。

<a id="function-task-templates"></a>

### 模板

<span class="Summary">函数和任务定义必须遵循以下示例中的模板。</span>

<div class='goodcode'></div>

```verilog
// 描述函数的行为、输入和输出
function automatic logic foo(logic x, logic y);
  // 局部变量
  logic z;
  // 语句
  z = x ^ y;

  // 返回
  return z;
endfunction : foo

// 描述任务的行为、输入和输出
task automatic bar(input logic x, output logic y);
  // 变量声明

  // 语句
  y = x;
endtask : bar
```

除了下面各节之外，关于函数模板还有几点需要注意：

-   函数以括号中的形式参数声明（与模块风格一致）。
-   [函数体内不对输入变量赋值](#descriptive-names)。

<a id="function-latches"></a>

### 函数内部的锁存器

不要在函数内推断锁存器，因为这可能导致仿真与综合不匹配。

<a id="function-task-explicit-lifetime"></a>

### 生命周期

<span class="Summary">对于在类之外定义的函数和任务，必须显式声明其为 static 或 automatic，并优先选择 automatic。在可综合 RTL 中，函数必须是 automatic。</span>

根据声明上下文的不同，函数和任务具有不同的默认生命周期。在类中，它们始终是 automatic，而在模块、接口、program 和包中，默认是 static。为避免可能的混淆，在类之外声明的函数和任务必须始终显式指定其生命周期。通常 automatic 是合适的生命周期，因为它允许函数或任务从不同的上下文中被独立调用。

在可综合 RTL 中，函数必须始终声明为 automatic。

<a id="function-data-types"></a>

### 函数数据类型

<span class="Summary">必须显式声明函数的数据类型，或将函数声明为 `void`。</span>

<div class='goodcode'></div>

```verilog
// 函数的返回类型被显式定义为 'bit'
function automatic bit foo(int a);
// 该函数没有返回值。
function automatic void foo(int a);
```

<div class='badcode'></div>

```verilog
// 函数的数据类型被隐式声明
function automatic foo(int a);
```

<a id="function-task-argument-types"></a>

### 参数类型

<span class="Summary">在函数和任务的参数列表中，必须为所有参数显式声明存储类型。</span>

例如：

<div class='goodcode'></div>

```verilog
// 两个参数都显式声明了 'int' 作为其存储类型。
task automatic foo(int a, int b);
```

<div class='badcode'></div>

```verilog
// 错误：没有为 'b' 显式声明存储类型。
task automatic foo(int a, b);
```

<a id="function-task-argument-directions"></a>

### 参数方向

<span class="Summary">函数和任务的参数方向是可选的，默认视为输入。如果为*任意*一个参数指定了方向，则必须为*所有*参数指定方向。</span>

例如：

<div class='goodcode'></div>

```verilog
task automatic foo(int a, int b);  // 两个参数都被视为输入。
function automatic bit foo(input int a, output int b, inout int c, ref int d);
```

<div class='badcode'></div>

```verilog
// 潜在缺陷：尽管未标注方向，"b" 将被当作 "ref"。
task automatic foo(ref int a, int b);
```

## 时序逻辑

<a id="always_ff-vs-always"></a>

### `always_ff` 与 `always` 的对比

对于时钟进程，`always_ff` 与 `always` 之间没有优劣之分，只需在项目内保持一致。

<a id="blocking-and-non-blocking-assignments"></a>

<a id="seq-logic-use-non-blocking"></a>

### 使用非阻塞赋值

<span class="Summary">时序逻辑必须使用非阻塞赋值。</span>

绝不在同一个块声明中混用赋值类型。

时序块（在时钟边沿锁存状态的块）必须只使用非阻塞赋值，如[寄存器](#sequential-logic-registers)一节所示。

这与组合逻辑形成对比，组合逻辑[在过程块中必须使用阻塞赋值](#comb-logic-use-blocking-assignments)。

这是 Clifford Cummings 的 [Verilog 黄金法则](http://www.sunburst-design.com/papers/CummingsSNUG2000SJ_NBA.pdf)之一。

<a id="sequential-logic-latches"></a>

### 时序逻辑（锁存器）

<span class="Summary">不建议使用锁存器——在可能时应使用触发器。</span>

除非绝对必要，否则应使用触发器或寄存器而不是锁存器。

如果必须使用锁存器，请使用 `always_latch` 而不是 `always`，并使用非阻塞赋值（`<=`）。绝不使用阻塞赋值（`=`）。

<a id="sequential-logic-registers"></a>

### 时序逻辑（寄存器）

<span class="Summary">使用标准格式声明时序块。</span>

在时序 always 块中，只使用非阻塞赋值（`<=`）。绝不使用阻塞赋值（`=`）。

对寄存器混用阻塞赋值和非阻塞赋值的设计会仿真出错，因为仿真器在与非阻塞赋值不同的仿真事件区域中对阻塞赋值求值。这会导致竞争条件，使信号绕过流水级，从而造成仿真与综合不匹配。

如果你的次态生成逻辑需要阻塞赋值才能清晰表达，请使用单独的、仅含组合逻辑的块来生成该次态值。

对于可复用 IP，建议寄存器支持全部三种复位形式，以便集成者可以将未使用的复位信号接固定值：

-   同步复位
-   异步复位
-   初始化（FPGA 设计在配置时设定的初始值）

对于基于 SRAM 的 FPGA，通常推荐初始化，而对于 ASIC，则推荐同步复位。

一个正确实现的、初始值为 “0xAB” 的 8 位寄存器应按如下方式实现：

<div class='goodcode'></div>

```verilog
logic foo_le;
logic [7:0] foo, foo_next;

initial foo = 8'hAB;  // 初始化
always @(posedge clk or posedge arst) begin
  if (arst) begin
    foo <= 8'hAB;
  end else if (rst) begin
    foo <= 8'hAB;
  end else if (foo_le) begin
    foo <= foo_next;
  end
end
```

不要对同一位允许存在多个非阻塞赋值。

示例：

<div class='badcode'></div>

```verilog
if (cond1) begin
  abc <= 4'h1;
end

if (cond2) begin
  abc <= 4'h2;
end
```

如果 cond1 和 cond2 同时为真，Verilog 标准规定第二次赋值将生效，但这属于风格违规。

即使 cond1 与 cond2 互斥，也应将第二个 “if” 改为 “else if”。

例外：可以先设置默认值，再设置特定值。不过，建议在单独的、使用显式阻塞赋值的组合逻辑块中完成这一工作。

示例：

<div class='goodcode'></div>

```verilog
`ASSERT_KNOWN(state_is_known_A, state, clk, rst)
always @(posedge clk) begin
  s1 <= s1_default;
  s2 <= s2_default;
  s3 <= s3_default;
  unique case (state)
    kState1: begin
      s1 <= real_s1_value;
    end
    kState2: begin
      s1 <= real_s1_value;
      s2 <= real_s2_value;
    end
    kState3: begin
      s3 <= real_s3_value;
    end
    default: ;  // 空 default，确保 case 语句被完整指定
  endcase
end
```

保持时序块中的工作简单。如果某个时序块变得足够复杂，请考虑将组合逻辑拆分到单独的、仅含组合逻辑的（`always_comb`）块中。建议时序块中只包含一个寄存器 instantiation，或许还带有一个加载使能或一个自增操作。

<a id="resets"></a>

### 复位

[可复用 IP](#reusable-ip) 必须一致地实现全部三种复位形式（同步复位、异步复位和配置时初始化），以便在实现时能够禁用非首选的复位方案。更多细节请参见[时序逻辑](#sequential-logic-registers)。

<a id="delays"></a>

### 延迟建模

<span class="Summary">不要在可综合的设计模块中使用 `#delay`。</span>

可综合的设计模块必须围绕零延迟仿真方法学进行设计。所有形式的 `#delay`，包括 `#0`，都不允许使用。

<a id="delay-units"></a>

#### 延迟与时间单位

<span class="Summary">在不可综合的代码中，如果使用了 `#delay`，就必须始终指定时间单位，`#0` 除外。</span>

每当使用非零的井号 `#` 延迟时，必须始终在原始数字之外指定时间单位，以避免 timescale 问题。

<div class='goodcode'></div>

```verilog
q <= #10ns d;
#(wait_in_ns * 1ns);
#0;  // 特殊情况。无需时间单位
```

<div class='badcode'></div>

```verilog
// 缺少时间单位。
q <= #10 d;
#wait_in_ns;
```

请注意，仅指定时间单位并不能保证行为正确。请在模块、包或接口中使用项目范围的 `timeunit` 和 `timeprecision` 设置，以确保行为正确（更多细节请参见 1800-2017 LRM 第 3.14.2.2 节）。

<a id="finite-state-machines"></a>

### 有限状态机

<span class="Summary">状态机使用枚举来定义状态，并由两个过程块实现：一个组合逻辑块和一个时钟块。</span>

每个状态机描述都包含三个部分：

1.  一个声明并描述各状态的枚举。
1.  一个组合逻辑过程块，对状态进行译码以产生次态和其他组合逻辑输出。
1.  一个时钟过程块，用次态更新状态。

*枚举状态*

状态机的枚举语句必须列出状态机中的每个状态。描述各状态的注释必须推迟到组合逻辑过程块中的 case 语句处，如下例所示。

状态必须按 `kCamelCase` 命名，与其他[枚举常量](#enumerations)一致。

除非有特殊情况，状态机的初始空闲状态应命名为 `kIdle`。（如果能提高清晰度，也可以接受其他名称。）

建议每个模块只包含一个状态机。如果你的模块需要多个状态机，则需要为每个状态机的状态添加唯一的前缀（或后缀），以区分哪个状态属于哪个状态机。例如，一个同时包含 “reader” 状态机和 “writer” 状态机的模块，可能会有 `kRdIdle` 状态和 `kWrIdle` 状态。

*状态的组合逻辑译码*

组合逻辑过程块必须包含：

-   一个 case 语句，对状态进行译码以产生次态和组合逻辑输出。为清晰起见，只对输出值偏离默认值的情况进行编码。
-   在 case 语句之前必须有一个代码块，为每个组合逻辑输出（包括 “次态”）定义默认值。
-   “次态”变量的默认值必须是当前状态。这样，对状态进行译码的 case 语句就只需在状态之间迁移时才对 “次态”赋值。
-   在 case 语句内，每个状态分支之前必须有一条注释，描述该状态在状态机中的功能。

*状态寄存器*

该过程中除复位外不得执行任何逻辑。状态变量必须锁存 “次态”变量的值。

*其他准则*

在可能的情况下，尽量选择在名称开头附近就有所不同的状态名称，以便在查看波形时更易读。

*示例*

<div class='goodcode'></div>

```verilog
// 定义状态
typedef enum logic [1:0] {
  kIdle, kFrameStart, kAccStoreWrite, kBandEnd
} fsm_state_t;

fsm_state_t state_next, state;

// 状态的组合逻辑译码
// 检查 frame_start 不是 X，因为它被用在 if 语句中
`ASSERT_KNOWN(frame_start_is_known_A, frame_start, clk, rst)
always_comb begin
  state_next = state;
  foo = 1'b0;
  bar = 1'b0;
  bum = 1'b0;
  unique case (state)
    // kIdle: 等待 frame_start
    kIdle:
      if (frame_start) begin
        foo = 1'b1;
        state_next = kFrameStart;
      end
    // kFrameStart: 复位累加器
    kFrameStart: begin
      // ...
    end
    kAccStoreWrite: begin
      // ...
    end
    kBandEnd: begin
      // ...
    end
    default: begin
      // 输入中的 X 会传播到输出中的 X（状态数是 2 的幂，
      // 因此 case 被完整指定，不会引入无关项行为）。
      // 关于包含非 2 的幂条目或 X_OF_TYPE 宏的 case 语句，
      // 请参见 "Don't-care in case statements" 一节。
      state_next = `X_OF_TYPE(fsm_state_t);
      foo = 'X;
      bar = 'X;
      bum = 'X;
    end
  endcase
end

// 锁存状态
always_ff @(posedge clk) begin
  if (rst) begin
    state <= kIdle;
  end else begin
    state <= state_next;
  end
end
```

<a id="combinational-logic"></a>

<a id="comb-logic"></a>

## 组合逻辑

<a id="comb-logic-use-always-comb"></a>

### 使用 `always_comb` 或 `assign`

<span class="Summary">避免使用敏感列表。</span>

组合逻辑应使用 `always_comb` 块或 `assign` 语句。

<a id="comb-logic-use-blocking-assignments"></a>

### 使用阻塞赋值

<span class="Summary">可综合的组合逻辑过程块只能使用阻塞赋值。</span>

可综合的 [`always_comb` 块](#comb-logic-use-always-comb) 内的所有赋值都必须是阻塞赋值。

非阻塞赋值仅用于[时序逻辑块](#seq-logic-use-non-blocking)。

<a id="x-propagation"></a>

### X 传播

<span class="Summary">要么传播 `X`，要么通过 assertion 捕获它们。不要在逻辑中静默地消除
`X`。</span>

编写的逻辑应当在输入为 `X` 时传播 `X` 或触发 assertion。避免编写将 `X` 输入解析为非
`X` 输出的逻辑，从而静默地消除 `X`。相反，应编写显式传播 `X` 的逻辑，或在输入为
`X` 时使用 assertion 抛出异常。

<a id="logical-operations-and-if-statements"></a>

#### 逻辑运算与 `if` 语句

请注意，涉及 `X` 的逻辑运算会以准确反映硅片行为的方式传播 `X`。

示例：

<div class='goodcode'></div>

```verilog
$display("%b", 1'bx == 1'b1);  // 产生 1'bx
$display("%b", 1'bx != 1'b1);  // 产生 1'bx
$display("%b", 1'bx & 1'b1);   // 产生 1'bx
$display("%b", 1'bx & 1'b0);   // 产生 1'b0
$display("%b", 1'bx | 1'b0);   // 产生 1'bx
$display("%b", 1'bx | 1'b1);   // 产生 1'b1
$display("%b", !(1'bx));       // 产生 1'bx。
```

然而，在布尔上下文中求值时，`X` 始终求值为 false。因此，典型的 `if`/`else`
语句不会以准确反映硅片行为的方式传播 `X`。

示例：

<div class='badcode'></div>

```verilog
always_comb begin
  if (value) result = 1'b0;  // value 为 1'b1
  else result = 1'b1;        // value 为 1'b0 或 1'bx
end
```

这会掩盖代码中细微的问题，并导致仿真与综合之间出现不一致。

应改用条件运算符，它会传播 `X`。如果这影响可读性，另一种选择是使用 assertion 来捕获
`X`。

<div class='goodcode'></div>

```verilog
always_comb begin
  result = value ? 1'b1 : 1'b0;  // 1'bx 产生 1'bx
end
```

<div class='goodcode'></div>

```verilog
`ASSERT_KNOWN(value_is_known_A, value, clk, rst)
always_comb begin
  if (value) result = 1'b0;     // value 为 1'b1
  else result = 1'b1;           // value 为 1'b0 或 1'bx
end
```

另一种选择是为 `0` 和 `1` 编写显式的 `if` 和 `else if` 分支。但这种方式冗长，且更难维护。

<div class='goodcode'></div>

```verilog
always_comb begin
  if (value) result = 1'b0;        // value 为 1'b1
  else if (!value) result = 1'b1;  // value 为 1'b0
  else result = 1'bx;              // value 为 1'bx
end
```

<a id="x_prop_case_statements"></a>

<a id="x-prop-case-statements"></a>

#### case 语句中的 X 传播

有关指导与示例，请参见 [Case 语句](#case-statements)。

<a id="x_prop_array_indexing"></a>

<a id="x-prop-array-indexing"></a>

#### 数组索引

当索引为 `X` 时向数组写入，不会将 `X` 传播到数组内容中。

<div class='badcode'></div>

```verilog
// 索引中的 X 在仿真中被静默消除。
assign buf[index] = foo;
```

反之，必须使用 assertion 来捕获数组索引中的 `X`。

<div class='goodcode'></div>

```verilog
`ASSERT_KNOWN(index_is_known_A, index, clk, rst)
assign buf[index] = foo;
```

<a id="x_prop_clocks_and_resets"></a>

<a id="x-prop-clocks-and-resets"></a>

#### 时钟与复位

前面关于 X 传播的指导不适用于时钟和复位。相反，必须在层次结构中的每个时钟域层级格外小心，结合 `!$isunknown()` assertion 确保时钟和复位永远不会被驱动为 `X`。

原因在于，推荐的时序逻辑编码风格不会在时钟和复位上传播 `X`。例如，`posedge clk` 在 `0` 跳变到 `X` 时仍会触发。此外，综合工具建议对异步复位使用 `if` 语句，而不是条件运算符。

<a id="further-discussion"></a>

#### 延伸阅读

-   ["I'm Still In Love With My X!"](http://sutherland-hdl.com/papers/2013-DVCon_In-love-with-my-X_paper.pdf)
    作者：Stuart Sutherland
-   ["Being Assertive With Your X"](http://lcdm-eng.com/papers/snug04_assertiveX.pdf)
    作者：Don Mills

<a id="dont-care-assignments"></a>

### don't-care 赋值

<span class="Summary">不要在可综合代码中指定 don't-care 逻辑。
</span>

就本文而言，don't-care（无关项）逻辑定义为基于已知（非 `X`）输入对 `X` 的显式或隐式赋值。don't-care 逻辑是未知逻辑值的一个子集，并非所有对 `X` 的赋值都视为 don't-care 逻辑。有关允许的对 `X` 赋值的示例，请参见
[X 传播](#x-propagation)。

don't-care 赋值会给自动化工程变更单（ECO）带来问题，并使网表之间的逻辑等价性检查（LEC）复杂化，因为综合可能产生对 don't-care 状态做出相互冲突解释的网表。如果设计者需要利用 don't-care 空间进行优化，可以改用 [Espresso][espresso] 之类的外部工具。

[espresso]: https://en.wikipedia.org/wiki/Espresso_heuristic_logic_minimizer

<a id="dont-care-explicit-assignments"></a>

##### 显式赋值中的 don't-care

不要赋予 don't-care 逻辑。如果驱动某信号的信号是已知的，则该信号必须已知。

<div class='badcode'></div>

```verilog
// 错误：当 valid 为 '0' 时，wdata 被视为无关项
assign wdata = valid ? data : 'x;
assign we = valid;
```

<div class='goodcode'></div>

```verilog
assign wdata = data;
assign we = valid;
```

<a id="dont-care-in-case-statements"></a>

##### case 语句中的 don't-care

有关如何避免在 case 语句中引入 don't-care 逻辑的指导，请参见 [Case 语句](#case-statements)。

<a id="dont-care-in-array-indexing"></a>

##### 数组索引中的 don't-care

不要访问数组边界之外的索引。当数组大小不是 2 的幂，或索引包含多余的 MSB 时，就可能发生这种情况。

<div class='badcode'></div>

```verilog
// 对于 index > 4 的取值，输出 ‘foo’ 被视为无关项
logic       foo;
logic [2:0] index;
logic [4:0] buffer;
...
assign foo = buffer[index];
```

反之，应为越界索引指定行为，或将数组显式填充到 2 的幂大小。此外，还应添加 assertion 以捕获越界索引。

<div class='goodcode'></div>

```verilog
localparam BufferSize = 5;

logic       foo;
logic [2:0] index;
logic [BufferSize-1:0] buffer;
...
`ASSERT(index_within_array_bounds_A, (index < BufferSize), clk, rst)
// 这种方法规定了越界索引的行为。
// 它简洁，但可能需要 lint 例外（waiver）
assign foo = (index < BufferSize) ? buffer[index] : '0;

logic bar;
logic [7:0] buffer_padded;
// 这种方法显式地对数组进行填充。它消除了对 lint
// 例外的需要，但可能不够简洁。
assign buffer_padded = {3'b0, buffer};  // 对数组进行零填充
assign bar = buffer_padded[index];
```

正确处理任意数组大小是复杂的。建议项目在一般情况下使用标准的 [`BOUNDED_LOOKUP` 宏](#bounded-lookup-macro)。

<div class='goodcode'></div>

```verilog
assign foo = `BOUNDED_LOOKUP(buffer, index)
```

<a id="tri-state-logic"></a>

### tri-state 逻辑

不要使用 tri-state（三态）逻辑（`Z` 态）来实现片上逻辑，例如多路选择（mux）。

<a id="case_statements"></a>

<a id="case-statements"></a>

### Case 语句

<span class="Summary">在可综合 RTL 中使用 `unique case`。始终定义 default case 项。不要指定
[don't-care](#dont-care-assignments)行为。不要使用修改 case 行为的 pragma。</span>

以下是一个符合风格的 case 语句示例：

<div class='goodcode'></div>

```verilog
always_comb begin
  unique case (select)
    2'b00:   foo = bar0;
    2'b01:   foo = bar1;
    2'b10:   foo = bar2;
    2'b11:   foo = bar3;
    default: foo = 'X;
  endcase
end
```

建议在所有 case 语句前加上 `unique` 前缀，因为它会生成仿真 assertion，可捕获某些错误。在某些情况下，可以用 `priority` 替代 `unique`，不过对于优先级编码器，`if-else-if` 结构是更易读的表达方式。非可综合 RTL 的代码如有必要可以使用不带 `unique` 或 `priority` 的 `case`。

务必要正确使用 `unique case`。特别地，任何未指定 case 项的输出会被综合工具视为 don't-care。这可能导致如 [Don Mills 的论文][yalagp] 所述的仿真-综合不一致。包含 `default` case 项可确保 case 语句始终得到完整定义，有助于避免违反直觉的 don't-care 行为。

即使覆盖了所有情况，也必须使用 `default` case 项以避免意外推断出锁存器。在仿真中，求值为 `X` 的 case 表达式不会匹配任何 case，会表现为锁存器，从而与综合行为不同。因此，在大多数场景下，最好的选择是通过默认将所有输出变量赋值为 `X` 来传播 `X`。

请注意，SystemVerilog-2009 的 `unique0` 关键字目前尚未被所有工具支持。

<a id="wildcards-in-case-items"></a>

#### case 项中的通配符

当不需要通配符运算符行为时，应使用 `case` 而非 `casez`。当需要通配符行为时，使用 `casez`。

在 case 项中表达通配符时，使用 '?' 字符，因为它能更清晰地表达意图。

以下是一个符合风格的 `casez` 语句示例：

<div class='goodcode'></div>

```verilog
always_comb begin
  unique casez (select)
    3'b000: operand = accum0 >> 0;
    3'b001: operand = accum0 >> 1;
    3'b010: operand = accum1 >> 0;
    3'b011: operand = accum1 >> 1;
    3'b1??: operand = regfile[select[1:0]];
    default: operand = 'X;  // 传播 X
  endcase
end
```

不得使用 `casex`。`casex` 实现的是对称通配符运算符，因此 case 表达式中的 `X` 可能匹配一个或多个 case 项。`casez` 仅将高阻态（`Z` 或 `?`）视为通配符，对未驱动的 `X` 输入执行精确匹配。虽然这并不能完全解决对称通配符匹配的问题，但意外产生 `Z` 输入比产生 `X` 输入更难，因此优先采用这种形式。

<a id="dont-care-in-case-statements2"></a>

##### case 语句中的 don't-care

只要从 case 语句的 don't-care 分支进行 `X` 赋值，就会引入[don't-care](#dont-care-assignments)行为。

为避免 don't-care 行为，应为所有输出在 case 表达式的完整取值范围内指定非 `X` 的行为。如果这样做妨碍了 X 传播，则必须使用 assertion 确保 case 表达式中的 `X` 不会被静默消除。

<div class='badcode'></div>

```verilog
typedef enum logic [1:0] {kMode0, kMode1, kMode2} mode_t;
mode_t mode;

always_comb begin
  unique case (mode)
    kMode0:  foo = bar0;
    kMode1:  foo = bar1;
    kMode2:  foo = bar2;
    default: foo = 'x;  // 当 mode = 2'b11 时，foo 为无关项；
  endcase
end
```

<div class='goodcode'></div>

```verilog
typedef enum logic [1:0] {kMode0, kMode1, kMode2} mode_t;
mode_t mode;

`ASSERT_KNOWN(mode_is_known_A, mode, clk, rst)
always_comb begin
  unique case (mode)
    kMode0:  foo = bar0;
    kMode1:  foo = bar1;
    kMode2:  foo = bar2;
    default: foo = '0;  // 显式指定默认值以避免无关项行为
  endcase
end
```

请注意，对于其他方面已完整指定的 case 语句，从 default case 项赋值 `X` 不会引入 don't-care 逻辑。在这种情况下，使用 default 进行 X 传播是推荐的做法。

<div class='goodcode'></div>

```verilog
typedef enum logic [1:0] {kMode0, kMode1, kMode2, kMode3} mode_t;
mode_t mode;

always_comb begin
  unique case (mode)
    kMode0:  foo = bar0;
    kMode1:  foo = bar1;
    kMode2:  foo = bar2;
    kMode3:  foo = bar3;
    default: foo = 'X;  // 此处可用 default 进行 x 传播，
                        // 因为该 case 语句在其他方面是完整的
  endcase
end
```

如果在 default case 项中向枚举类型赋值 X，则必须对该赋值进行类型转换。建议项目使用[宏](#x-of-type-macro)来安全地封装此转换。

<div class='goodcode'></div>

```verilog
typedef enum logic [1:0] {kFoo0, kFoo1, kFoo2, kFoo3} foo_t;
foo_t foo1, foo2;

always_comb begin
  unique case (foo1)
    kFoo0:  foo2 = kFoo0;
    kFoo1:  foo2 = kFoo1;
    kFoo2:  foo2 = kFoo2;
    kFoo3:  foo2 = kFoo3;
    default: foo2 = `X_OF_TYPE(foo_t);  // 在 default 中对 X 进行类型转换
  endcase
end
```

对于多个输出，在 case 语句外部指定默认值可能更方便。若如此做，则 `unique case` 语句必须完整指定，否则这些输出对于任何未指定的 case 项都会被视为 don't-care。

<div class='goodcode'></div>

```verilog
`ASSERT_KNOWN(mode_is_known_A, mode, clk, rst)
always_comb begin
  // 默认行为
  out0 = in0;
  out1 = in1;

  unique case (mode)
    kForceLow:  {out1, out0} = '0;
    kForceHigh: {out1, out0} = '1;
    default: ;  // 空的 default，确保 case 语句完整指定
  endcase
end
```

<a id="upside-down-unique-case-statements"></a>

##### 倒置（upside-down）的 unique case 语句

倒置的 unique case 语句是引入 don't-care 行为的另一种方式。如果倒置 case 语句的多个条件同时为真，代码中并未显式提供输出赋值，实际上就导致了 don't-care 赋值。这将引起与将条件显式编码为 X 输出相同的 LEC 和 ECO 问题。参见
[don't-care 赋值](#dont-care-assignments)。建议将代码改写为非倒置的 case 语句，或者如果时序是关注点，则进行手工逻辑化简。

<div class='badcode'></div>

```verilog
// 如果 c_grant[0] == 1 且 c_grant[1] == 1，则 out 为无关项。
always_comb begin
  unique case (1'b1)
    c_grant[0]: out = 1'b0;
    c_grant[1]: out = 1'b1;
    default: out = 1'b0;
  endcase
end
```

<div class='goodcode'></div>

```verilog
// 如果 c_grant[0] == 1 且 c_grant[1] == 1，则 out 显式为 0。
always_comb begin
  unique case (c_grant)
    2'b01: out = 1'b0;
    2'b10: out = 1'b1;
    default: out = 1'b0;
  endcase
end
```

<a id="synthesis-pragmas-in-case"></a>

##### 综合 pragma

绝不要使用 `full_case` 或 `parallel_case` pragma。这些 pragma 很容易导致综合-仿真不一致。这是[避免使用综合 pragma 的一般性指导](#synthesis-pragmas)的一个子集。

参考文献：

*   Don Mills, [Yet Another Latch and Gotchas Paper][yalagp]
*   Clifford Cummings,
    [SystemVerilog-2009 Enhancements: ‘priority’, ‘unique’, ‘unique0’][priuniq]
*   Sutherland, Mills, and Spear,
    [Gotcha Again: More Subtleties in the Verilog and SystemVerilog Standards...][gotagain]

[yalagp]: http://lcdm-eng.com/papers/snug12_Paper_final.pdf
[priuniq]: https://dvcon-proceedings.org/wp-content/uploads/systemverilog-2009-enhancements-priority-unique-unique.pdf
[gotagain]: http://lcdm-eng.com/papers/snug07_Verilog%20Gotchas%20Part2.pdf

<a id="signed-arithmetic"></a>

### 有符号运算

<span class="Summary">只要使用有符号运算，就应使用可用的有符号运算符结构。</span>

在同一次运算中混用有符号和无符号信号可能导致意外行为，在某些情况下还会导致仿真-综合不一致。对于所有需要同时使用有符号和无符号信号的运算，必须首先使用 `signed'` 类型转换运算符将无符号信号显式转换为有符号。

如果计算中任一操作数是无符号的，Verilog 会隐式将所有操作数转换为无符号，并产生告警。如果所有无符号变量都正确转换，则仿真和综合工具都不应产生任何有符号转无符号的告警。

<a id="mixed-sign-arithmetic-operations"></a>

##### 混合符号算术运算

在混合符号算术运算中使用无符号值之前，应显式将其转换为有符号。

<div class='goodcode'></div>

```verilog
logic signed [7:0]  a = 8'sh80;   // 等于 signed(-128)
logic               incr = 1'b1;  // 等于 unsigned(1)
logic signed [15:0] sum;
always_comb begin
  sum = a + signed'({1'b0, incr});  // 良好：显式将 incr 转换为有符号
                                    // 产生的和等于预期的 signed(-127)
end
```

<div class='badcode'></div>

```verilog
logic signed [7:0]  a = 8'sh80;   // 等于 signed(-128)
logic               incr = 1'b1;  // 等于 unsigned(1)
logic signed [15:0] sum;
always_comb begin
  sum = a + incr;  // 错误：混合符号加法导致 `a` 的隐式转换，
                   // 使和等于 signed(129)，而不是预期的
                   // signed(-127)
end
```

<a id="mixed-sign-comparison-operations"></a>

##### 混合符号比较运算

在混合符号比较运算中使用无符号值之前，应显式将其转换为有符号。

<div class='goodcode'></div>

```verilog
logic        [7:0] unsigned_foo = 8'h00;   // 等于 unsigned(0)
logic signed [7:0] signed_bar   = 8'shFF;  // 等于 signed(-1)
logic              bar_less_than_foo;
logic              bar_less_than_zero;
always_comb begin
  // 良好：显式将 `foo` 转换为有符号，使比较按预期
  // 返回 `true`
  bar_less_than_foo = (signed_bar < signed'({1'b0, unsigned_foo}));
  // 良好：显式将有符号常量声明为十进制，确保
  // 不同编译器之间行为一致。
  bar_less_than_zero = (signed_bar < 'sd0);
end
```

<div class='badcode'></div>

```verilog
logic        [7:0] unsigned_foo = 8'h00;   // 等于 unsigned(0)
logic signed [7:0] signed_bar   = 8'shFF;  // 等于 signed(-1)
logic              bar_less_than_foo;
logic              bar_less_than_zero;
always_comb begin
  // 错误：混合符号比较返回了意外的 `false`
  bar_less_than_foo = (signed_bar < unsigned_foo);
  // 错误：未显式指定有符号的常量会导致不同工具之间
  // 行为不一致
  bar_less_than_zero = (signed_bar < 0);
end
```

<a id="arithmetic-right-shift-operations"></a>

##### 算术右移运算

对有符号值进行算术右移时，应始终使用 `>>>` 运算符而非 `>>` 运算符。

通常使用算术右移运算符来实现除以 2 的幂。对于有符号操作数，必须注意使用正确的移位运算符以保持符号。`>>` 运算符在最高有效位位置插入 0。如果参数为负值，这会翻转符号。使用 `>>>` 运算符时，插入到最高有效位的比特由参数的符号决定，因此不会翻转。

<div class='goodcode'></div>

```verilog
logic signed [7:0] foo = 8'sh80;  // 等于 signed(-128)
logic signed [7:0] bar;
always_comb begin
  bar = foo >>> 1;  // 良好：返回 signed(-64)
end
```

<div class='badcode'></div>

```verilog
logic signed [7:0] foo = 8'sh80;  // 等于 signed(-128)
logic signed [7:0] bar;
always_comb begin
  bar = foo >> 1;  // 错误：返回 signed(64)。`>>` 运算符会在最高
                   // 有效位位置插入 0，从而翻转了 `bar` 的
                   // 符号。
end
```

<a id="signal-widths"></a>

### 位宽

<span class="Summary">注意信号与表达式的位宽。</span>

<a id="number-literals"></a>

#### 始终明确数字字面量的位宽。

应始终显式指定数字字面量的位宽，使其与最终位宽一致。Verilog 的隐式零扩展和截断操作可能导致细微的 bug。

如果字面量以二进制格式指定，则必须显式写出所有位，以避免最高有效位出现非预期的零扩展。这可以在中间某位被遗漏时捕获细微的 bug。以十进制和十六进制格式书写的字面量无需显式包含所有有效位，因为它们通常不用于难以阅读的位模式。

例外情况：

*   在与参数化位宽的表达式一起使用字面量时，可以使用不带显式位宽的整数（例如，`foo =
    bar + 1`），以避免诸如 `{{(Bus_width-1){1'b0}},1'b1}` 之类的繁琐写法。如果字面量比表达式位宽窄，语言会正确补 0；而如果字面量比表达式位宽宽，lint 工具通常会报错。
*   使用 `'0` 或 `'1` 字面量来自动创建大小正确（由上下文决定）的零或“全 1”是可以接受的。
*   对于赋值给整数变体（例如，`bit`、`byte`、`shortint`、`int`、`integer` 和 `longint`）的字面量，显式位宽是可选的。

示例：

<div class='goodcode'></div>

```verilog
localparam int Width = 5;  // int 不需要显式位宽
localparam bit FeatureFlag = 1;  // bit 类型不需要显式位宽
localparam logic [3:0] Bar = 4'd4;

logic [15:0] foo1, foo2, foo3, foo4;
logic [7:0]  foo5;
logic [63:0] foo6;
logic [Width-1:0] foo7, foo8;

assign foo1 = 16'd2;  // 可以省略十位列
assign foo2 = '0;  // 自动确定位宽的 0 可以
assign foo3 = {16{1'b1}};  // 显式的“全 1”
assign foo4 = '1;  // 自动确定位宽的“全 1”
assign foo5 = 8'b0010_1111;  // 精确位宽的字面量，无隐式零扩展
assign foo6 = 64'h2000;  // 可以不必写出完整的十六进制常量
// 在参数化表达式中可以不显式指定整数字面量的位宽
assign foo7 = foo8 + 4;
```

<div class='badcode'></div>

```verilog
localparam logic [3:0] Bar = 4;

logic [7:0] foo1, foo2, foo3, foo4;

assign foo1 = 2;  // 字面量未显式指定位宽
assign foo2 = 2'd2;  // 2 位字面量被隐式零扩展到 8 位
assign foo4 = 8'b001_1111;  // 缺少 MSb，存在隐式零扩展
```

<a id="do-not-use-multi-bit-signals-in-a-boolean-context"></a>

#### 不要在布尔上下文中使用多位信号

不要让布尔运算和 if 表达式将多位信号归约为单比特，而应将多位信号显式与 0 比较。隐式转换可能掩盖细微的逻辑 bug。

示例：

<div class='goodcode'></div>

```verilog
logic [3:0] a, b;
logic out;

assign out = (a != '0) && (b == '0);  // 良好：显式比较

always_comb begin
  if (a != '0) begin  // 良好：显式比较
    // ...
  end
end

logic any_a;

// 良好：在布尔上下文中一元归约是可以的。
assign any_a = |a;
always_comb begin
  if (&a) begin
    // ...
  end
end

```

<div class='badcode'></div>

```verilog
logic [3:0] a, b;
logic out;

// 错误：不正确，因为它在 AND 之前将 4 位信号隐式转换为 1 位。
// 此外，!b 与 ~b 不同，且难以察觉。
assign out = a && !b;

// 错误：在 if 表达式中错误地使用了多位信号。
always_comb begin
  if (a) begin
    // ...
  end
end
```

<a id="prefer-logical-operators-single-bit-signals"></a>

#### 单比特信号优先使用逻辑运算符

<span class="Summary">对单比特信号执行逻辑运算时，建议使用逻辑运算符（例如，&&, ||, !）而非
按位运算符（例如，&, |, ~）。</span>

<div class='goodcode'></div>

```verilog
logic a, b, c;
...
// 这有助于可读性，因为逻辑运算符清楚表明 `a` 和 `b`
// 是单比特信号。
assign c = a && b;
```

<div class='goodcode'></div>

```verilog
logic a, b, c;
...
// `a` 和 `b` 可能是多位向量，从该赋值中无法看出。
assign c = a & b; // 不推荐
```

<a id="handling-width-overflow"></a>

#### 处理位宽溢出

注意移位运算，其结果可能比操作数更宽。位选择和拼接可能比按常量移位更清晰。

由于进位，加法和取负运算产生的结果比操作数宽一位。关于匹配位宽的规则有一个可允许的例外：在赋值时静默丢弃进位。

示例：

<div class='goodcode'></div>

```verilog
assign abc_next = abc + 4'h1;
```

<a id="bit-slicing"></a>

### bit slicing

只有当意图是引用位向量的一部分时，才使用 bit slicing 运算符。

示例：

<div class='goodcode'></div>

```verilog
logic [7:0] a, b;
logic [6:0] c;

assign a = 8'd7;       // 良好

assign a[7:1] = 7'd5;  // 良好：这是部分赋值。
assign a = b;          // 良好：解析器会对位宽不匹配发出告警。
```

<div class='badcode'></div>

```verilog
logic [7:0] a, b;

assign a[7:0] = 8'd7;  // 错误：冗余，且会掩盖 lint 工具的告警。
assign a = b[7:0];     // 错误：冗余，且会掩盖 lint 工具的告警。
```

<a id="alias-statement"></a>

### alias 语句

<span class="Summary">不要使用 `alias`；如有可能，使用端口连接；若必须使用，则用
`tran`。</span>

`Alias` 语句可用于连接 `inout` 线网，但历史上 `alias` 语句一直未得到 EDA 工具支持（截至 2019 年）。因此不要使用 `alias`。推荐的替代方案是尽可能使用常规端口连接，或者使用 `tran`（双向传输开关）来连接端口。

<a id="implicitly-sized-expressions"></a>

### 隐式确定位宽的表达式

<span class="Summary">不要依赖隐式确定位宽的子表达式的位宽。</span>

相反，当要求子表达式产生特定宽度的结果时，可以：

*   将子表达式转换为特定宽度（注意这可能导致截断）。
*   将复合表达式拆分为单独的中间结果变量。

自确定表达式的位长（汇总于
[SystemVerilog-2017 standard] 的表 11-21）违反直觉（例如，`a * b`
产生的结果长度是 `max($bits(a), $bits(b))`）。为避免这些陷阱，最好完全不依赖隐式确定位宽的结果。

例如，以下代码是错误的：

<div class='badcode'></div>

```verilog
module compose_bitmap (
    input logic en_a,
    input logic en_b,
    output logic [7:0] en_bitmap);

  assign en_bitmap = {(en_a << 4), (en_b << 4)};

endmodule
```

前面示例中的表达式综合结果为零，因为（出乎意料地）隐式确定位宽的表达式 `en_a << 4` 的长度为 1（即 `$bits(en_a)`）。

正确的实现应显式指定每个表达式的位宽，可以给子表达式加上显式位宽：

<div class='goodcode'></div>

```verilog
assign en_bitmap = {4'(en_a << 3), 4'(en_b << 3)};
```

或者将表达式分解为显式指定位宽的中间结果：

<div class='goodcode'></div>

```verilog
logic [3:0] en_a_bitmap;
logic [3:0] en_b_bitmap;
assign en_a_bitmap = en_a << 3;
assign en_b_bitmap = en_b << 3;
assign en_bitmap = {en_a_bitmap, en_b_bitmap};
```

<a id="conventions"></a>

## 设计约定

<a id="design-conventions-summary"></a>

### 概述

本节的关键要点包括：

*   为所有 RTL 使用一致的[时间尺度](#timescale)。
*   [一致地使用 flow control](#flow-control)。
*   [一致地使用跨时钟域](#synchronization)。
*   [顶层实现的规则](#top-level-implementation)。
*   [优先寄存模块输出](#registered-inputs-and-outputs)。

<a id="timescale"></a>

### 时间尺度

<span class="Summary">每个项目都必须定义一致的方式来指定 timescale。</span>

指定 timescale 的方式有多种，每种方式各有优缺点。每个项目都必须为整个项目定义唯一的 timescale 指定方式。个人不得实现一次性的 timescale 方案。

<a id="bus-protocol-naming"></a>

### 总线协议

总线协议常用于连接芯片的各个组件。使用业界标准协议时，应使用该协议既定的术语。设计新协议时，控制总线或发起事务的一方称为 `requester`，而处理事务的一方称为 `completer`。

*   务必遵循[外部 IP 中包容性语言的相关指导](#non-inclusive-language-in-external-ip)。酌情修改不具有包容性的业界标准名称。
*   如果某种通信协议的模式无法映射为 `requester/completer`，可以使用更准确的名称（例如 leader 和 follower）。本指导旨在标准化常见情形。

<a id="flow-control"></a>

### flow control

<span class="Summary">在可能的情况下，使用 Ready/Valid 语义来标准化 flow control。</span>

flow control 常用于在数据流经流水线时实现反压。

推荐的 flow control 语义是 [Ready/Valid](#ready-valid) 语义。经验表明，以不一致的 flow control 语义连接两个模块是难以捕获的错误的常见来源。

如果接口在定义时未包含 flow control，必须用注释说明在该特定情况下为何不需要 flow control 和反压。

<a id="struct-usage"></a>

#### 结构体用法

<span class="Summary">不要将 flow control 信号和数据信号放在同一个结构体中。结构体中的所有数据信号必须共享相同的 flow control。</span>

对数据信号进行分组时，不得将 flow control 信号与其所限定的数据放在同一个结构中。此外，结构体中的所有数据信号必须具有相同的 flow control 行为，并由相同的外部 flow control 信号限定。否则，使用该结构体很容易导致数据传播错误。

<div class='goodcode'></div>

```verilog
typedef struct packed {
  logic         rw;
  foo_address_t addr;
  foo_data_t    data;
} foo_t;

foo_t foo;
logic foo_valid;           // 正确：这是 foo 的流控信号。
bar_interrupt_t bar_intr;  // 正确：这与 foo 的流控不同。
```

<div class='badcode'></div>

```verilog
typedef struct packed {
  logic           rw;
  foo_address_t   addr;
  foo_data_t      data;
  logic           valid;  // 错误：这是流控信号。
  bar_interrupt_t intr;   // 错误：该数据信号未被 valid 限定。
} foo_t;

foo_t foo;
```

<a id="ready-valid"></a>

#### Ready/Valid

<span class="Summary">Ready/Valid 语义表达了推荐的 flow control 方法。</span>

Ready/Valid 语义模仿了
[AMBA AXI 协议规范](https://developer.arm.com/documentation/ihi0022/latest/)
中定义的 AXI 握手过程的要求。

在 Ready/Valid 语义下，发送方使用 Valid 信号来宣告有可用的数据传输。接收方产生 Ready 信号以表示它可以接受数据传输。只有在 Ready 和 Valid 同时置起的周期上才会发生传输。

Ready 信号必须以 “\_ready” 后缀标识。Valid 信号必须以 “\_valid” 后缀标识。数据传输中的其他信号必须与 Ready 和 Valid 信号共享前缀（例如：“foo\_ready”、“foo\_valid”、“foo\_data1”、“foo\_data2” 等）。

一旦 Valid 置起，它必须保持置起，直到数据传输发生。对于使用 `_valid_next` 的接口，一旦 `_valid_next` 在某个周期置起，数据传输就被安排在下一个时钟周期；如果该下一周期未置起 `_ready`，则数据传输保持挂起，数据必须保持不变，直到传输完成。

一旦 Valid 置起，数据总线必须保持不变，直到数据传输发生。

一旦 Ready 置起，接收方可以在任何时候撤销 Ready。

在发送方接口上，输入信号与输出信号之间不得存在组合路径。不过，接收方允许由 `valid` 或数据等输入组合地产生 `ready`。

注意：这与 AXI4 规范相悖，AXI4 禁止输入与输出之间的组合路径。

某些模块可能有重要理由改变此协议。如果违反了本协议的假设，应使用不同的信号命名约定，以清楚表明标准的 Ready/Valid 语义不再适用。例如，如果你的协议允许在 Valid 撤销后多“滑”一次数据传输，可考虑在信号名中记录这一点（例如 “foo\_valid\_for\_two”）。

在适当的情况下，`wr_en` 或 `rd_en` 可以作为 Valid 的可接受替代。

<a id="credit-valid"></a>

#### Credit/Valid

Credit/Valid flow control 使用 credit（信用）计数器将数据传输与 flow control 反馈解耦，因而适用于单周期 Ready/Valid 反压不切实际的长距离、宽位或高频流水线。

<a id="req_ack"></a>

<a id="req-ack"></a>

#### Req/Ack

<span class="Summary">Req/Ack 语义表达了另一种 flow control 方法。</span>

Req/Ack 语义在功能上等价于
[Ready/valid 语义](#ready-valid)。[Ready/Valid](#ready-valid) 是大多数新代码的推荐风格。对于非常长、非常宽或非常高速的总线，建议考虑 [Credit/Valid](#credit-valid)。

请求与应答接口始终由两个信号定义：

-   foo\_req：请求信号，置起表示请求某个事件，并保持有效，直到 foo\_ack 置起的时钟周期的上升沿。
-   foo\_ack：应答信号，在请求被应答的那个周期置起。foo\_ack 有可能（甚至很可能）在 foo\_req 置起的同一周期内置起。

与该接口相关的其他信号（换言之，伴随请求的信息）必须与请求和应答信号对共享信号名前缀。这些信号必须在请求置起的整个期间保持有效。

如果 foo\_req 未置起，则不能对 foo\_ack 作任何假设（如果接收方永远不会停顿，它可能选择将 foo\_ack 固定为 1'b1）——发送方只需关心 foo\_req 有效的那些周期上 foo\_ack 的状态。

例如：

<div class='goodcode'></div>

```verilog
output logic [63:0] write_to_fifo_data,
output logic        write_to_fifo_req,
input  logic        write_to_fifo_ack
```

<a id="synchronization"></a>

### 同步

<span class="Summary">用户必须避免自行实现 CDC 同步器，而应依赖经过验证的库实现。</span>

<span class="Summary">任何包含 CDC 同步器的模块都必须将各时钟域的逻辑分离并封装到单独的子模块中。</span>

在同一层次级别中，包含 CDC instantiation 的地方不得同时存在组合逻辑或时序逻辑代码。如果模块中存在多个时钟域，则属于每个时钟域的所有逻辑都必须与其他时钟域分离，并封装在一个或多个子模块中。

*例外：*CDC 实现（例如来自设计库的实现）不受此规则约束。按设计，它们需要在同一模块内（在某一层次级别上）混合多个时钟域的逻辑。

*理由：*在同一模块中混合来自多个时钟域的功能逻辑会导致组合逻辑和时序逻辑的可读性变差（例如，逻辑表达式中的信号需要额外的[时钟名前缀](#clock-domains)），并可能增加意外 CDC 错误的风险（例如，在没有同步器的情况下跨时钟域）。此风格规则强制对不同时钟域的逻辑进行结构上的分离。

<div class='goodcode'></div>

```verilog
module module_foo_bar (
    ...
);
  // 正确：使用 CDC 同步器库模块。
  cdc cdc_foo_bar (.foo_clk, .bar_clk, ...);

  // 正确："foo" 时钟域的子模块；实例化 CDC 的模块中没有
  // 未封装的逻辑。
  submodule_0 submodule_0_foo (.clk(foo_clk), ...);
  submodule_1 submodule_1_foo (.clk(foo_clk), ...);

  // 正确："bar" 时钟域的子模块；没有未封装的逻辑。
  submodule_2 submodule_2_bar (.clk(bar_clk), ...);

  // 正确：此处没有推断出的逻辑，只是一个结构赋值，并且两个
  // 信号显然处于同一时钟域。
  assign bar_x = bar_y;
endmodule
```

<div class='badcode'></div>

```verilog
module module_foo_bar (
    ...
);
  cdc cdc_foo_bar (.foo_clk, .bar_clk, ...);

  // 错误：在实例化 CDC 的模块中存在未封装的组合逻辑。
  always_comb begin
    // ... 这里有一些 foo_* 组合逻辑 ...
  end

  // 错误：在实例化 CDC 的模块中存在未封装的时序逻辑。
  always @(posedge bar_clk) begin
    // ... 这里有一些 bar_* 时序逻辑 ...
  end

  // 错误：assign 语句在实例化 CDC 的模块中推断出
  // 组合逻辑。
  assign bar_x = ^bar_y;
endmodule
```

<a id="top-level-implementation"></a>

### 顶层实现

<span class="Summary">一组强调顶层实现可维护性的指导原则。</span>

顶层实现是许多设计的痛点。以下建议侧重于保持顶层实现简单且可维护。

建议采用以下做法：

-   顶层 instance 中*没有逻辑或寄存器*。所有逻辑都在子模块内实现。顶层 instance 只包含子模块的 instance。
-   *端口到信号的简单映射*。目标是使端口到信号的映射尽可能简单（且可自动化）。最佳实践是让顶层信号名与端口名完全相同。当这不可行时，以下简单且一致的映射方案是次优选择：
    -   一致的重命名：将所有带某一前缀的端口映射到带另一前缀的信号。例如，一组 “m\_axi\_\*” 端口可以一致地映射到一组 “s05\_axi\_\*” 线网。
    -   将端口映射到更大总线的某一 bit slicing。例如，`access_requestN` 端口可以连接到 `access_request[5]` 线网。
    -   如果使用了接口，可能需要创建一个与接口名或 modport 名不同的一致 instance 名称。
-   考虑使用 [verilogpp](https://github.com/google/verilogpp) 等自动化工具*自动化*生成顶层模块。

<a id="registered-inputs-and-outputs"></a>

### 寄存输入与输出

<span class="Summary">强烈建议将模块边界寄存器放在输出上。</span>

放置模块边界寄存器时，强烈建议将寄存器放在模块输出上，而不是模块输入上。

如果非平凡模块的输出未被寄存，必须在模块的头注释中清楚记录这一点。

顶层模块必须具有寄存的输入和输出，以获得最大的顶层布线灵活性。

假定所有模块的输入都来自前一个模块的输出触发器，因此通常不需要寄存模块的输入，但以下两种情况除外：

-   来自外部引脚的输入必须先寄存（重定时）再使用。
-   顶层模块可以同时寄存输入和输出，以最大化布线灵活性。

<a id="verification"></a>

## 验证

<a id="verification-summary"></a>

### 概述

<span class="Summary">本节记录了用 Verilog 编写设计验证（DV）代码的指导原则。</span>

<a id="assertions"></a>

### assertion

<span class="Summary">逻辑中的假设和不变式必须以运行时 assertion 的形式正式表达。</span>

assertion 必须表示始终发生的行为（不得用于标记仿真中可能出现的错误条件）。

assertion 必须放在 RTL 文件中，以便 assertion 与其相关逻辑彼此靠近。

必须按照以下指导在设计中使用 assertion：

-   模块的所有输入端口（时钟、复位、test、debug 或不受约束的数据端口除外）必须包含在至少一个描述协议的 assertion 中。
-   模块的所有输出端口（test 和 debug 除外）必须包含在至少一个描述模块功能及信号协议的 assertion 中。
-   模块中所有综合出的功能寄存器必须位于某个 assertion 的影响锥内。此外，它们与 assertion 之间的逻辑不得超过三级静态层次。
-   模块重要的端到端行为必须用 assertion 描述。
-   模块的任何最低性能水平必须用 assertion 描述。可能需要一些性能测量调试逻辑来补充 assertion。

尽可能使用[标准化的 assertion 宏](#assertion-macros)。

<a id="unit-tests"></a>

### 单元测试与设计者测试

<span class="Summary">共享库和[可复用 IP](#reusable-ip) 设计模块需要完备的单元测试。所有其他设计模块需要设计者测试。</span>

<a id="naming-unit-tests"></a>

#### 单元测试命名

单元测试模块必须以字符串 “\_test” 结尾。例如，`dma_controller_test`。

<a id="minimum-testing-requirements"></a>

#### 最低测试要求

如果 RTL 是[可复用 IP](#reusable-ip)，则每个特性都必须经过完备测试。

否则：

1.  设计模块必须能够详细展开（elaborate）并通过 lint 检查。
1.  设计模块必须能退出复位，且输出上无 X。
1.  至少有一个事务经过该模块并被正确观测到。

第二类也称为“设计者测试”。

<a id="constraints"></a>

### 约束

<span class="Summary">为约束命名时使用 `lower_snake_case`，并带 `_c` 后缀。</span>

<div class='goodcode'></div>

```verilog
constraint legal_pkt_size_in_bytes_c {
  pkt_size_in_bytes inside {[64:1500]};
}
```

<div class='badcode'></div>

```verilog
constraint c_My_Constraint { // c_ 在开头。不是 lower_snake_case。
  pkt_size_in_bytes inside {[64:1500]};
}
```

<a id="plusargs"></a>

### Plusargs

<a id="plusarg-value-assignment"></a>

#### Plusarg 取值赋值

<span class="Summary">plusarg 必须指定要赋给变量的值（例如使用 +en_foo=1，而不是 +en_foo）。不要使用 $test$plusargs。</span>

例如：

<div class='goodcode'></div>

```verilog
bit en_ingress;
bit plusarg_found = $value$plusargs("en_ingress=%d", en_ingress);
if (en_ingress) begin
  // 执行某些操作……
end
```

<div class='badcode'></div>

```verilog
bit en_ingress;
if ($test$plusargs("en_ingress")) begin
  // 执行某些操作……
end
```

<a id="plusarg-naming"></a>

#### Plusarg 命名

<span class="Summary">plusarg 的名称必须与存储所传入 plusarg 的变量相匹配，且排除 plusarg 或变量的任何前缀或后缀。</span>

例如：

<div class='goodcode'></div>

```verilog
int foo;
int prefix_bar_suffix;
// 以下任一 plusarg 运行时调用都是可接受的：
// +foo=42
// +FOO=42
// +prefix_foo_suffix=42
// +bar=123
// +prefix_bar_suffix=123
// +PREFIX_BAR_SUFFIX=123
```

<div class='badcode'></div>

```verilog
string file_name;
// plusarg 字符串名与变量名必须匹配。以下均不可接受：
// +filename="foo.txt"
// +file="foo.txt"
```

<a id="text-formatting"></a>

### 文本格式化

<a id="number-formatting"></a>

#### 显示的数字格式

<span class="Summary">打印的数字必须按以下示例所示加上其基数前缀。</span>

在为日志文件格式化数字的文本表示时，应清楚说明所包含的数据。

使打印数字的基数清晰可辨。十进制数字不带基数前缀打印。

二进制：`0b` 或 `'b`

十六进制：`0x` 或 `'h`

对大型结构体的各个字段分别解码，而不是让用户手工解码原始值。

<div class='goodcode'></div>

```verilog
$display("0x%0x", some_hex_value);
$display("0b%0b", some_binary_value);
$display("'h%0h", some_hex_value);
$display("'b%0b", some_binary_value);
$display("%0d", some_decimal_value);
```

<div class='badcode'></div>

```verilog
$display("%0x", some_hex_value);
$display("%0b", some_binary_value);
$display("0d%0d", some_decimal_value);
$display("'d%0d", some_decimal_value);
```

<a id="string-formatting"></a>

#### 字符串格式化

<span class="Summary">使用 `$sformatf()` 进行字符串类型格式化。避免使用 `$display()` 格式化字符串类型。</span>

[SystemVerilog-2017 standard] 对 `$display()` 必须如何处理字符串类型格式化表述含糊。各仿真器对此功能的实现各不相同。`$sformatf()` 的解释和实现更为一致。

<div class='goodcode'></div>

```verilog
string str_type = "Hello %s";
// 正确：使用 $sformatf() 进行字符串类型格式化
string str_type_sformat = $sformatf(str_type, "world!");
$display(str_type_sformat);

// 正确：在同一行调用 $sformatf() 和 $display()
$display($sformatf(str_type, "world!"));
```

<div class='goodcode'></div>

```verilog
// 允许使用 $display() 进行字符串字面量格式化
$display("Hello %s", "world!");
```

<div class='badcode'></div>

```verilog
string str_type = "Hello %s";
// 错误：使用 $display() 进行字符串类型格式化
$display(str_type, "world!");
```

<a id="forbid-line-continuations"></a>

#### 字符串字面量的续行

不要使用 '\'（反斜杠）字符将长字符串字面量续到下一行，而应使用 `{}` 字符串拼接操作符。

<div class='goodcode'></div>

```verilog
$display({"a really long ",
          "long long quoted string"});
```

<div class='badcode'></div>

```verilog
$display("a really long \
long long quoted string");  // 错误：字符串字面量的续行
```

<a id="loops"></a>

### 循环操作符

<span class="Summary">优先使用 foreach 循环。</span>

在可能的情况下，优先使用 foreach 循环，而不是等价的循环操作符。它们更简洁，也更不容易出现细微错误。

<div class='goodcode'></div>

```verilog
foreach (data[byte_i]) begin
  data[byte_i] = 0;
end

// 多维数组的紧凑写法。
foreach (data[burst_i, byte_i]) begin
  data[burst_i][byte_i] = 0;
end
```

<div class='badcode'></div>

```verilog
// 可读性较差，且注意下面的笔误，必须是 '<' 而不是 '<='。
for (int byte_i = 0; byte_i <= data.size(); byte_i++) begin
  data[byte_i] = 0;
end
```

### assertion 内的代码

不要对 `randomize` 的调用做 assertion。更一般地，不要将任何带副作用的表达式放入 assert 语句中。

SystemVerilog 有几种禁用所有 assertion 的方式，例如 `$assertoff` 或 `$assertkill`。根据 LRM，当 assertion 被禁用时，后续的 assertion 尝试将不会求值 assertion 表达式（直到通过 `$asserton` 或其替代方式重新启用 assertion）。当 assertion 表达式中使用 randomize 时，这尤其糟糕，因为被禁用的 assertion 会导致对象未被随机化。

<div class='goodcode'></div>

```verilog
ret = item.randomize() with {<constraints>};
assert(ret);
```

<div class='badcode'></div>

```verilog
assert(randomize(<some variables>) with {<constraints>});
assert(item.randomize() with {<constraints>});
assert(function_with_side_effects());
```

### Wait 与 Fork

始终将 `wait fork` 或 `disable fork` 结构放在隔离用的 `fork ... join` 块内，否则环境可能会等待其他更早的、它本不打算等待的 fork。

<div class='goodcode'></div>

```verilog
fork begin : isolation_fork
  fork
    begin
      fork1();
    end
    begin
      fork2();
    end
  join_any
  disable fork;
end : isolation_fork
join
```

<a id="void-casts"></a>

### Void 转换

不要对具有有用或重要返回值的调用做 void 转换。这包括对 `uvm_config_db::get`、`uvm_hdl_read`、`randomize` 等的调用。

例如，**不要这样做**：

<div class='badcode'></div>

```verilog
void'(randomize(<some variables>) with {<constraints>});
void'(item.randomize() with {<constraints>});
void'(uvm_config_db#(<object>)::get(<parameters>));
void'(uvm_hdl_read($sformatf("%sglink_gsw_link_down", glink_path), rd_lnk_dwn));
```

相反，应检查 `randomize` 及类似调用的返回值，以便处理潜在错误。

<div class='goodcode'></div>

```verilog
if (!item.randomize() with {<constraints>}) begin
  <issue error>
end

if (!uvm_config_db#(<object>)::get(<parameters>)) begin
  <issue error>
end
```

<a id="associative-arrays"></a>

### 关联数组

<span class="Summary">不要使用通配符索引 [*] 的关联数组。</span>

通配符索引的关联数组难以使用，因为元素类型可以是任何类型。始终为关联数组指定具体的索引类型：

<div class='goodcode'></div>

```verilog
bit channel_enable[int];
register_t registers[string];
int object_count[index_type];
```

<div class='badcode'></div>

```verilog
int object_count[*];  // 错误：通配符索引数组
```

### Bind 语句

在验证中可以使用 `bind` 语句。这是使用基于 assertion 的监视器的首选方式。

当 bind 一个所有端口均为输入的模块时，允许使用 “.\*” 进行隐式端口声明。

<a id="program-block"></a>

### Program 块

<span class="Summary">不要使用 `program` 和 `endprogram` 块。</span>

它会带来虚假的安全感。应改用 `module` 和 clocking 块来避免 DUT 竞争条件。

<a id="simulator-specific"></a>

### 仿真器特定代码

<span class="Summary">所有仿真器特定代码都必须包裹在预处理保护中。</span>

以下宏名始终由各仿真器定义。必须使用这些名称来包裹所有仿真器特定代码，以便代码可以针对每种仿真器编译。

-   `VCS` - 用于 VCS
-   `INCA` - 用于 Incisive/NCsim/Irun
-   `XCELIUM` - 用于 Xcelium/xrun
-   `DSIM` - 用于 DSim

<div class='goodcode'></div>

```verilog
`ifdef VCS
  $stack();
`endif
```

<a id="forbidden-system-functions"></a>

### 禁用的系统任务与系统函数

不要使用以下函数。

*   `$psprintf`：`$psprintf` 被许多工具支持，因为它在语言的旧版本中是合法的。然而，它不在语言参考手册中。请替换为 SystemVerilog 的 `$sformatf`。

*   `$random` 和 `$dist_*`：不得使用这些函数，因为它们不属于 SystemVerilog 随机稳定性模型的一部分，可能会破坏仿真的可复现性。请改用 $urandom 或 randomize()。

*   `$srandom`：不得使用 `$srandom`，因为它不属于 SystemVerilog 标准的一部分。请改用 `process::self().srandom()`。

*   `$display`、`$displayb/o/h`、`$write`、`$writeb/o/h`：在 UVM 环境中，不要使用 `$display` 或类似的 “display” 系统任务来显示消息，而应使用标准的 [UVM 日志](#uvm-logging)宏，以获得一致且可控的消息日志记录方式。

*   `$info`、`$fatal`、`$error`、`$warning`：在 UVM 环境中，不要使用 “severity” 系统任务，而应使用相应的 [UVM 日志](#uvm-logging)宏。

<a id="uvm"></a>

### UVM

<a id="uvm-phase-super-convention"></a>

#### Phase 方法

<span class="Summary">在派生类中重写 UVM phase 方法时，始终调用 `super.<phase_name>(phase)`。</span>

在派生自 UVM 组件的类中重写 UVM phase 方法（如 `build_phase`、`connect_phase`、`run_phase` 等）时，必须使用 `super.<phase_name>(phase)` 调用父类的实现。这确保父类执行的任何设置或配置都会被执行。

如果基类是直接的 UVM 库类（如 `uvm_component`、`uvm_test`、`uvm_env` 等），且已知其默认实现为空，则允许例外，但仍建议为了保持一致性和面向未来而调用它。对于用户自定义的基类，则必须调用。

<div class='goodcode'></div>

```verilog
class my_test extends base_test;
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // ... 自定义 build 逻辑 ...
  endfunction
endclass
```

<div class='badcode'></div>

```verilog
class my_test extends base_test;
  virtual function void build_phase(uvm_phase phase);
    // 缺少 super.build_phase(phase)
    // ... 自定义 build 逻辑 ...
  endfunction
endclass
```

<a id="uvm-logging"></a>

#### UVM 日志

<span class="Summary">在 UVM 环境中，仅使用 `` `uvm_info ``、`` `uvm_error `` 和 `` `uvm_fatal `` 这些 UVM 消息宏进行消息日志记录。</span>

在 UVM 环境中，仅使用以下 UVM 宏来显示日志消息：

-   `` `uvm_info(ID, message, verbosity) ``：用于信息性消息。
-   `` `uvm_error(ID, message) ``：用于表示需要解决的问题的消息。
-   `` `uvm_fatal(ID, message) ``：用于表示导致仿真停止的严重问题的消息。

不要调用 `uvm_report_*` 等底层 UVM 函数。宏对详细程度（verbosity）、时间戳和组件标识提供了更好的控制。

不要使用 `` `uvm_warning `` 宏。应将消息归类为信息性（info），或归类为传达需要解决的问题（error 或 fatal）。尽管该宏被禁止，仍建议将基础设施设置为把 `` `uvm_warning `` 当作错误处理。

<div class='goodcode'></div>

```verilog
`uvm_error(get_full_name(), $sformatf("Unsupported burst type : %s", burst_type.name()))
```

<div class='badcode'></div>

```verilog
$display("Debug: Byte enable=%d", byte_en);
uvm_report_info("ID", "Debug message", UVM_LOW)
`uvm_warning(get_full_name(), "Incorrect condition, maybe")
```

<a id="uvm-macro-semicolon"></a>

#### UVM 宏分号

<span class="Summary">不要在 UVM 宏调用后追加分号。</span>

UVM 宏（包括 `` `uvm_info `` 等消息宏和 `` `uvm_do `` 等序列动作宏）之后不得跟分号。追加分号会产生空语句，在诸如没有 `begin` / `end` 块的 `if` 语句这类上下文中可能导致语法错误。

<div class='goodcode'></div>

```verilog
// 正确：UVM 宏之后不得跟分号。
`uvm_info("ID", "Message", UVM_LOW)
`uvm_do(my_seq)
```

<div class='badcode'></div>

```verilog
// 错误：不要在 UVM 宏调用后追加尾随分号。
`uvm_info("ID", "Message", UVM_LOW);
`uvm_do(my_seq);
```

<a id="sequences-and-sequence_items"></a>

#### 序列与 Sequence_items

在执行序列之前，调用序列的 `randomize()` 或 `randomize() with {}` 函数。

<a id="uvm-create"></a>

#### 创建对象与组件

<span class="Summary">使用 `create()` API 创建 UVM 对象和组件。</span>

使用 `type_id::create()` API instantiate 所有 UVM 对象和组件。这是标准的 UVM 编程实践，也是利用 UVM factory 特性（如类型覆盖和 instance 覆盖）所必需的。

对于不打算复用的对象或组件（如 TLM 端口、export 和 analysis 端口），或当可以获得显著性能提升时，允许例外。在此类例外情况下，可以直接使用 `new()`。

创建派生自 `uvm_component` 的类时，将 `this` 作为 `parent` 参数传入，以便正确构建组件层次结构。

<div class='goodcode'></div>

```verilog
env_h = tb_block_env::type_id::create("env_h", this);
ip_pkt = tx_seq_item::type_id::create("ip_pkt");
```

<div class='badcode'></div>

```verilog
// 直接调用 new() 会绕过 UVM factory 并阻止覆盖。
env_h = new("env_h", this);
ip_pkt = new("ip_pkt");
```

<a id="uvm-naming"></a>

#### UVM 命名

<span class="Summary">使用 `type_id::create()` 创建 UVM 对象或组件时，字符串名称参数必须与它所赋值的变量名相匹配。</span>

对于数组赋值，字符串名称必须包含方括号中的索引（例如 `[<index>]`）。

这确保了命名一致性并有助于调试，因为 UVM 中的层次路径将与代码中的变量名一致。

<div class='goodcode'></div>

```verilog
my_agent = my_agent_type::type_id::create("my_agent", this);

// 对于数组，在字符串名称中包含索引
my_agents[i] = my_agent_type::type_id::create($sformatf("my_agents[%0d]", i), this);
```

<div class='badcode'></div>

```verilog
// 字符串名称与变量名不匹配
my_agent = my_agent_type::type_id::create("different_name", this);

// 对于数组，字符串名称缺少方括号中的索引
my_agents[i] = my_agent_type::type_id::create($sformatf("my_agents_%0d", i), this);
```

<a id="uvm-class-constructor-default-values"></a>

#### 类构造函数默认值

<span class="Summary">对于派生自 `uvm_object` 的类，构造函数参数 `name` 必须默认为 `""`。对于派生自 `uvm_component` 的类，构造函数不得指定默认值。</span>

为 UVM 类定义构造函数时：

-   扩展 `uvm_object` 的类必须将构造函数参数定义为 `string name = ""`（空字符串），并将其传递给 `super.new(name)`。不要提供非空的默认对象名。
-   扩展 `uvm_component` 的类必须将构造函数参数定义为 `(string name, uvm_component parent)`，且不带默认参数值。

<div class='goodcode'></div>

```verilog
// 派生自 uvm_object 的类构造函数
function new (string name = "");

// 派生自 uvm_component 的类构造函数
function new (string name, uvm_component parent);
```

<div class='badcode'></div>

```verilog
// 错误：name 默认参数必须为 ""
function new (string name = "my_object");

// 错误：为 parent 或 name 提供了默认参数值
function new (string name = "my_component", uvm_component parent = this);
```

<a id="uvm-test-execution"></a>

#### 测试执行

<span class="Summary">不要向 `run_test()` 传递参数。</span>

始终不带参数调用 `run_test()`。改用 `+UVM_TESTNAME=test_name` 在命令行中指定测试名，而不是在代码中硬编码。

<div class='goodcode'></div>

```verilog
initial begin
  run_test();
end
```

<div class='badcode'></div>

```verilog
initial begin
  run_test("my_test_name");
end
```
