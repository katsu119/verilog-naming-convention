# Verible 工具链使用指南与 Google 风格 Lint 配置

> 本文基于本目录 `verible/` 下的预编译工具整理。
> 版本：`v0.0-4306-g230db676`（commit `2026-11-30T18:52:57Z`，构建于 `2026-11-30T18:53:29Z`，macOS arm64 / Mach-O 可执行文件）。
> 这是一个滚动开发版本，不是语义化版本的正式发行版；不同快照之间命令行参数与规则可能变化。
>
> 规范基准：[Google Verilog Style Guide](https://google.github.io/styleguide/verilogguide.html)（本地中文译本见 [verilogguide.zh-CN.md](./verilogguide.zh-CN.md)）。

## 0. 快速开始

```bash
cd "/Users/katsu/Nutstore Files/Nutstore/workbench/verilog-naming-convention"

# 按 Google 命名规范检查单个文件（只启用 .rules.verible_lint 中列出的规则）
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint path/to/foo.sv

# 检查所有 SystemVerilog 文件
find rtl -type f \( -name '*.sv' -o -name '*.svh' \) -print0 \
  | xargs -0 ./verible/verible-verilog-lint --ruleset=none \
      --rules_config=.rules.verible_lint

# 格式化：先输出到终端预览（使用 Google 风格配置）
./verible/verible-verilog-format --flagfile=.verible-format.flags,.verible-format-cli.flags path/to/foo.sv
# 原地格式化
./verible/verible-verilog-format --flagfile=.verible-format.flags,.verible-format-cli.flags --inplace path/to/foo.sv
# 只检查是否已格式化（需要格式化时返回 1）
./verible/verible-verilog-format --flagfile=.verible-format.flags,.verible-format-cli.flags --verify path/to/foo.sv

# 运行完整 Google 规则/格式化测试套件
./tests/google_style/run_tests.sh

# 检查手工/半自动条目的正反例语料
./tests/google_guide/run_checks.sh
```

本目录已经准备好的内容：

| 路径 | 说明 |
| --- | --- |
| [.rules.verible_lint](./.rules.verible_lint) | 完整 Google lint 规则集（54 条规则） |
| [.verible-format.flags](./.verible-format.flags) | Google 风格 formatter 配置（LS 兼容） |
| [.verible-format-cli.flags](./.verible-format-cli.flags) | 仅 CLI/CI 使用的 formatter 参数 |
| [examples/google_style_examples.sv](./examples/google_style_examples.sv) | 快速导览：单文件 GOOD / BAD 对照（21 条诊断） |
| [examples/run_examples.sh](./examples/run_examples.sh) | 校验快速导览文件的规则命中数 |
| [tests/google_style/](./tests/google_style/) | 完整测试套件：54 条 lint 规则 + 10 类 formatter golden |
| [tests/google_style/COVERAGE.md](./tests/google_style/COVERAGE.md) | 规则/选项覆盖报告与排除项说明 |
| [tests/google_style/GAP_ANALYSIS.md](./tests/google_style/GAP_ANALYSIS.md) | 按 Google 指南 122 个 Summary 条目逐条分析覆盖率与缺口 |
| [tests/google_guide/](./tests/google_guide/) | 84 条手工/半自动条目的 SV + Verilog-2001 正反例语料 |
| [tests/google_guide/MAPPING.tsv](./tests/google_guide/MAPPING.tsv) | 条目 → good/bad 文件 → 预期问题 的追溯表 |
| [verible-testdata/lint/](./verible-testdata/lint/) | 从 Verible 官方仓库下载的 73 个 lint 测试样例 |
| [.vscode/settings.json](./.vscode/settings.json) | VS Code + Verible 扩展的工作区配置 |

---

## 1. 这批文件是什么

Verible 是 [Chips Alliance](https://chipsalliance.org/) 维护的 SystemVerilog 开发工具集，包含词法/语法解析器、格式化器、风格 linter、语言服务器（LSP）和代码索引工具。

- 官方文档站：<https://chipsalliance.github.io/verible/>
- 源码与各工具 README：<https://github.com/chipsalliance/verible>
- lint 规则文档：<https://chipsalliance.github.io/verible/verilog_lint.html>

下载到的 11 个文件都是独立的命令行程序，彼此不依赖，运行时不需要安装额外运行时环境。语言服务器（`verible-verilog-ls`）由编辑器通过标准输入/输出（stdio）启动。

### 工具一览

| 可执行文件 | 类别 | 一句话用途 | 官方文档 |
| --- | --- | --- | --- |
| `verible-verilog-syntax` | 解析 | 检查语法，打印 token / 语法树，导出 JSON | [syntax](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/syntax) |
| `verible-verilog-lint` | 检查 | SystemVerilog 风格 linter，支持自动修复 | [lint](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/lint) |
| `verible-verilog-format` | 格式化 | SystemVerilog 代码格式化器 | [formatter](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/formatter) |
| `verible-verilog-ls` | 编辑器集成 | LSP 语言服务器 | [ls](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/ls) |
| `verible-verilog-diff` | 校验 | 比较两个文件的词法差异 | [diff](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/diff) |
| `verible-verilog-obfuscate` | 脱敏 | 等长替换标识符，保持空白与位置 | [obfuscator](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/obfuscator) |
| `verible-verilog-preprocessor` | 预处理 | 预处理、去注释、生成 `ifdef` 变体 | [preprocessor](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/preprocessor) |
| `verible-verilog-project` | 项目级分析 | 文件依赖、符号表定义与引用 | [project](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/project) |
| `verible-verilog-kythe-extractor` | 索引 | 生成 Kythe 索引 facts（JSON / proto） | [kythe](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/kythe) |
| `verible-verilog-kythe-kzip-writer` | 索引 | 生成 Kythe KZip 归档 | [kythe](https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/kythe) |
| `verible-patch-tool` | 辅助 | 解析 unified diff，输出改动行或交互式应用补丁 | [common/tools](https://github.com/chipsalliance/verible/tree/master/verible/common/tools) |

---

## 2. 各工具详解

### 2.1 verible-verilog-syntax：语法检查与语法树

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/syntax>

用途：

- 检查 SystemVerilog 语法；
- 打印词法 token、过滤后的 token、语法树；
- 以 JSON 导出 token / 语法树，供其他工具消费；
- 验证所有 token 是否都被语法树吸收（`--verifytree`）。

用法：

```bash
verible-verilog-syntax [options] <file...>
```

常用参数：

| 参数 | 作用 |
| --- | --- |
| `--printtokens` | 打印过滤后的 token |
| `--printrawtokens` | 打印全部 token（含空白、注释） |
| `--printtree` | 打印语法树 |
| `--verifytree` | 校验所有 token 都进入语法树 |
| `--export_json` | 以 JSON 输出，便于其他程序处理 |
| `--error_limit=N` | 限制错误数量，0 表示不限制 |
| `--lang=auto/sv/lib` | 选择解析语言（SystemVerilog / library map） |

示例（已在本机验证）：

```bash
$ ./verible/verible-verilog-syntax --printtree verible-testdata/lint/signal_name_style.sv
Parse Tree:
Node @0 (tag: kDescriptionList) {
  Node @0 (tag: kModuleDeclaration) {
    Node @0 (tag: kModuleHeader) {
      Leaf @0 (#"module" @8-14: "module")
      ...
```

退出码：语法正确为 `0`，存在词法/语法错误为 `1`。

> 提示：其他 Verible 工具报错时，先用本工具确认是否真的是语法问题。官方也建议把 `verible-verilog-syntax` 作为排障起点。

---

### 2.2 verible-verilog-lint：风格 Linter（本项目重点）

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/lint>
规则列表：`verible-verilog-lint --help_rules=all`，或在线文档 <https://chipsalliance.github.io/verible/verilog_lint.html>

用途：按规则检查代码中的风格问题，规则覆盖命名、文件组织、结构写法、位宽顺序、格式等。每条规则通常对应风格指南中的一个章节。

工作方式与限制（官方 README 说明）：

- 每次只分析**单个、未预处理**的文件；
- 因为读的是原始文本，所以能检查注释，也能检查**未展开的宏调用**；
- 不理解预处理条件分支（`ifdef / `else 等）；
- 不做跨文件语义分析（例如端口连接性）；
- 适合“语法树 / token 模式”能表达的规则，不替代仿真、综合或 Lint 以外的语义检查。

用法：

```bash
verible-verilog-lint [options] <file> [<file>...]
```

规则选择相关参数：

| 参数 | 作用 |
| --- | --- |
| `--ruleset=default\|all\|none` | 基础规则集。`default` 是默认规则；`none` 表示只使用显式启用的规则 |
| `--rules=+rule,-rule,...` | 命令行启停规则，可带参数，例如 `--rules="+line-length=length:80,-no-tabs"` |
| `--rules_config=FILE` | 从配置文件读取规则 |
| `--rules_config_search` | 从被检查文件所在目录向上查找 `.rules.verible_lint`（默认 `false`） |
| `--waiver_files=FILE,...` | 外部豁免文件 |
| `--autofix=MODE` | 自动修复：`no`（默认）、`patch`、`patch-interactive`、`inplace`、`inplace-interactive`、`generate-waiver` |
| `--lint_fatal` / `--parse_fatal` | 有违规 / 语法错误时是否返回非零退出码（默认都为 `true`） |
| `--help_rules=all` | 打印所有规则的说明和参数 |

诊断输出格式为：

```text
FILE:LINE:COL: message [Style: <风格指南锚点>] [rule-name]
```

例如：

```text
verible-testdata/lint/signal_name_style.sv:2:36-47: Signal name does not match the naming convention defined by regex pattern: [a-z_0-9]+ [Style: signal-conventions] [signal-name-style]
verible-testdata/lint/enum_name_style.sv:4:3-11: Enum type name does not match the naming convention defined by regex pattern: [a-z_0-9]+(_t|_e) [Style: enumerations] [enum-name-style]
```

退出码（实测）：

| 退出码 | 含义 |
| --- | --- |
| `0` | 没有违规，也没有语法错误 |
| `1` | 发现 lint 违规或语法错误 |

#### 自动修复

```bash
# 生成 unified diff，先人工审阅
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint --autofix=patch foo.sv

# 直接原地修改（谨慎使用，建议先提交或备份）
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint --autofix=inplace foo.sv

# 为违规生成 waiver 文件
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint --autofix=generate-waiver \
    --autofix_output_file=waivers.vlt foo.sv
```

实测 `--autofix=patch` 会按文件名修改 `module-filename` 相关的模块名。例如把模块改成文件名主干，**这类修复必须人工确认**，不要盲目批量应用。

#### 行内豁免

```systemverilog
// 豁免下一行
// verilog_lint: waive signal-name-style
logic FooBar;

// 豁免本行
logic FooBar;  // verilog_lint: waive signal-name-style

// 豁免一段范围
// verilog_lint: waive-start signal-name-style
logic FooBar;
logic BazQux;
// verilog_lint: waive-stop signal-name-style
```

Google 指南允许在“确有必要”时偏离规范，但要求用注释说明理由，并配合 lint 豁免。

---

### 2.3 verible-verilog-format：格式化器

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/formatter>

用途：按统一风格重新排版 SystemVerilog。默认值已经接近 Google 规范：每级缩进 2 空格、行宽 100 字符。

常用参数：

| 参数 | 作用 |
| --- | --- |
| `--inplace` | 原地覆盖文件 |
| `--verify` | 只检查；需要格式化时返回 `1`，无需改动返回 `0` |
| `--lines=1-4,8` | 只格式化指定行（增量格式化） |
| `--column_limit=100` | 行宽上限，默认 100 |
| `--indentation_spaces=2` | 每级缩进空格数，默认 2 |
| `--stdin_name=NAME` | 从 stdin 读取时指定用于诊断的文件名 |
| `--verify_convergence` | 校验“格式化结果再格式化不再变化”，默认开启 |

示例（已在本机验证）：

```bash
$ printf 'module m(input logic a,output logic b);\nassign b=a;\nendmodule\n' > /tmp/unfmt.sv
$ ./verible/verible-verilog-format /tmp/unfmt.sv
module m (
    input  logic a,
    output logic b
);
  assign b = a;
endmodule

$ ./verible/verible-verilog-format --verify /tmp/unfmt.sv
/tmp/unfmt.sv: Needs formatting.
# 退出码 1
```

#### Google 风格 formatter 配置

本目录提供两个 flagfile：

- [.verible-format.flags](./.verible-format.flags)：语言服务器也支持的全部风格选项；
- [.verible-format-cli.flags](./.verible-format-cli.flags)：仅 CLI/CI 使用（`max_search_states`、`failsafe_success`、`verify_convergence`），因为 `verible-verilog-ls` 不识别这些 flag。

CLI 使用时把两个文件一起传入。Google 指南相关的风格选项如下：

| 选项 | 值 | 对应 Google 要求 |
| --- | --- | --- |
| `--column_limit` | `100` | 行宽 100 |
| `--indentation_spaces` | `2` | 每级缩进 2 空格 |
| `--wrap_spaces` | `4` | 续行缩进 4 空格 |
| `--line_terminator` | `LF` | POSIX 行结尾 |
| `--wrap_end_else_clauses` | `false` | `end else begin` 保持同一行 |
| `--module_net_variable_alignment` | `align` | 表格化对齐 |
| `--port_declarations_alignment` | `align` | 端口声明对齐 |
| `--parameter_declaration_alignment` | `align` | 参数声明对齐 |
| `--formal_parameters_alignment` | `align` | 模块头参数对齐 |
| `--named_port_alignment` | `align` | 实例化命名端口对齐 |
| `--named_parameter_alignment` | `align` | 实例化命名参数对齐 |
| `--struct_union_members_alignment` | `align` | struct/union 成员对齐 |
| `--class_member_variable_alignment` | `align` | class 成员对齐 |
| `--assignment_statement_alignment` | `align` | 连续赋值对齐 |
| `--case_items_alignment` | `align` | case 项对齐 |
| `--try_wrap_long_lines` | `true` | 尽量把超长行折到 100 列 |
| `--failsafe_success`（CLI） | `false` | 格式化失败时返回非零，便于 CI |

用法：

```bash
# 预览
./verible/verible-verilog-format --flagfile=.verible-format.flags,.verible-format-cli.flags foo.sv

# 原地格式化
./verible/verible-verilog-format --flagfile=.verible-format.flags,.verible-format-cli.flags --inplace foo.sv

# CI 检查（需要格式化时返回 1）
./verible/verible-verilog-format --flagfile=.verible-format.flags,.verible-format-cli.flags --verify foo.sv
```

注意：

- 格式化只解决“排版”，不解决命名、结构等规范问题，二者要配合 lint 使用；
- 格式化器不会读取 `.rules.verible_lint`；风格选项通过 `.verible-format.flags`（+ CLI 专用的 `.verible-format-cli.flags`）传入；
- 建议先在版本控制中提交，再用 `--inplace`，便于审阅差异。

---

### 2.4 verible-verilog-ls：语言服务器（LSP）

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/ls>

用途：给编辑器和 IDE 提供 SystemVerilog 智能功能。官方 README 列出的能力包括：

- 发布语法错误和 lint 诊断；
- 为 lint 规则提供自动修复 code action；
- 生成文件符号大纲（outline）；
- 格式化；
- 高亮当前符号；
- 跨文件的“转到定义 / 查找引用”（需要 `verible.filelist`）；
- hover 信息仍为实验特性，需要 `--lsp_enable_hover`；
- 重命名重构尚未实现。

使用方式：由编辑器以 stdio 方式启动，**不要直接在终端前台运行**（看起来会“卡住”）。

常用启动参数：

```bash
./verible/verible-verilog-ls \
    --rules_config=.rules.verible_lint \
    --file_list_path=verible.filelist
```

也可以使用 `--rules_config_search`，让服务器从当前文件向上查找 `.rules.verible_lint`；或使用 `--ruleset=none --rules=...` 直接指定规则。

> 注意：语言服务器默认以 `--ruleset=default` 启动。上面的 `--rules_config` 是在默认规则集之上叠加本项目规则；如果只想使用 `.rules.verible_lint` 中的规则，需要同时加 `--ruleset=none`。

#### 项目范围符号索引：verible.filelist

在项目根目录创建 `verible.filelist`，每行一个文件路径（相对文件列表本身或绝对路径）：

```bash
find . -type f \( -name '*.sv' -o -name '*.svh' -o -name '*.v' \) | sort > verible.filelist
```

有了它，语言服务器才能跨文件解析符号定义与引用。

#### VS Code 配置

本目录已经提供工作区级配置 [.vscode/settings.json](./.vscode/settings.json) 和扩展推荐 [.vscode/extensions.json](./.vscode/extensions.json)。

配置步骤：

1. **安装扩展**：在扩展市场搜索 `Verible`，选择发布者 `CHIPSAlliance`（扩展 ID：`CHIPSAlliance.verible`）。
2. **用 VS Code 打开本项目根目录**，工作区设置才会生效。
3. **指定语言服务器路径**：官方扩展在 Linux/Windows 上会自动下载可执行文件，macOS 需要手动指定。`verible.path` 必须指向 `verible-verilog-ls` 可执行文件本身，而不是目录。
4. **配置参数**：`verible.arguments` 是一个字符串数组，每个元素一个参数。
5. **重新加载窗口**：命令面板执行 `Developer: Reload Window`，然后打开任意 `.sv` 文件。

完整配置示例（也就是本目录 `.vscode/settings.json` 的内容）：

```jsonc
{
  "verible.path": "/Users/katsu/Nutstore Files/Nutstore/workbench/verilog-naming-convention/verible/verible-verilog-ls",
  "verible.arguments": [
    "--ruleset=none",
    "--rules_config=/Users/katsu/Nutstore Files/Nutstore/workbench/verilog-naming-convention/.rules.verible_lint",
    "--flagfile=/Users/katsu/Nutstore Files/Nutstore/workbench/verilog-naming-convention/.verible-format.flags"
    // 有真实 RTL 工程后再加：
    // "--file_list_path=/Users/katsu/Nutstore Files/Nutstore/workbench/verilog-naming-convention/verible.filelist"
    // 实验性 hover，按需开启：
    // "--lsp_enable_hover"
  ],

  "files.associations": {
    "*.svh": "systemverilog",
    "*.vh": "systemverilog"
  },

  "[systemverilog]": {
    "editor.tabSize": 2,
    "editor.insertSpaces": true,
    "editor.rulers": [100],
    "editor.defaultFormatter": "CHIPSAlliance.verible",
    "editor.formatOnSave": false
  },
  "[verilog]": {
    "editor.tabSize": 2,
    "editor.insertSpaces": true,
    "editor.rulers": [100],
    "editor.defaultFormatter": "CHIPSAlliance.verible",
    "editor.formatOnSave": false
  }
}
```

关键设置说明：

| 设置 | 说明 |
| --- | --- |
| `verible.path` | `verible-verilog-ls` 的绝对路径；路径含空格也没关系，直接写完整路径 |
| `verible.arguments` | 每个数组元素对应一个命令行参数，不要写成一整行字符串 |
| `--ruleset=none` | 语言服务器默认是 `default` 规则集；加上它才只启用 `.rules.verible_lint` 中的规则 |
| `--rules_config=...` | 指向本项目的 lint 规则文件（54 条 Google 规则） |
| `--flagfile=...` | 指向 LS 兼容的 formatter 风格配置，保持编辑器/CLI 排版一致 |
| `--file_list_path=...` | 指向 `verible.filelist`，启用跨文件定义/引用 |
| `editor.defaultFormatter` | 使用 `CHIPSAlliance.verible` 提供的格式化 |
| `editor.formatOnSave` | 示例文件含故意超长的 BAD 行，默认关闭；正式工程可改为 `true` |

验证方法：

```bash
# 先确认二进制能独立运行
./verible/verible-verilog-ls --version
```

打开 [examples/google_style_examples.sv](./examples/google_style_examples.sv)，Problems 面板应出现 21 条 `BAD` 示例对应的诊断。若没有诊断：

- 查看 `Output` 面板中的 `Verible` 通道，确认语言服务器是否成功启动；
- 确认 `.vscode/settings.json` 中的路径是绝对路径且文件有可执行权限；
- 确认扩展已启用，并且工作区根目录就是本项目目录；
- 在命令面板执行 `Developer: Reload Window` 后再试。

---

### 2.5 verible-verilog-diff：词法差异比较

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/diff>

用途：比较两个 SystemVerilog 文件，报告**第一处词法差异**。它同时会递归比较宏定义体和宏调用参数。

模式：

| 模式 | 含义 | 典型用途 |
| --- | --- | --- |
| `--mode=format`（默认） | 忽略空白，比较 token 文本 | 验证格式化器没有改变语义 |
| `--mode=obfuscate` | 保留空白，只比较 token 文本长度 | 验证脱敏输出与原文结构一致 |

退出码：

| 退出码 | 含义 |
| --- | --- |
| `0` | 两个文件等价 |
| `1` | 文件不同，或存在词法错误 |
| `2` | 读取文件失败 |

示例：

```bash
# 验证格式化前后 token 序列一致
./verible/verible-verilog-format foo.sv > foo.formatted.sv
./verible/verible-verilog-diff foo.sv foo.formatted.sv
# Inputs match.

# 验证脱敏输出
./verible/verible-verilog-obfuscate < foo.sv > foo.obf.sv
./verible/verible-verilog-diff --mode=obfuscate foo.sv foo.obf.sv
```

---

### 2.6 verible-verilog-obfuscate：源码脱敏

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/obfuscator>

用途：在向 EDA 工具厂商提交测试用例等场景下，替换标识符名称，同时保持：

- 标识符长度不变；
- 所有空白和文件大小不变；
- 诊断位置（行、列）与原始文件对应。

输入输出都走标准流：

```bash
verible-verilog-obfuscate [options] < original > output
```

常用参数：

| 参数 | 作用 |
| --- | --- |
| `--save_map=FILE` | 保存替换字典 |
| `--load_map=FILE` | 加载已有字典 |
| `--decode` | 配合 `--load_map` 反向还原 |
| `--preserve_interface` | 保留模块名、端口名、参数名 |
| `--preserve_builtin_functions` | 保留 `sin()`、`ceil()` 等内建函数名（默认 `true`） |

示例（已在本机验证）：

```bash
$ printf 'module leaf;\nendmodule\n' > /tmp/leaf.sv
$ ./verible/verible-verilog-obfuscate < /tmp/leaf.sv
module iOU7;
endmodule

$ ./verible/verible-verilog-obfuscate --save_map=/tmp/map.txt < /tmp/leaf.sv > /tmp/leaf.obf.sv
$ ./verible/verible-verilog-obfuscate --load_map=/tmp/map.txt --decode < /tmp/leaf.obf.sv
module leaf;
endmodule
```

---

### 2.7 verible-verilog-preprocessor：预处理工具集

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/preprocessor>

它不是一个完整的 Verilog 预处理器，而是若干预处理相关子命令：

| 子命令 | 作用 |
| --- | --- |
| `preprocess` | 展开宏、处理 include、过滤条件分支 |
| `strip-comments` | 删除注释，用空格/指定字符替换以保持字节偏移 |
| `generate-variants` | 枚举 `ifdef` 条件的所有组合 |

#### preprocess

```bash
verible-verilog-preprocessor preprocess [define/include 参数] file [file...]
```

- 每个文件独立预处理，不把多个文件当作一个编译单元；
- 支持命令行 `+define+NAME=VALUE` 和 `+incdir+DIR`；
- 输出到 stdout。

> 实测注意：当前版本的 `preprocess` 输出是**按 token 直接拼接**的，会丢失原始空白（源码中留有 TODO）。因此它适合检查宏/条件分支的展开结果，不建议直接把输出当作可编译源文件。`+incdir+` 的 include 解析在当前快照中也有边界问题，复杂工程建议先用小样例验证。

#### strip-comments

```bash
verible-verilog-preprocessor strip-comments file [replacement-char]
```

- 注释会被替换为等量空格（或指定字符），保留字节偏移和行号；
- 也处理宏定义体和宏调用参数中的注释；
- 适合在脱敏前清除敏感注释。

#### generate-variants

```bash
verible-verilog-preprocessor generate-variants file [--limit_variants=N]
```

- 枚举 `ifdef` 条件的所有变体，默认最多 20 个；
- 当前输出同样是 token 级别的（每行一个 token），尚未重建完整源码。

---

### 2.8 verible-verilog-project：项目级分析

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/project>

用途：基于“文件列表 + 项目配置”对多文件工程做分析。

```bash
verible-verilog-project COMMAND [options...]

available commands:
  file-deps
  symbol-table-defs
  symbol-table-refs
```

公共参数：

| 参数 | 作用 |
| --- | --- |
| `--file_list_path=FILE` | 文件列表，每行一个文件；应按定义依赖排序 |
| `--file_list_root=DIR` | 文件列表中相对路径的根目录，默认当前目录 |
| `--include_dir_paths=A,B` | include 搜索目录，按顺序查找，先找到的优先 |

子命令：

- `file-deps`：打印文件之间的依赖关系；
- `symbol-table-defs`：构建全项目符号表，打印定义；
- `symbol-table-refs`：在定义基础上解析引用并打印。

示例（已在本机验证）：

```bash
$ cat verible.filelist
parent.sv
leaf.sv

$ ./verible/verible-verilog-project file-deps \
      --file_list_path=verible.filelist --file_list_root=/path/to/rtl
"parent.sv" depends on "leaf.sv" for symbols { leaf }
```

---

### 2.9 verible-verilog-kythe-extractor：生成 Kythe 索引 facts

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/kythe>

用途：从一组 SystemVerilog 文件中提取 [Kythe](https://kythe.io) 格式的索引数据，可用于定义跳转、交叉引用、补全等代码浏览能力。

```bash
verible-verilog-kythe-extractor [options] --file_list_path FILE
```

常用参数：

| 参数 | 作用 |
| --- | --- |
| `--file_list_path=FILE` | 顶层 translation unit 文件列表 |
| `--file_list_root=DIR` | 列表相对路径的根目录 |
| `--include_dir_paths=A,B` | include 搜索目录 |
| `--print_kythe_facts=json\|proto` | facts 输出格式，默认 `json` |
| `--printextraction` | 打印中间层抽取树，便于调试 |
| `--output_path=FILE` | 输出文件；为空或 `-` 时写 stdout |

示例（已在本机验证，输出为 JSON 行）：

```bash
$ ./verible/verible-verilog-kythe-extractor \
      --file_list_path=files.f --output_path=facts.json
$ head -c 120 facts.json
{"source": {  "signature": "",  "path": "...",  "language": "",  "root": "",  "corpus": ""},"fact_name": "/kythe/node/kind"
```

> 注意：文件列表中的路径解析方式在不同工具间不完全一致。建议统一使用**绝对路径**，避免相对路径歧义。

---

### 2.10 verible-verilog-kythe-kzip-writer：生成 Kythe KZip

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/kythe>

用途：把源文件、文件列表和编译单元信息打包成 [Kythe KZip](https://kythe.io/docs/kythe-kzip.html) 归档，供 Kythe 索引流水线使用。

```bash
verible-verilog-kythe-kzip-writer [options] --filelist_path FILE --output_path FILE
```

常用参数：

| 参数 | 作用 |
| --- | --- |
| `--filelist_path=FILE` | 文件列表（按定义依赖排序） |
| `--output_path=FILE` | 输出的 `.kzip` 路径（必填） |
| `--corpus=NAME` | 语料/项目名，默认空 |
| `--code_revision=REV` | 代码版本（如 git commit） |

示例（已在本机验证）：

```bash
$ ./verible/verible-verilog-kythe-kzip-writer \
      --filelist_path=files_abs.f --output_path=out.kzip \
      --corpus=demo --code_revision=HEAD

$ unzip -l out.kzip
...
root/files/<sha256>
root/pbunits/<sha256>
```

> 实测：`kythe-kzip-writer` 把文件列表中的相对路径按**文件列表所在目录**解析。若列表放在 `/tmp`、源文件在项目目录，请写绝对路径，或把列表放在项目根目录。

---

### 2.11 verible-patch-tool：补丁与改动行工具

官方文档：<https://github.com/chipsalliance/verible/tree/master/verible/common/tools>

用途：处理 unified diff，常用于“只对改动行做格式化/lint”的增量工作流。

```bash
verible-patch-tool help
available commands:
  help
  changed-lines
  apply-pick
```

#### changed-lines

从 unified diff 计算每个文件新增/修改的行号范围：

```bash
verible-patch-tool changed-lines patchfile
```

输出格式为 `filename [line-ranges]`，行号范围可直接传给支持 `--lines` 的工具（如格式化器）。

实测：

```bash
$ cat demo.patch
--- a/foo.sv
+++ b/foo.sv
@@ -1,3 +1,4 @@
 line1
-old
+new
+extra
 line3

$ ./verible/verible-patch-tool changed-lines demo.patch
b/foo.sv 2-3
```

> `git diff` 默认带 `a/`、`b/` 前缀，文件名会保留前缀。若只需要行号，可用 `cut -d' ' -f2`；若需要干净文件名，可对 git 使用 `--no-prefix`。

典型用法：只格式化本次改动行：

```bash
git diff -u | ./verible/verible-patch-tool changed-lines - | cut -d' ' -f2
# 将得到的范围传给格式化器
./verible/verible-verilog-format --lines=2-3 foo.sv
```

#### apply-pick

```bash
verible-patch-tool apply-pick patchfile
```

按用户对每个 hunk 的选择，**原地**修改文件。适合人工筛选格式化/修复结果。

官方还提供了封装脚本 `verible-transform-interactive.sh`，用于“运行一个变换命令，然后逐个 hunk 询问是否应用”，可参考其 `--per-file-transform-flags` 用法。

---

## 3. Lint 机制深入

### 3.1 规则集与优先级

- `--ruleset=default`：Verible 默认规则集（多数通用规则默认开启）；
- `--ruleset=all`：开启全部规则；
- `--ruleset=none`：全部关闭，只使用 `--rules` / `--rules_config` 显式指定的规则。

命令行 `--rules` 和配置文件 `--rules_config` 会在此基础上增删规则：

```bash
# 在默认规则集上再开启命名规则，并把行宽改为 80
verible-verilog-lint --rules="+signal-name-style,+line-length=length:80,-no-tabs" foo.sv
```

> 为保证结果可复现，本项目建议始终使用 `--ruleset=none --rules_config=.rules.verible_lint`。

### 3.2 配置文件语法

`.rules.verible_lint` 是纯文本文件：

- 一行一条规则；
- `#` 之后为注释；
- 规则名前加 `+` 表示启用，加 `-` 表示禁用；不加前缀等同于 `+`；
- 规则参数写在 `=` 之后，多个参数用 `;` 分隔，格式为 `参数名:参数值`。

示例：

```text
signal-name-style=style_regex:[a-z_0-9]+
parameter-name-style=parameter_style:CamelCase;localparam_style:CamelCase
-no-tabs
```

命令行里的 `--rules` 则是逗号分隔的同一套语法。

### 3.3 命名规则的正则约定

Verible 使用 [RE2](https://github.com/google/re2/wiki/syntax) 正则。命名类规则的常用写法：

| 命名风格 | 正则 |
| --- | --- |
| `lower_snake_case` | `[a-z_0-9]+` |
| `UPPER_SNAKE_CASE` | `[A-Z_0-9]+` |
| `camelCase` | `([a-z0-9]+[A-Z0-9]*)+` |
| `PascalCase` / `UpperCamelCase` | `([A-Z0-9]+[a-z0-9]*)+` |
| 允许数值分组（Google） | `([A-Z][a-z0-9]*)+(_[0-9]+)*` |

参数类命名规则（如 `parameter-name-style`）还支持直接用 `CamelCase`、`ALL_CAPS` 这类关键字，多个风格用 `|` 连接。

### 3.4 自动修复的边界

- 只有部分规则实现 autofix；
- `module-filename` 一类修复会改模块名，必须人工审阅；
- `--autofix=inplace` 会直接改文件，建议先提交；
- 可用 `--autofix=generate-waiver` 生成豁免，而不是修改代码。

### 3.5 Lint 的边界

以下问题 **不应** 指望 lint 解决：

- 宏条件分支内部的语义；
- 跨文件端口连接、位宽匹配；
- 需要 elaborate 后才能确定的问题；
- 需要访问编译单元之外信息的规则。

这些应交给仿真、综合、lint/CDC 工具或项目级分析工具。

---

## 4. 依据 Google 规范构建的完整规则集

### 4.1 Google 命名约定摘要

来自 [Google Verilog Style Guide · 命名概览](https://google.github.io/styleguide/verilogguide.html#naming-overview)：

| 构造 | Google 要求风格 |
| --- | --- |
| `` `define `` 宏 | `ALL_CAPS` |
| 参数化模块/类/接口的可调参数 | `UpperCamelCase` |
| 常量（`parameter` / `localparam`） | `UpperCamelCase` |
| 类型 `parameter` | `lower_snake_case_t` |
| `struct` / `union` 类型 | `lower_snake_case_t` |
| 约束 | `lower_snake_case_c` |
| 接口声明 | `lower_snake_case_if` |
| 枚举类型 | `lower_snake_case_t` 或 `lower_snake_case_e` |
| 枚举值 | `kUpperCamelCase` |
| 芯片主 IO | `UPPER_SNAKE_CASE` 或 `lower_snake_case` |
| 其他（module、package、instance、信号、label、函数、任务、变量等） | `lower_snake_case` |

补充要求：

- `UpperCamelCase` 标识符允许用下划线分隔数值，例如 `IndexedThing_5_12`；
- 信号名不得以“下划线 + 数字”结尾（如 `foo_1`）；
- 低电平有效信号使用 `_n` 后缀；差分对使用 `_p` / `_n`；
- 寄存器 D 输入使用 `_next`，加载使能使用 `_le`，延迟信号使用 `_d` / `_d2` …；
- 同一信号在层次结构中保持同名。

### 4.2 覆盖率与完整规则集概览

按 Google 指南中 **122 个带 `Summary` 的规范条目**统计（4 条为背景/术语/模板/概述，不计入可检查项）：

| 状态 | 数量 | 占可检查项（118） |
| --- | ---: | ---: |
| 完全自动 | 34 | 28.8% |
| 部分自动 | 16 | 13.6% |
| 仅人工评审 | 68 | 57.6% |
| **至少部分自动** | **50** | **42.4%** |

分章看，自动化程度差异很大：

| 章节 | 至少部分自动 | 说明 |
| --- | ---: | --- |
| 美观与格式 | 88% | formatter + 基础格式 lint 覆盖最好 |
| 模块与包 | 50% | 文件名、实例化、generate 可查；包依赖、instance 命名需人工 |
| 端口/信号/常量 | 45% | 信号名、常量、类型可查；后缀语义、魔法数字需人工 |
| 时序/组合逻辑 | 42% | always_comb/ff、case 可查；锁存器、FSM、延迟需人工 |
| UVM | 43% | 宏分号、create 命名可查；phase/构造函数需人工 |
| 函数与任务 | 33% | lifetime、参数类型可查；返回类型、方向一致性需人工 |
| 命名约定 | 18% | 只有部分标识符有规则；后缀、层次一致性、instance/函数/类名需人工 |
| 预处理与 pragma | 9% | 只有宏名可查；include/ifdef/pragma 需人工 |
| 设计约定 | 0% | CDC、flow control、顶层实现等本质上是设计评审项 |

完整逐条分析（122 条明细、68 条仅人工项、补充要求、补齐建议）见 [tests/google_style/GAP_ANALYSIS.md](./tests/google_style/GAP_ANALYSIS.md)。

**示例语料**：84 条 M/P 条目已经在 [tests/google_guide/](./tests/google_guide/) 中提供正反例（SystemVerilog 与 Verilog-2001；18 条 Verilog-2001 无法表达，标为 N/A）。有示例不等于可自动检查，自动覆盖率数字不变。

[.rules.verible_lint](./.rules.verible_lint) 现在覆盖 **54 条** Google 指南可映射的 lint 规则，分为 11 类：

| 类别 | 规则数 | 主要 Google 章节 |
| --- | --- | --- |
| 文件与设计元素 | 3 | file-names |
| 命名 | 10 | naming-overview, signal-conventions, defines, interface, enumerations, constraints, binary-parameters, uvm-naming |
| 类型与常量 | 4 | enumerations, structs-unions, constants, constant-data-type, parametrized-objects |
| 模块与实例化 | 3 | module-instantiation |
| generate 结构 | 6 | generate-constructs, generate-statements, floating-begin-end-blocks |
| 逻辑与 case | 4 | combinational-logic, sequential-logic, case-statements |
| 函数与任务 | 3 | function-task-explicit-lifetime, function-task-argument-types |
| 位宽与数值 | 6 | packed-ordering, unpacked-ordering, positive-array-bounds, number-literals, number-formatting |
| 括号/转换/系统函数 | 4 | parentheses, void-casts, forbidden-system-functions, plusarg-value-assignment |
| 宏与 UVM | 3 | defines, uvm-logging, uvm-macro-semicolon-convention |
| 基础格式与结构 | 8 | line-length, tabs, trailing-spaces, posix-file-endings, redundant-semicolons, line-continuation, label-spacing |

每条规则对应的 Google 章节、bad 夹具和预期诊断数见 [tests/google_style/COVERAGE.md](./tests/google_style/COVERAGE.md)。

### 4.3 `.rules.verible_lint` 分段说明

- **文件与设计元素**：`module-filename`、`package-filename`、`one-module-per-file`。
- **命名**：信号、参数/常量、类型参数、枚举、struct/union、interface、宏、约束、UVM create、正向参数命名。
- **类型与常量**：typedef、显式存储类型、参数声明位置；包内 `parameter` 通过 `proper-parameter-declaration=package_allow_parameter:true` 允许。
- **模块与实例化**：禁止 `defparam`，多参数/多端口实例化必须使用命名连接。
- **generate 结构**：label 必填、`gen_` 前缀、禁止旧式 generate region / 独立 genvar / 悬空 begin-end。
- **逻辑与 case**：`always_comb`、组合逻辑禁止非阻塞赋值、时序逻辑禁止阻塞赋值、case 必须有 default。
- **函数与任务**：显式 lifetime、显式参数类型。
- **位宽与数值**：packed/unpacked 顺序、负数组维度、数值字面量截断、二进制补零、格式化字符串基数前缀。
- **括号/转换/系统函数**：括号建议、`void'()`、禁用系统函数、plusargs 赋值。
- **宏与 UVM**：字符串拼接、`uvm_warning`、UVM 宏分号。
- **基础格式与结构**：行宽、tab、行尾空格、POSIX 结尾、连续空语句、行续接、label 匹配、可疑分号。

### 4.4 刻意未启用的规则

| 规则 | 为什么不用 |
| --- | --- |
| `port-name-suffix` | 要求输入端口 `_i`、输出端口 `_o`（低 RISC / 其他风格）。Google 只要求 `lower_snake_case` 和层次一致性，不要求方向后缀 |
| `dff-name-style` | 默认要求寄存器输出 `_q`、输入 `_next/_n/_d`；Google 的寄存器示例直接使用 `foo` / `foo_next`，不要求 `_q` |
| `banned-declared-name-patterns` | 当前实现只硬编码拦截 `ILLEGALNAME`，没有可配置的通用禁用模式 |
| `explicit-begin` | Google 允许单行语句省略 `begin/end`，该规则会对单行 `always_ff` / `if` 误报 |
| `instance-shadowing` | 不是 Google 指南要求 |
| `endif-comment` | Google 示例使用 `` `endif // MACRO ``，但未把它列为强制规则；如团队采用该约定，可在配置文件末尾取消注释 |
| `disable-statement` | Google 指南没有对应章节，规则来自其他风格指南 |

### 4.5 与 Verible 默认规则的差异

- Verible 的 `parameter-name-style` 默认允许 `CamelCase|ALL_CAPS`；本配置收紧为 `CamelCase`，因为 Google 明确要求常量使用 `UpperCamelCase`，`ALL_CAPS` 只用于宏。若项目已有大量 `ALL_CAPS` 常量，可改回 `parameter_style:CamelCase|ALL_CAPS`。
- `signal-name-style` 默认关闭；本配置显式启用。
- `enum-name-style`、`struct-union-name-style` 等默认已开启，本配置只调整正则参数。

### 4.6 芯片主 IO 的例外

Google 允许芯片主 IO 使用 `UPPER_SNAKE_CASE` 或 `lower_snake_case`，而 `signal-name-style=[a-z_0-9]+` 只接受后者。

如果你的顶层模块使用全大写端口名，可以：

1. 在顶层文件使用行内豁免：
   ```systemverilog
   // verilog_lint: waive-start signal-name-style
   module chip_top (
       input logic CLK,
       input logic RST_N
   );
   // verilog_lint: waive-stop signal-name-style
   ```
2. 或把规则正则改为同时接受两种风格：
   ```text
   signal-name-style=style_regex:[a-z_0-9]+|[A-Z_0-9]+
   ```
   代价是内部信号也会接受全大写命名，需要团队自行权衡。

---

## 5. 测试数据与验证

### 5.1 下载来源

测试数据来自 Verible 官方仓库的 lint 测试目录：

<https://github.com/chipsalliance/verible/tree/master/verible/verilog/tools/lint/testdata>

下载位置：[verible-testdata/lint/](./verible-testdata/lint/)，共 **73** 个 `.sv` 文件。

这些文件是**测试夹具**，故意包含不合规写法（错误命名、缺少 label、行超长等），因此 lint 报错是预期行为，不代表文件损坏。

### 5.2 下载方法（可重复）

```bash
cd "/Users/katsu/Nutstore Files/Nutstore/workbench/verilog-naming-convention"
mkdir -p verible-testdata/lint
cd verible-testdata/lint

curl -sS -L \
  "https://api.github.com/repos/chipsalliance/verible/contents/verible/verilog/tools/lint/testdata?per_page=100" \
  | python3 -c 'import json,sys; [print(d["download_url"]) for d in json.load(sys.stdin) if d["type"]=="file"]' \
  | while read -r url; do
      curl -sS -L -O "$url"
    done
```

### 5.3 运行与结果

```bash
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint verible-testdata/lint/*.sv
```

本机实测结果：

- **35 条诊断**，覆盖 **34 个文件**；
- 触发 **25 条不同规则**；
- 另有 `bad-id-lex.sv` 的词法错误（该文件本身用于测试非法标识符）。

部分输出：

```text
verible-testdata/lint/constraint_name_style.sv:4:14-18: Constraint names must obey the following regex: ([a-z0-9]+_)+c [Style: constraints] [constraint-name-style]
verible-testdata/lint/enum_name_style.sv:4:3-11: Enum type name does not match the naming convention defined by regex pattern: [a-z_0-9]+(_t|_e) [Style: enumerations] [enum-name-style]
verible-testdata/lint/generate_label_prefix.sv:4:35-47: Generate block label does not match the naming convention defined by regex pattern: gen_.* [Style: generate-constructs] [generate-label-prefix]
verible-testdata/lint/interface_type_name_style.sv:2:11-16: Interface name does not match the naming convention defined by regex pattern: [a-z_0-9]+(_if) [Style: interface-conventions] [interface-name-style]
verible-testdata/lint/macro_name_style.sv:2:9-11: Macro name does not match the naming convention defined by regex pattern: [A-Z_0-9]+ [Style: defines] [macro-name-style]
verible-testdata/lint/parameter_name_style.sv:2:15-25: Parameter name does not match the naming convention defined by regex pattern: ... [Style: constants] [parameter-name-style]
verible-testdata/lint/signal_name_style.sv:2:36-47: Signal name does not match the naming convention defined by regex pattern: [a-z_0-9]+ [Style: signal-conventions] [signal-name-style]
```

### 5.4 正例验证

为避免“规则只报错、不认正确写法”，另用一份符合 Google 规范的示例做了回归：

```systemverilog
// demo_pkg.sv
package demo_pkg;

  typedef enum logic [1:0] {
    kIdle,
    kRun
  } state_t;

  typedef struct packed {
    logic [7:0] data;
    logic       valid;
  } payload_t;

  parameter int Width = 8;
  localparam int Depth = 4;

  typedef logic [Width-1:0] word_t;

endpackage
```

```systemverilog
// demo_if.sv
interface demo_if;
  logic       valid;
  logic       ready;
  logic [7:0] data;

  modport source(output valid, data, input ready);
  modport sink(input valid, data, output ready);
endinterface
```

```systemverilog
// demo_top.sv
module demo_top (
    input  logic       clk,
    input  logic       rst,
    input  logic [7:0] data_i,
    output logic       valid_o
);
  import demo_pkg::*;

  state_t   state;
  payload_t payload;

  always_ff @(posedge clk) begin
    if (rst) begin
      state   <= kIdle;
      valid_o <= 1'b0;
      payload <= '0;
    end else begin
      state   <= kRun;
      valid_o <= 1'b1;
      payload <= '{data: data_i, valid: 1'b1};
    end
  end

  if (Width > 0) begin : gen_check
    assert property (@(posedge clk) valid_o |-> state == kRun);
  end

endmodule
```

```bash
$ ./verible/verible-verilog-lint --ruleset=none \
      --rules_config=.rules.verible_lint demo_pkg.sv demo_if.sv demo_top.sv
# 无输出，退出码 0
```

### 5.5 如何解读结果

- 测试数据里的“错误”是规则的靶子，不是需要修复的工程代码；
- 真正接入项目时，先在小范围文件上运行，观察误报；
- 对 Google 允许的例外（如芯片主 IO 全大写）用 waiver 或调整正则；
- 对团队普遍存在的历史写法，先统一决策，再决定是改代码还是放宽规则。

### 5.6 分层测试：快速导览 + 完整套件

#### 快速导览：单文件正反例

[examples/google_style_examples.sv](./examples/google_style_examples.sv) 在一个文件里集中展示部分 GOOD / BAD 写法，便于快速理解规则：

```bash
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint examples/google_style_examples.sv
./examples/run_examples.sh
# PASS: 预期规则命中数与实际一致（共 21 条诊断）
```

这个文件只用于导览，不是完整覆盖。

#### 完整套件：按 Google 章节拆分

[tests/google_style/](./tests/google_style/) 是完整测试套件：

| 目录 | 内容 |
| --- | --- |
| `lint/good/*.sv` | 每个文件必须 0 诊断 |
| `lint/bad/*.sv` | 故意违规，诊断规则和数量记录在 `lint/expected.tsv` |
| `lint/expected.tsv` | `file<TAB>rule<TAB>count` 清单 |
| `format/good/*.sv` | 已格式化，`--verify` 必须通过 |
| `format/bad/*.sv` | 未格式化输入 |
| `format/expected/*.sv` | 用两个 flagfile 生成的 golden 输出 |
| `run_tests.sh` | 一键运行全部检查 |
| `COVERAGE.md` | 54 条 lint 规则的章节映射、夹具、排除原因，以及 formatter 选项覆盖 |

运行：

```bash
$ ./tests/google_style/run_tests.sh
== lint: rule coverage ==
ok   所有 54 条启用规则都有 bad 夹具
...
PASS: Google Style 测试套件全部通过
```

套件会校验：

- 54 条已启用规则**每条都有 bad 夹具**；
- 16 个 good lint 文件全部 0 诊断；
- 18 个 bad lint 文件的规则计数与 `expected.tsv` 完全一致；
- 10 个 formatter good 文件通过 `--verify`；
- 10 个 formatter bad 文件与 golden 完全一致；
- `--verify` 对未格式化文件返回 1，语法错误时 formatter 返回非零。

`tests/google_style/COVERAGE.md` 还列出了 **7 条排除规则**的原因，以及 Google 指南中**无法由 lint/formatter 自动检查**的条目（如描述性命名、层次一致性、时钟复位命名、后缀顺序、枚举值命名、注释拼写等），这些需要代码评审。

#### 手工/半自动条目语料

[tests/google_guide/](./tests/google_guide/) 为 **84 条 M/P 条目**（68 条仅人工 + 16 条部分自动）提供正反例：

| 项目 | 内容 |
| --- | --- |
| `ITEMS.tsv` | 84 条条目清单（编号、章节、状态、Summary） |
| `MAPPING.tsv` | 条目 → SV/V2001 good/bad 文件 → 预期问题 的追溯表 |
| `sv/<chapter>/{good,bad}.sv` | SystemVerilog 正反例，24 个文件 |
| `v2001/<chapter>/{good,bad}.v` | Verilog-2001 正反例，24 个文件；18 条 SV-only 条目标为 N/A |
| `run_checks.sh` | 语法、章节文件、`G-xxx` 标记、MAPPING 完整性检查 |

运行：

```bash
$ ./tests/google_guide/run_checks.sh
ok   所有示例文件语法正确
ok   每个章节都有 SystemVerilog good/bad 文件
ok   84/84 条 M/P 条目都有示例标记
ok   MAPPING.tsv 覆盖全部 M/P 条目
PASS: Google Guide 示例语料检查通过
```

文件内用 `// G-039 BAD: ...` / `// G-039 GOOD: ...` 标记对应条目；`MAPPING.tsv` 的 `expected_bad` 列写明 BAD 示例应暴露的问题，后续可映射到 SpyGlass 规则或其他审查工具。

> 说明：本目录只提供 Google 指南到代码的语料，不包含任何 SpyGlass 配置或规则。

## 6. 日常工作流建议

### 6.1 本地检查

```bash
# 1) 语法先过关
./verible/verible-verilog-syntax --error_limit=20 rtl/foo.sv

# 2) 风格检查
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint rtl/foo.sv

# 3) 格式化（先预览，再原地）
./verible/verible-verilog-format rtl/foo.sv > /tmp/foo.formatted.sv
diff -u rtl/foo.sv /tmp/foo.formatted.sv
./verible/verible-verilog-format --inplace rtl/foo.sv

# 4) 确认格式化没有改变 token 语义
./verible/verible-verilog-diff rtl/foo.sv /tmp/foo.formatted.sv
```

### 6.2 只处理改动

```bash
# 本次改动涉及的文件
git diff --name-only -- '*.sv' '*.svh'

# 只格式化改动行（先由 patch-tool 求出行号范围）
RANGES=$(git diff -u --no-prefix foo.sv \
  | ./verible/verible-patch-tool changed-lines - | cut -d' ' -f2)
./verible/verible-verilog-format --lines="$RANGES" foo.sv
```

### 6.3 编辑器集成（VS Code）

完整配置说明见 [2.4 语言服务器](#24-verible-verilog-ls语言服务器lsp)。本目录已经提供 [.vscode/settings.json](./.vscode/settings.json)，最小步骤如下：

1. 在扩展市场安装 `CHIPSAlliance.verible`；
2. 用 VS Code 打开本项目根目录（不要只打开单个文件）；
3. 命令面板执行 `Developer: Reload Window`；
4. 打开 [examples/google_style_examples.sv](./examples/google_style_examples.sv)，Problems 面板应出现 21 条诊断；
5. 在终端运行 `./tests/google_style/run_tests.sh`，确认 54 条规则与 10 类 formatter 测试全部通过；
6. 若要把格式化绑定到保存动作，把 `.vscode/settings.json` 中 `editor.formatOnSave` 改为 `true`（测试目录含故意未格式化的文件，建议在本仓库保持 `false`，在真实 RTL 工程中再开启）。

要点：

- `verible-verilog-ls` 由编辑器启动，走 stdio；
- 用 `--rules_config` 或 `--rules_config_search` 指定本项目规则；
- 用 `verible.filelist` 获得跨文件跳转；
- 保存时自动格式化的行为由编辑器/扩展配置，Verible 本身不强制。

### 6.4 CI 集成

```yaml
# GitHub Actions 示例（注意：本目录二进制是 macOS arm64，
# Linux runner 需下载对应平台的 Verible 构建）
- name: Verible lint
  run: |
    ./verible/verible-verilog-lint --ruleset=none \
      --rules_config=.rules.verible_lint $(git ls-files '*.sv' '*.svh')

- name: Verible format check
  run: |
    ./verible/verible-verilog-format --verify $(git ls-files '*.sv' '*.svh')
```

建议：

- lint 和 format 分成两个步骤，便于定位问题；
- 对历史代码先建立基线（记录当前违规数），逐步收敛；
- 对确需保留的例外使用 waiver 文件，而不是全局关闭规则。

### 6.5 格式化器自检

- `--verify_convergence` 默认开启，会检查格式化是否收敛；
- 发现格式化结果不稳定时，先用 `verible-verilog-diff --mode=format` 确认 token 未变；
- 增量格式化（`--lines`）与全文件格式化的结果可能不同，属正常现象。

---

## 7. 覆盖缺口与后续建议

### 7.1 当前规则集的缺口

| Google 要求 | Verible 现状 | 建议 |
| --- | --- | --- |
| module / package 名必须 `lower_snake_case` | `module-filename` / `package-filename` 只检查“名字与文件一致”，不检查大小写 | 命名评审 + 自定义规则（需源码构建） |
| instance 名 `lower_snake_case` | 没有对应规则 | 代码评审 |
| 枚举值 `kUpperCamelCase` | 没有对应规则 | 代码评审 / 自定义规则 |
| 函数、任务、class 名 `lower_snake_case` | `signal-name-style` 只覆盖 net/变量/端口 | 代码评审 |
| 包名 `_pkg` 后缀 | 只检查文件名匹配，不强制后缀 | 代码评审 / CI 脚本 |
| 信号名不得以 `_数字` 结尾 | `[a-z_0-9]+` 无法表达该例外 | 代码评审，或写自定义规则 |
| 低电平有效 `_n`、差分 `_p/_n`、后缀顺序 | 无通用规则 | 代码评审 |
| 跨文件语义、`ifdef` 条件分支 | lint 明确不支持 | 使用仿真/综合/项目级工具 |
| `port-name-suffix`、`dff-name-style` | 属于其他风格（非 Google） | 按团队规范决定是否启用 |

### 7.2 如果要新增自定义规则

预编译二进制只能使用内置规则。新增规则需要从源码构建 Verible，基本流程：

1. 克隆 <https://github.com/chipsalliance/verible>；
2. 参考 [doc/style_lint.md](https://github.com/chipsalliance/verible/blob/master/doc/style_lint.md)；
3. 在 `verible/verilog/analysis/checkers/` 下实现规则类（通常继承 `SyntaxTreeLintRule`）；
4. 用 `VERILOG_REGISTER_LINT_RULE(...)` 注册；
5. 补充单元测试与规则文档；
6. 用 Bazel 构建出新的 `verible-verilog-lint`。

如果只是调整已有规则的正则或参数，改 `.rules.verible_lint` 即可，不需要重新编译。

---

## 8. 命令速查

| 目的 | 命令 |
| --- | --- |
| 语法检查 | `./verible/verible-verilog-syntax file.sv` |
| 打印语法树 | `./verible/verible-verilog-syntax --printtree file.sv` |
| 命名风格检查 | `./verible/verible-verilog-lint --ruleset=none --rules_config=.rules.verible_lint file.sv` |
| 查看规则说明 | `./verible/verible-verilog-lint --help_rules=all` |
| 生成修复补丁 | `./verible/verible-verilog-lint ... --autofix=patch file.sv` |
| 原地修复 | `./verible/verible-verilog-lint ... --autofix=inplace file.sv` |
| 格式化预览 | `./verible/verible-verilog-format file.sv` |
| 原地格式化 | `./verible/verible-verilog-format --inplace file.sv` |
| 格式检查 | `./verible/verible-verilog-format --verify file.sv` |
| 只格式化改动行 | `./verible/verible-verilog-format --lines=2-5 file.sv` |
| 词法等价比较 | `./verible/verible-verilog-diff a.sv b.sv` |
| 脱敏 | `./verible/verible-verilog-obfuscate < in.sv > out.sv` |
| 去注释 | `./verible/verible-verilog-preprocessor strip-comments file.sv` |
| 文件依赖 | `./verible/verible-verilog-project file-deps --file_list_path=files.f` |
| 符号表 | `./verible/verible-verilog-project symbol-table-defs --file_list_path=files.f` |
| 生成 Kythe facts | `./verible/verible-verilog-kythe-extractor --file_list_path=files.f --output_path=facts.json` |
| 生成 KZip | `./verible/verible-verilog-kythe-kzip-writer --filelist_path=files.f --output_path=out.kzip` |
| 改动行范围 | `./verible/verible-patch-tool changed-lines patch.diff` |
| 启动语言服务器 | 由编辑器执行 `./verible/verible-verilog-ls`（stdio） |

---

## 9. 参考链接

- Verible 文档站：<https://chipsalliance.github.io/verible/>
- Verible 源码：<https://github.com/chipsalliance/verible>
- Verible lint 规则文档：<https://chipsalliance.github.io/verible/verilog_lint.html>
- Google Verilog Style Guide：<https://google.github.io/styleguide/verilogguide.html>
- Google 风格指南中文译本：[verilogguide.zh-CN.md](./verilogguide.zh-CN.md)
- 本项目规则集：[.rules.verible_lint](./.rules.verible_lint)
- 测试数据：[verible-testdata/lint/](./verible-testdata/lint/)
