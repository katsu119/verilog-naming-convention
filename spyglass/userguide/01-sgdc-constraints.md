# 1. 约束（SGDC）怎么用

> 命令手册原文见 [cmds/sgdc.txt](./cmds/sgdc.txt)、[cmds/read_file.txt](./cmds/read_file.txt)、
> [cmds/clock_root.txt](./cmds/clock_root.txt)、[cmds/reset.txt](./cmds/reset.txt)、
> [cmds/waive.txt](./cmds/waive.txt)。

## 1.1 SGDC 是什么

**SGDC = SpyGlass Design Constraints**，一个 Tcl 语法的约束文件，用来把
“设计意图/事实”告诉 SpyGlass：

* 哪些信号是**时钟**、周期多少、属于哪个 domain；
* 哪些是**复位**，同步还是异步、高有效还是低有效；
* 哪些路径是 **false path / multicycle**；
* 哪些信号/单元要 **dont_touch / blackbox**；
* 哪些**消息要 waive**（按规则、按文件、按严重度）；
* 层次抽象（`abstract_*`）、DFT/低功耗相关约束。

它**不描述代码该怎么写**。SGDC 里没有一个关键字是“信号名必须小写下划线”。

## 1.2 怎么挂进工程

```tcl
# 方式 A：当文件读进来（推荐，位置在 read_file 之后、current_goal 之前）
read_file -type sgdc /abs/path/clocks.sgdc

# 方式 B：block-level SGDC 导入（SoC 流程）
sgdc -import B1 "/u/user1/B1.sgdc"

# 方式 C：SDC 自动转 SGDC
set_goal_option sdc2sgdc 1
```

`read_file -type sgdc` 的 scope 是 PROJECT/GOAL，所以**不能**放在
`define_goal { ... }` 的花括号里（man page 明确写了 custom goal 里只允许
`set_goal_option` / `set_parameter`）。

## 1.3 文件里写什么

语法骨架：`current_design <DU>` 之后的一串约束只作用于这个 design unit。

```tcl
// ---- 时钟 -------------------------------------------------------------
current_design cdc_multi_clock_bad
clock -name clk_a -period 10
clock -name clk_b -period 10

// ---- 复位 -------------------------------------------------------------
current_design active_low_bad
clock -name clk  -period 10
reset -name rst  -sync  -value 0     // 低电平有效
reset -name irq  -async -value 0

// ---- 多时钟域（CDC 类规则靠这个才认得出 domain）------------------------
current_design foo_to_bar_cdc_fifo
clock -name foo_clk -period 10 -domain foo
clock -name bar_clk -period 20 -domain bar
```

完整可跑示例：[examples/clocks.sgdc](./examples/clocks.sgdc)。

常用关键字（每个都有独立 man page，见 `cmds/`）：

| 关键字 | 作用 |
| --- | --- |
| `clock` / `create_generated_clock` | 时钟、生成时钟 |
| `reset` | 复位（`-sync/-async`、`-value 0|1`） |
| `set_case_analysis` / `set_false_path` / `set_multicycle_path` | 时序例外 |
| `domain` / `domain_override` | 时钟域划分 |
| `dont_touch` / `set_dont_touch_network` | 综合保护 |
| `abstract_instance` / `abstract_port` | 层次抽象 |
| `waive` | 消息免检（见下） |

## 1.4 三种“把东西调成我要的样子”的手段

这是最容易和“约束”混淆的地方。SpyGlass 里能调的东西分三层：

| 手段 | 作用域 | 用途 | 例子 |
| --- | --- | --- | --- |
| **SGDC 约束** | 设计事实 | 告诉工具哪根线是时钟/复位、哪条路径是例外、哪些消息免检 | `clock -name clk -period 10` |
| **`set_parameter`** | 规则参数 | 改**已有规则**的阈值/正则 | `set_parameter signame {/^[a-z][a-z0-9_]*$/}` |
| **`set_goal_option overloadrules`** | 规则严重度 | 把某条规则从 Warning 提到 Error | `set_goal_option overloadrules SigName+severity=Error` |
| **`waive`** | 结果过滤 | 按规则/文件/行/严重度免检 | `waive -rule GNV_TopName -file x.sv` |

注意 `set_parameter` / `overloadrules` **不是** SGDC 文件内容：它们的 scope 是
METHODOLOGY/GOAL，写在工程文件或 `define_goal { ... }` 里。

### 参数必须用 Tcl 花括号包

```tcl
# 错：正则里的 [a-z] 会被 Tcl 当成命令替换 -> invalid command name "a-z"
set_parameter signame "/^[a-z][a-z0-9_]*$/"

# 对
set_parameter signame {/^[a-z][a-z0-9_]*$/}
```

（这个坑实测踩过：`define_goal: error found while reading custom goal ... invalid command name "a-z"`。）

## 1.5 约束到底有没有生效？看这几行

跑完 goal 后 `spyglass.out` 里会有：

```text
   SGDC Checks        :      0 error,     11 warnings,      0 information message
```

* `SGDC Checks: 0 error` —— 约束文件语法/引用没问题；
* `checkSGDC_01` —— `current_design` 写的 design unit 在设计里不存在
  （常见于 `-alltop` 只跑了部分语料）；
* `checkSGDC_03` —— 这个模块**一条约束都没写**（提示性 warning，不影响其它规则）。

实测（`tools/run_native.sh ... -S userguide/examples/clocks.sgdc`）：

```text
   Design Read        : 0 error,  0 warning, 12 information messages
   SGDC Checks        : 0 error, 11 warnings,  0 information message
```

## 1.6 约束能不能用来查命名？

**不能**，但约束能让“依赖时钟/复位识别的规则”活过来。

`reset` 的 man page 原文：

> Rules that check for resets require you to specify the names of reset signals
> using the `reset` keyword in a SpyGlass Design Constraints file.

也就是说：`ClkName`、`ResetName`、`Clock_*`、`Reset_*`、CDC 系列规则**要先有约束才会跑**。
但“名字该怎么写”这个**判断**仍然在被那些规则里，不在 `.sgdc` 里。

这就引出下一篇：约束与规则的边界。
