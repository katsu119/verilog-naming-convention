# Handoff：Verible + Google Verilog Style Guide 工程

> 生成时间：2026-12-03
> Verible 版本：`v0.0-4306-g230db676`（macOS arm64，2026-11-30 构建）
> 规范基准：[Google Verilog Style Guide](https://google.github.io/styleguide/verilogguide.html)，本地中文译本：[verilogguide.zh-CN.md](./verilogguide.zh-CN.md)

> **给后续接手人的第一条要求：不要再使用 subagent。** 上一轮并行使用了 6 个 agent，成本约 18 元。后续请直接在主会话中操作。

---

## 1. TL;DR

当前工程已经完成：

- 完整 Google lint 规则集：`.rules.verible_lint`，54 条启用规则；
- Google 风格 formatter 配置：`.verible-format.flags`（LS 兼容）+ `.verible-format-cli.flags`（CLI/CI 专用）；
- 自动规则测试集：`tests/google_style/`，54/54 条规则有 bad 夹具，good 文件 0 诊断，formatter 10 类 golden；
- 手工/半自动条目语料：`tests/google_guide/`，84/84 条 M/P 条目有 SV + Verilog-2001 正反例（18 条 V2001 N/A）；
- VS Code 工作区配置：`.vscode/settings.json`；
- 覆盖率与差距报告：`tests/google_style/COVERAGE.md`、`tests/google_style/GAP_ANALYSIS.md`；
- 中文使用指南：`verible-guide.zh-CN.md`。

没有生成任何 SpyGlass 配置、规则或脚本（按用户要求）。

---

## 2. 目录与关键文件

```text
.
├── .rules.verible_lint                 # 54 条 Google lint 规则
├── .verible-format.flags               # LS 兼容的 formatter 风格选项
├── .verible-format-cli.flags           # CLI/CI 专用 formatter 选项
├── .vscode/
│   ├── settings.json                   # Verible LS / formatter / 文件关联
│   └── extensions.json                 # 推荐 CHIPSAlliance.verible
├── verible/                            # 下载的 11 个 macOS arm64 可执行文件
├── verible-testdata/lint/              # Verible 官方 73 个 lint 测试样例
├── tests/
│   ├── google_style/                   # 自动规则 + formatter 测试
│   │   ├── lint/good/                  # 16 个 good 文件（0 诊断）
│   │   ├── lint/bad/                   # 18 个 bad 文件
│   │   ├── lint/expected.tsv           # bad 文件 -> 规则 -> 数量
│   │   ├── format/good/                # 10 个已格式化文件
│   │   ├── format/bad/                 # 10 个未格式化输入
│   │   ├── format/expected/            # 10 个 golden 输出
│   │   ├── run_tests.sh                # 自动测试入口
│   │   ├── COVERAGE.md                 # 54 条规则/选项覆盖映射
│   │   └── GAP_ANALYSIS.md             # Google 122 条 Summary 覆盖率与缺口
│   └── google_guide/                   # 手工/半自动条目语料
│       ├── ITEMS.tsv                   # 84 条 M/P 条目
│       ├── MAPPING.tsv                 # 条目 -> 文件 -> 预期问题
│       ├── README.md
│       ├── run_checks.sh
│       ├── sv/<chapter>/good.sv bad.sv # 24 个 SV 文件
│       └── v2001/<chapter>/good.v bad.v# 24 个 V2001 文件
├── examples/                           # 早期单文件快速导览（21 条诊断）
├── verible-guide.zh-CN.md              # 完整中文使用指南
└── verilogguide.*.md/pdf               # Google 指南中英文本
```

---

## 3. 覆盖率

### 3.1 Google `Summary` 条目

口径：`verilogguide.zh-CN.md` 中带 `<span class="Summary">` 的规范条目，共 122 条；4 条为背景/术语/模板/概述，不计入可检查项。

| 状态 | 数量 | 占可检查项（118） |
| --- | ---: | ---: |
| 完全自动 | 34 | 28.8% |
| 部分自动 | 16 | 13.6% |
| **至少部分自动** | **50** | **42.4%** |
| 仅人工 | 68 | 57.6% |
| 不适用/信息性 | 4 | — |

分章自动化程度：

| 章节 | 至少部分自动 |
| --- | ---: |
| 美观与格式 | 88% |
| 模块与包 | 50% |
| 端口/信号/常量 | 45% |
| UVM | 43% |
| 时序/组合逻辑 | 42% |
| 函数与任务 | 33% |
| 命名约定 | 18% |
| 预处理与 pragma | 9% |
| 设计约定 | 0% |

完整 122 条逐项分析见 [tests/google_style/GAP_ANALYSIS.md](./tests/google_style/GAP_ANALYSIS.md)。

### 3.2 示例覆盖

| 层面 | 覆盖 |
| --- | --- |
| 可检查 Google 条目 | **118/118** 有自动测试或正反例代码 |
| Verible lint 规则 | **54/54** 有 bad 夹具 |
| Formatter 类别 | **10/10** 有 bad/expected/good |
| 手工/半自动条目 | **84/84** 有 SV + V2001 正反例（18 条 V2001 N/A） |

注意：**有示例 ≠ 可自动检查**。自动覆盖率仍是 42.4%。

### 3.3 排除的 7 条 lint 规则

| 规则 | 原因 |
| --- | --- |
| `port-name-suffix` | 要求 `_i/_o` 方向后缀，不属于 Google 风格 |
| `dff-name-style` | 要求 `_q`，Google 使用 `foo` / `foo_next` |
| `banned-declared-name-patterns` | 只硬编码拦截 `ILLEGALNAME`，不可配置 |
| `explicit-begin` | 与 Google 允许单行语句省略 `begin/end` 冲突 |
| `instance-shadowing` | 不是 Google 指南要求 |
| `endif-comment` | Google 示例使用但未强制；可在配置末尾取消注释 |
| `disable-statement` | Google 指南没有对应章节 |

---

## 4. 如何运行

### 4.1 自动规则 + formatter 测试

```bash
./tests/google_style/run_tests.sh
```

预期输出：

```text
ok   所有 54 条启用规则都有 bad 夹具
...
PASS: Google Style 测试套件全部通过
```

### 4.2 手工/半自动条目语料检查

```bash
./tests/google_guide/run_checks.sh
```

预期输出：

```text
ok   所有示例文件语法正确
ok   每个章节都有 SystemVerilog good/bad 文件
ok   84/84 条 M/P 条目都有示例标记
ok   MAPPING.tsv 覆盖全部 M/P 条目
ok   MAPPING.tsv 引用的文件都存在
PASS: Google Guide 示例语料检查通过
```

### 4.3 单文件 lint / 格式化

```bash
# lint（只启用 .rules.verible_lint）
./verible/verible-verilog-lint --ruleset=none \
    --rules_config=.rules.verible_lint path/to/foo.sv

# formatter 预览
./verible/verible-verilog-format \
    --flagfile=.verible-format.flags,.verible-format-cli.flags path/to/foo.sv

# formatter 原地
./verible/verible-verilog-format \
    --flagfile=.verible-format.flags,.verible-format-cli.flags --inplace path/to/foo.sv

# formatter 检查（需要格式化时退出 1）
./verible/verible-verilog-format \
    --flagfile=.verible-format.flags,.verible-format-cli.flags --verify path/to/foo.sv
```

---

## 5. 配置说明

### 5.1 Lint

- 文件：[.rules.verible_lint](./.rules.verible_lint)
- 54 条规则，按 Google 章节分组。
- 必须配 `--ruleset=none`，否则默认规则集会叠加。
- 关键参数：
  - `signal-name-style=style_regex:[a-z_0-9]+`
  - `parameter-name-style` 只允许 `CamelCase`，并用扩展正则允许 `IndexedThing_5_12`。
  - `proper-parameter-declaration=package_allow_parameter:true;package_allow_localparam:true`
  - `generate-label-prefix=style_regex:gen_.*`
  - `line-length=length:100`
- `--rules_config_search` 默认关闭；CLI 必须显式传 `--rules_config`。
- 语言服务器会读取 `.rules.verible_lint`，但默认仍叠加 `default` 规则集；VS Code 中显式传了 `--ruleset=none`。

### 5.2 Formatter

- [.verible-format.flags](./.verible-format.flags)：LS 兼容的风格选项（缩进、行宽、对齐、`end else`、`try_wrap_long_lines` 等）。
- [.verible-format-cli.flags](./.verible-format-cli.flags)：仅 CLI/CI 使用：
  - `--max_search_states=100000`
  - `--failsafe_success=false`
  - `--verify_convergence=true`
- **重要坑**：`verible-verilog-ls` 不识别上述 3 个 flag。把 `.verible-format-cli.flags` 传给 LS 会启动失败：
  ```text
  ERROR: Unknown command line flag 'max_search_states'
  ERROR: Unknown command line flag 'failsafe_success'
  ERROR: Unknown command line flag 'verify_convergence'
  ```
  VS Code 只能传 `.verible-format.flags`；CLI 两个都传（逗号分隔）。
- formatter 不读取 `.rules.verible_lint`。

### 5.3 VS Code

[.vscode/settings.json](./.vscode/settings.json) 已配置：

```jsonc
{
  "verible.path": ".../verible/verible-verilog-ls",
  "verible.arguments": [
    "--ruleset=none",
    "--rules_config=.../.rules.verible_lint",
    "--flagfile=.../.verible-format.flags"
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
  }
}
```

使用步骤：

1. 安装扩展 `CHIPSAlliance.verible`；
2. 用 VS Code 打开项目根目录；
3. `Developer: Reload Window`；
4. 打开 `examples/google_style_examples.sv`，Problems 应出现 21 条诊断；
5. 终端运行两个测试脚本确认。

已验证：以相同参数启动 LSP 并打开示例文件，返回 **21 条诊断**，与 CLI 一致。

---

## 6. 测试套件结构

### 6.1 `tests/google_style/`

- `lint/good/*.sv`：必须 0 诊断；
- `lint/bad/*.sv`：规则计数必须与 `lint/expected.tsv` 完全一致；
- `expected.tsv`：`file<TAB>rule<TAB>count`，54 条条目（加表头共 55 行）；
- `format/good/*.sv`：`--verify` 必须通过；
- `format/bad/*.sv` + `format/expected/*.sv`：格式化结果必须与 golden 一致；
- `run_tests.sh` 还会检查：
  - 所有启用规则都有 bad 夹具；
  - `--verify` 对未格式化文件返回 1；
  - 语法错误时 formatter 返回非零（`failsafe_success=false`）。

### 6.2 `tests/google_guide/`

- `ITEMS.tsv`：84 条 M/P 条目；
- `MAPPING.tsv`：条目 → SV/V2001 good/bad 文件 → 预期问题；
- 文件内用 `// G-xxx GOOD:` / `// G-xxx BAD:` 标记；
- `run_checks.sh` 只检查语法、章节文件、标记和映射，不要求 good 文件通过 Verible lint（这些条目本来就不是自动规则）；
- 18 条 SV-only 条目在 V2001 标记为 `N/A`。

`MAPPING.tsv` 的 `expected_bad` 列是后续映射 SpyGlass 规则的入口，但当前没有任何 SpyGlass 配置。

---

## 7. 关键决策与坑

1. **`explicit-begin` 不能启用**：Google 允许整条语句单行时省略 `begin/end`，该规则会对单行 `always_ff` / `if` 误报。
2. **命名规则不是全覆盖**：
   - `signal-name-style` 不检查 class 成员；
   - instance、function、task、class 名、枚举值 `kCamelCase`、package `_pkg` 后缀没有 Verible 规则；
   - module/package 名只通过 `module-filename` / `package-filename` 检查与文件名一致，不检查大小写。
3. **`parameter-name-style` 收紧为 `CamelCase`**：Google 不允许常量用 `ALL_CAPS`；若项目需要 `ALL_CAPS`，改回 `CamelCase|ALL_CAPS`。
4. **`numeric-format-string-style`**：Google 好例子是 `0x%0x`、`0b%0b`、`'h%0h`、`%0d`；`%0x`/`%0b` 是 BAD。
5. **`line-length` 实测忽略纯注释行**：GOOD 文件里出现 >100 字符的注释不会被该规则报错；不要依赖它检查注释长度。
6. **`module-filename` autofix 会改模块名**：`--autofix=patch/inplace` 需人工审阅。
7. **LS 与 CLI flag 不同**：见 5.2。
8. **Verible 是滚动版本**：`v0.0-4306`，不同快照可能改 flag/规则，升级后先跑两个测试脚本。
9. **`tests/google_guide` 的 good/bad 是语义语料**，不是 Verible 规则测试；不要要求它们 0 诊断。
10. **没有使用 SpyGlass**：所有 `expected_bad` 都是人工描述，尚未映射到具体 SpyGlass rule ID。

---

## 8. 已知缺口 / 未做

- 68 条“仅人工”条目没有自动检查，只有示例代码；CDC、FSM、latch、flow control、UVM 架构等仍需人工或专用工具。
- 16 条“部分自动”条目仍有缺口：
  - 文件扩展名未单独检查；
  - ASCII 字符未检查；
  - 普通多余分号未完整覆盖；
  - 括号/归约运算符只部分覆盖；
  - 单端口/单参数实例化未检查；
  - 枚举值命名、4 态存储类型未检查；
  - 通用位宽/隐式位宽未检查；
  - UVM 日志只禁用 `uvm_warning`，未强制仅用 info/error/fatal。
- 没有自定义 Verible C++ 规则；要补命名类缺口需源码构建。
- Verilog-2001 有 18 条 N/A：package、struct/union、enum、assertion、`$sformatf`、`foreach`、关联数组、`program`、UVM 等。
- 没有 CI 配置；`tests/google_style/run_tests.sh` 和 `tests/google_guide/run_checks.sh` 可直接接入 CI。
- 本目录的 Verible 二进制是 macOS arm64；Linux CI 需换对应平台构建。

---

## 9. 后续建议

1. **接入 SpyGlass 时**：以 `tests/google_guide/MAPPING.tsv` 的 `expected_bad` 为清单，逐条映射 SpyGlass Lint/CDC/DFT 规则；不要复用 Verible 的 `.rules.verible_lint` 作为 SpyGlass 配置。
2. **补命名类自动检查**：优先为 instance、function/task/class、枚举值、package `_pkg`、信号后缀顺序写自定义 Verible 规则（需源码构建）。
3. **CI**：先跑 `tests/google_style/run_tests.sh` 和 `tests/google_guide/run_checks.sh`；再把 `.rules.verible_lint` + `.verible-format.flags` 用于真实 RTL。
4. **升级 Verible 后**：先跑两个测试脚本，确认规则/flag 没有变化。
5. **维护测试**：
   - 新增 lint 规则 → 在 `tests/google_style/lint/expected.tsv` 增加条目；
   - 新增 formatter 夹具 → 生成 expected 后复制到 good；
   - 新增 Google 条目语料 → 更新 `tests/google_guide/ITEMS.tsv` 和 `MAPPING.tsv`。

---

## 10. 最近验证记录

```text
$ ./tests/google_style/run_tests.sh
PASS: Google Style 测试套件全部通过

$ ./tests/google_guide/run_checks.sh
ok   所有示例文件语法正确
ok   每个章节都有 SystemVerilog good/bad 文件
ok   84/84 条 M/P 条目都有示例标记
ok   MAPPING.tsv 覆盖全部 M/P 条目
ok   MAPPING.tsv 引用的文件都存在
PASS: Google Guide 示例语料检查通过

$ ./examples/run_examples.sh
PASS: 预期规则命中数与实际一致（共 21 条诊断）
```

LSP 端到端验证：使用 `.vscode/settings.json` 的参数启动 `verible-verilog-ls`，打开 `examples/google_style_examples.sv`，返回 21 条诊断。

---

## 11. 后续补充：SpyGlass 命名约束（2026-12-03）

第 1 节里“没有生成任何 SpyGlass 配置”的说法已过时。新增目录
[spyglass/](./spyglass/)，用 SpyGlass X-2025.06 对“命名约定”一章（G-037~G-047
及时钟/复位、package、typedef、文件名、枚举值）做机器检查：

- 22 条 SpyGlass 自定义规则（`policy/gnaming/`，Perl + `veNamesLD` C-primitive），
  默认开 19 条；
- 2 条文本级检查（文件名、枚举成员），在 `tools/check_src.py`——因为
  `veNamesLD` 的 `file` 对象一报违规就会让 SpyGlass 段错误；
- 回归测试 4 个 case（SV / Verilog-2001 × good / bad），good 语料 0 违规，
  逐条命中数与 `spyglass/tests/expected.tsv` 一致。

入口是 [spyglass/README.md](./spyglass/README.md)（含 policy 发现路径、影子
`SPYGLASS_HOME`、`-alltop`、message label 等踩过的坑）。运行方式：

```bash
cd spyglass
make setup   # 无 root 时装 policy 用的影子 home，只需一次
make test
```
