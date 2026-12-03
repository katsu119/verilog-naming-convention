# Google Verilog Style Guide 测试覆盖报告

本报告由测试清单自动生成，配合 `tests/google_style/run_tests.sh` 使用。

## 总览

- 已启用并覆盖的 lint 规则：**54** 条
- 明确排除的 lint 规则：**7** 条（见下文）
- formatter 测试类别：**10** 类（基础排版、模块头、实例化、case、声明对齐、换行、end/else、class/covergroup、预处理/宏、注释/标签）
- 运行：`./tests/google_style/run_tests.sh`

## Lint 规则覆盖

| 类别 | Verible 规则 | Google 章节 | Bad 夹具（预期条数） |
| --- | --- | --- | --- |
| 文件与设计元素 | `module-filename` | [file-names](https://google.github.io/styleguide/verilogguide.html#file-names) | `lint/bad/file_module_mismatch.sv` (1) |
| 文件与设计元素 | `package-filename` | [file-names](https://google.github.io/styleguide/verilogguide.html#file-names) | `lint/bad/file_package_mismatch.sv` (1) |
| 文件与设计元素 | `one-module-per-file` | [file-names](https://google.github.io/styleguide/verilogguide.html#file-names) | `lint/bad/file_two_modules.sv` (1) |
| 命名 | `signal-name-style` | [signal-conventions](https://google.github.io/styleguide/verilogguide.html#signal-conventions) | `lint/bad/naming.sv` (2) |
| 命名 | `parameter-name-style` | [constants](https://google.github.io/styleguide/verilogguide.html#constants) | `lint/bad/naming.sv` (2) |
| 命名 | `parameter-type-name-style` | [parameterized-objects](https://google.github.io/styleguide/verilogguide.html#parameterized-objects) | `lint/bad/types.sv` (1) |
| 命名 | `enum-name-style` | [enumerations](https://google.github.io/styleguide/verilogguide.html#enumerations) | `lint/bad/types.sv` (1) |
| 命名 | `struct-union-name-style` | [struct-union-conventions](https://google.github.io/styleguide/verilogguide.html#struct-union-conventions) | `lint/bad/types.sv` (1) |
| 命名 | `interface-name-style` | [naming-overview](https://google.github.io/styleguide/verilogguide.html#naming-overview) | `lint/bad/interface_naming.sv` (1) |
| 命名 | `macro-name-style` | [defines](https://google.github.io/styleguide/verilogguide.html#defines) | `lint/bad/naming.sv` (1) |
| 命名 | `constraint-name-style` | [constraints](https://google.github.io/styleguide/verilogguide.html#constraints) | `lint/bad/naming.sv` (1) |
| 命名 | `create-object-name-match` | [uvm-naming](https://google.github.io/styleguide/verilogguide.html#uvm-naming) | `lint/bad/uvm.sv` (1) |
| 命名 | `positive-meaning-parameter-name` | [binary-parameters](https://google.github.io/styleguide/verilogguide.html#binary-parameters) | `lint/bad/constants.sv` (1) |
| 类型与常量 | `typedef-enums` | [enumerations](https://google.github.io/styleguide/verilogguide.html#enumerations) | `lint/bad/types.sv` (1) |
| 类型与常量 | `typedef-structs-unions` | [structs-unions](https://google.github.io/styleguide/verilogguide.html#structs-unions) | `lint/bad/types.sv` (1) |
| 类型与常量 | `explicit-parameter-storage-type` | [constants](https://google.github.io/styleguide/verilogguide.html#constants) | `lint/bad/constants.sv` (1) |
| 类型与常量 | `proper-parameter-declaration` | [constants](https://google.github.io/styleguide/verilogguide.html#constants) | `lint/bad/constants.sv` (1) |
| 模块与实例化 | `forbid-defparam` | [module-instantiation](https://google.github.io/styleguide/verilogguide.html#module-instantiation) | `lint/bad/modules.sv` (1) |
| 模块与实例化 | `module-parameter` | [module-instantiation](https://google.github.io/styleguide/verilogguide.html#module-instantiation) | `lint/bad/modules.sv` (1) |
| 模块与实例化 | `module-port` | [module-instantiation](https://google.github.io/styleguide/verilogguide.html#module-instantiation) | `lint/bad/modules.sv` (1) |
| generate 结构 | `generate-label` | [generate-constructs](https://google.github.io/styleguide/verilogguide.html#generate-constructs) | `lint/bad/generate_example.sv` (1) |
| generate 结构 | `generate-label-prefix` | [generate-constructs](https://google.github.io/styleguide/verilogguide.html#generate-constructs) | `lint/bad/generate_example.sv` (1) |
| generate 结构 | `v2001-generate-begin` | [generate-constructs](https://google.github.io/styleguide/verilogguide.html#generate-constructs) | `lint/bad/generate_example.sv` (1) |
| generate 结构 | `legacy-generate-region` | [generate-constructs](https://google.github.io/styleguide/verilogguide.html#generate-constructs) | `lint/bad/generate_example.sv` (1) |
| generate 结构 | `legacy-genvar-declaration` | [generate-constructs](https://google.github.io/styleguide/verilogguide.html#generate-constructs) | `lint/bad/generate_example.sv` (1) |
| generate 结构 | `module-begin-block` | [problematic-floating-begin-end](https://google.github.io/styleguide/verilogguide.html#problematic-floating-begin-end) | `lint/bad/generate_example.sv` (1) |
| 逻辑与 case | `always-comb` | [combinational-logic](https://google.github.io/styleguide/verilogguide.html#combinational-logic) | `lint/bad/logic_example.sv` (1) |
| 逻辑与 case | `always-comb-blocking` | [combinational-logic](https://google.github.io/styleguide/verilogguide.html#combinational-logic) | `lint/bad/logic_example.sv` (1) |
| 逻辑与 case | `always-ff-non-blocking` | [seq-logic-use-non-blocking](https://google.github.io/styleguide/verilogguide.html#seq-logic-use-non-blocking) | `lint/bad/logic_example.sv` (1) |
| 逻辑与 case | `case-missing-default` | [case-statements](https://google.github.io/styleguide/verilogguide.html#case-statements) | `lint/bad/logic_example.sv` (1) |
| 函数与任务 | `explicit-function-lifetime` | [function-task-explicit-lifetime](https://google.github.io/styleguide/verilogguide.html#function-task-explicit-lifetime) | `lint/bad/functions.sv` (1) |
| 函数与任务 | `explicit-task-lifetime` | [function-task-explicit-lifetime](https://google.github.io/styleguide/verilogguide.html#function-task-explicit-lifetime) | `lint/bad/functions.sv` (1) |
| 函数与任务 | `explicit-function-task-parameter-type` | [function-task-argument-types](https://google.github.io/styleguide/verilogguide.html#function-task-argument-types) | `lint/bad/functions.sv` (2) |
| 位宽与数值 | `packed-dimensions-range-ordering` | [packed-ordering](https://google.github.io/styleguide/verilogguide.html#packed-ordering) | `lint/bad/widths.sv` (1) |
| 位宽与数值 | `unpacked-dimensions-range-ordering` | [unpacked-ordering](https://google.github.io/styleguide/verilogguide.html#unpacked-ordering) | `lint/bad/widths.sv` (1) |
| 位宽与数值 | `forbid-negative-array-dim` | [positive-array-bounds](https://google.github.io/styleguide/verilogguide.html#positive-array-bounds) | `lint/bad/widths.sv` (1) |
| 位宽与数值 | `truncated-numeric-literal` | [number-literals](https://google.github.io/styleguide/verilogguide.html#number-literals) | `lint/bad/widths.sv` (1) |
| 位宽与数值 | `undersized-binary-literal` | [number-literals](https://google.github.io/styleguide/verilogguide.html#number-literals) | `lint/bad/widths.sv` (1) |
| 位宽与数值 | `numeric-format-string-style` | [number-formatting](https://google.github.io/styleguide/verilogguide.html#number-formatting) | `lint/bad/widths.sv` (1) |
| 括号/转换/系统函数 | `suggest-parentheses` | [parentheses](https://google.github.io/styleguide/verilogguide.html#parentheses) | `lint/bad/misc.sv` (1) |
| 括号/转换/系统函数 | `void-cast` | [void-casts](https://google.github.io/styleguide/verilogguide.html#void-casts) | `lint/bad/misc.sv` (1) |
| 括号/转换/系统函数 | `invalid-system-task-function` | [forbidden-system-functions](https://google.github.io/styleguide/verilogguide.html#forbidden-system-functions) | `lint/bad/misc.sv` (2) |
| 括号/转换/系统函数 | `plusarg-assignment` | [plusarg-value-assignment](https://google.github.io/styleguide/verilogguide.html#plusarg-value-assignment) | `lint/bad/misc.sv` (1) |
| 宏与 UVM | `macro-string-concatenation` | [defines](https://google.github.io/styleguide/verilogguide.html#defines) | `lint/bad/misc.sv` (1) |
| 宏与 UVM | `forbidden-macro` | [uvm-logging](https://google.github.io/styleguide/verilogguide.html#uvm-logging) | `lint/bad/uvm.sv` (1) |
| 宏与 UVM | `uvm-macro-semicolon` | [uvm-macro-semicolon](https://google.github.io/styleguide/verilogguide.html#uvm-macro-semicolon) | `lint/bad/uvm.sv` (1) |
| 基础格式与结构 | `line-length` | [line-length](https://google.github.io/styleguide/verilogguide.html#line-length) | `lint/bad/formatting.sv` (1) |
| 基础格式与结构 | `no-tabs` | [tabs](https://google.github.io/styleguide/verilogguide.html#tabs) | `lint/bad/formatting_tabs.sv` (1) |
| 基础格式与结构 | `no-trailing-spaces` | [trailing-spaces](https://google.github.io/styleguide/verilogguide.html#trailing-spaces) | `lint/bad/formatting_trailing.sv` (1) |
| 基础格式与结构 | `posix-eof` | [posix-file-endings](https://google.github.io/styleguide/verilogguide.html#posix-file-endings) | `lint/bad/formatting_noeof.sv` (1) |
| 基础格式与结构 | `forbid-consecutive-null-statements` | [redundant-semicolons](https://google.github.io/styleguide/verilogguide.html#redundant-semicolons) | `lint/bad/formatting.sv` (2) |
| 基础格式与结构 | `forbid-line-continuations` | [line-continuation](https://google.github.io/styleguide/verilogguide.html#line-continuation) | `lint/bad/formatting.sv` (1) |
| 基础格式与结构 | `mismatched-labels` | [label-spacing](https://google.github.io/styleguide/verilogguide.html#label-spacing) | `lint/bad/misc.sv` (1) |
| 基础格式与结构 | `suspicious-semicolon` | [redundant-semicolons](https://google.github.io/styleguide/verilogguide.html#redundant-semicolons) | `lint/bad/misc.sv` (1) |

## 排除的 lint 规则

| 规则 | 排除原因 |
| --- | --- |
| `banned-declared-name-patterns` | 当前实现只硬编码拦截 `ILLEGALNAME`，不可配置，且不是 Google 指南条目。 |
| `dff-name-style` | 要求寄存器输出 `_q`、输入 `_next/_n/_d`，属于其他风格；Google 使用 `foo` / `foo_next` 写法。 |
| `port-name-suffix` | 要求端口 `_i` / `_o` 方向后缀，不属于 Google 风格。 |
| `explicit-begin` | Google 允许单行语句省略 `begin/end`；该规则会对单行 `always_ff` / `if` 误报。 |
| `instance-shadowing` | 不在 Google 指南中。 |
| `endif-comment` | Google 示例使用 `` `endif // MACRO ``，但未列为强制规则；可作为团队可选严格项。 |
| `disable-statement` | Google 指南没有对应章节，规则来自其他风格指南。 |

## Formatter 选项覆盖

风格选项位于 `.verible-format.flags`（语言服务器兼容）；`max_search_states`、`failsafe_success`、`verify_convergence` 位于 `.verible-format-cli.flags`（仅 CLI/CI）。

| 选项 | 值 | 覆盖夹具 / 说明 |
| --- | --- | --- |
| `--column_limit` | `100` | `line_wrapping.sv`、所有夹具 |
| `--indentation_spaces` | `2` | 所有夹具 |
| `--wrap_spaces` | `4` | `formal_parameters.sv`、`line_wrapping.sv` |
| `--line_terminator` | `LF` | 所有夹具 |
| `--line_break_penalty` | `2` | `line_wrapping.sv` |
| `--over_column_limit_penalty` | `100` | `line_wrapping.sv` |
| `--max_search_states` | `100000` | `line_wrapping.sv`（CLI flagfile） |
| `--alignment_group_boundary` | `blank-lines` | `declaration_alignment.sv` |
| `--module_net_variable_alignment` | `align` | `declaration_alignment.sv` |
| `--port_declarations_alignment` | `align` | `basic_indent_spacing.sv`、`formal_parameters.sv` |
| `--parameter_declaration_alignment` | `align` | `formal_parameters.sv` |
| `--formal_parameters_alignment` | `align` | `formal_parameters.sv` |
| `--named_port_alignment` | `align` | `named_ports_params.sv` |
| `--named_parameter_alignment` | `align` | `named_ports_params.sv` |
| `--struct_union_members_alignment` | `align` | `declaration_alignment.sv` |
| `--class_member_variable_alignment` | `align` | `class_covergroup.sv` |
| `--assignment_statement_alignment` | `align` | `basic_indent_spacing.sv`、`declaration_alignment.sv` |
| `--enum_assignment_statement_alignment` | `align` | `declaration_alignment.sv` |
| `--case_items_alignment` | `align` | `case_items.sv` |
| `--distribution_items_alignment` | `align` | `class_covergroup.sv` |
| `--formal_parameters_indentation` | `wrap` | `formal_parameters.sv` |
| `--port_declarations_indentation` | `wrap` | `basic_indent_spacing.sv` |
| `--named_port_indentation` | `wrap` | `named_ports_params.sv` |
| `--named_parameter_indentation` | `wrap` | `named_ports_params.sv` |
| `--port_declarations_right_align_packed_dimensions` | `false` | 显式固定为默认值，端口夹具覆盖 |
| `--port_declarations_right_align_unpacked_dimensions` | `false` | 显式固定为默认值，端口夹具覆盖 |
| `--class_parameter_space` | `false` | `class_covergroup.sv` |
| `--compact_indexing_and_selections` | `true` | `declaration_alignment.sv` |
| `--expand_coverpoints` | `false` | `class_covergroup.sv` |
| `--wrap_end_else_clauses` | `false` | `end_else.sv` |
| `--try_wrap_long_lines` | `true` | `line_wrapping.sv` |
| `--failsafe_success` | `false` | `run_tests.sh` 的语法错误检查（CLI flagfile） |
| `--verify_convergence` | `true` | 所有 expected/good 文件的 `--verify`（CLI flagfile） |

## Google 指南中无法自动检查的条目

以下条目需要代码评审，Verible lint/formatter 无法可靠检查：

| Google 章节 | 需要人工确认的内容 |
| --- | --- |
| [descriptive-names](https://google.github.io/styleguide/verilogguide.html#descriptive-names) | 名称是否足够描述用途、缩写是否可接受 |
| [ports](https://google.github.io/styleguide/verilogguide.html#ports) | 层次结构中同一信号是否保持同名 |
| [clock-and-reset-names](https://google.github.io/styleguide/verilogguide.html#clock-and-reset-names) | 时钟/复位是否命名为 `clk` / `rst` / `arst`，复位极性是否正确 |
| [signal-prefixes](https://google.github.io/styleguide/verilogguide.html#signal-prefixes) | 时钟域前缀、源-目的前缀、流水级前缀 |
| [signal-suffixes](https://google.github.io/styleguide/verilogguide.html#signal-suffixes) | 单位、`_n`、`_p/_n`、`_next`、`_d` 及后缀顺序 |
| [naming-overview](https://google.github.io/styleguide/verilogguide.html#naming-overview) | instance、function、task、class 名，枚举值 `kCamelCase`，module/package 名大小写 |
| [enumerations](https://google.github.io/styleguide/verilogguide.html#enumerations) | 枚举存储类型是否为 4 态 `logic` |
| [magic-numbers](https://google.github.io/styleguide/verilogguide.html#magic-numbers) | 是否用符号常量替代魔法数字 |
| [comments](https://google.github.io/styleguide/verilogguide.html#comments) | 注释拼写、语法、死代码清理 |
| [string-formatting](https://google.github.io/styleguide/verilogguide.html#string-formatting) | 字符串类型格式化是否使用 `$sformatf()` |
| [assertions](https://google.github.io/styleguide/verilogguide.html#assertions) | assertion 写法、`disable iff`、时序语义 |

## 维护方式

1. 新增 lint 夹具后，在 `lint/expected.tsv` 中增加 `file<TAB>rule<TAB>count`。
2. `run_tests.sh` 会校验：所有已启用规则都有 bad 夹具、good 文件 0 诊断、bad 文件计数完全匹配。
3. 新增 formatter 夹具时，先生成 `expected`，再把同一内容复制到 `good`，并确认 `--verify` 通过。

> 说明：`expected.tsv` 是测试清单；`expected/` 目录是 formatter golden 输出，两者不同。
