# Google Verilog Style Guide 手工/半自动条目语料

本目录为 Google 指南中 **无法完全由 Verible 自动检查** 的条目提供正反例代码，供人工评审、后续 SpyGlass 规则映射或其他工具使用。

> 本目录**不包含** SpyGlass 配置、规则或运行脚本。

## 覆盖范围

- 条目来源：`ITEMS.tsv`，共 **84** 条（68 条仅人工 + 16 条部分自动）。
- 每一条都有 `G-xxx` 标记，分布在 12 个章节的 good/bad 文件中。
- 语言：SystemVerilog 与 Verilog-2001 各 24 个文件；Verilog-2001 无法表达的 18 条在 `MAPPING.tsv` 中标记为 `N/A`。

## 目录结构

```text
tests/google_guide/
  ITEMS.tsv                  # 84 条 M/P 条目清单
  MAPPING.tsv                # 条目 -> SV/V2001 good/bad 文件 -> 预期问题
  sv/
    01_basics/good.sv bad.sv
    02_files/...
    ...
    12_uvm/...
  v2001/
    01_basics/good.v bad.v
    ...
  run_checks.sh              # 语法、章节文件、条目标记、映射完整性检查
```

章节目录：

| 目录 | Google 章节 |
| --- | --- |
| `01_basics` | 基础 |
| `02_files` | 文件约定 |
| `03_formatting` | 美观与格式 |
| `04_naming` | 命名约定 |
| `05_preprocessor` | 预处理指令与 pragma |
| `06_modules_packages` | 模块与包 |
| `07_signals_constants` | 端口、信号与常量 |
| `08_functions` | 函数与任务 |
| `09_logic` | 时序/组合逻辑 |
| `10_design` | 设计约定 |
| `11_verification` | 验证 |
| `12_uvm` | UVM |

## 标记约定

每个文件首部：

```systemverilog
// Google Verilog Style Guide coverage: G-039, G-040, G-041
// Language: SystemVerilog
// Verdict: GOOD
// Expected review findings (BAD): ...
```

每个示例前：

```systemverilog
// G-039 BAD: 父子模块同一信号改了名字。
```

`MAPPING.tsv` 的列：

| 列 | 含义 |
| --- | --- |
| `item` | `G-xxx` 条目编号 |
| `chapter` / `status` / `title` | 章节、M/P 状态、条目标题 |
| `sv_good` / `sv_bad` | SystemVerilog 正/反例文件（可能带行号） |
| `v2001_good` / `v2001_bad` | Verilog-2001 正/反例文件；`N/A` 表示语言无法表达 |
| `expected_bad` | BAD 示例预期暴露的问题；后续可映射到 SpyGlass 规则 |
| `notes` | 说明、N/A 原因、与规则的差异 |

## 运行检查

```bash
./tests/google_guide/run_checks.sh
```

检查内容：

1. 所有 `.sv` / `.v` 文件语法正确；
2. 每个章节都有 `sv/<chapter>/good.sv` 和 `bad.sv`；
3. `ITEMS.tsv` 中 84 条都在代码中有 `G-xxx` 标记；
4. `MAPPING.tsv` 覆盖全部条目，且引用的文件存在。

> 本脚本不检查 good 文件是否符合 Verible lint（这些条目本来就不是 Verible 能自动检查的），也不运行 SpyGlass。

## 与自动测试集的关系

- `tests/google_style/`：Verible 能自动检查的 54 条规则 + formatter，要求 good 文件 0 诊断、bad 文件诊断数量精确匹配。
- `tests/google_guide/`：Verible 不能自动检查的 84 条 Google 条目，只保证语法正确、正反例语义清晰、条目可追溯。

两者合起来，Google 指南的 122 个 `Summary` 条目都有对应的示例或自动测试；但“有示例”不等于“可自动检查”，自动覆盖率仍以 [GAP_ANALYSIS.md](../google_style/GAP_ANALYSIS.md) 为准。
