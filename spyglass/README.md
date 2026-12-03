# SpyGlass 命名约束 `gnaming`

用 SpyGlass 对 [Google Verilog Style Guide](../verilogguide.zh-CN.md) 的
**“命名约定”一章**（G-037 ~ G-047，外加时钟/复位、package、typedef、文件名、
枚举值）做机器检查。

Verible 那套（`.rules.verible_lint`）只能覆盖 `signal-name-style` /
`parameter-name-style` 等少数几条，instance / 顶层 `_top` / `_pkg` / `_t` /
`kCamelCase` 枚举值 / `_n`/`_p`/`_d`/`_next`/`_sMpN` 后缀与后缀顺序都查不了。
这里的 `gnaming` 就是补这些缺口：**22 条 SpyGlass 自定义规则（默认开 19 条）
+ 2 条文本级检查**（文件名、枚举成员）。

---

## 1. 一句话用法

```sh
cd spyglass
make setup                      # 无 root 时建影子 SPYGLASS_HOME (只需一次)
make test                       # 跑 4 个语料 case, 和 expected.tsv 比对
make demo                       # 只看 SV BAD 语料的违规摘要
make native                     # 纯约束路线对照 (openmore + set_parameter, 无 Perl)
make docs                       # 重新导出 userguide/
```

> **先读文档**：[userguide/](./userguide/) —— SpyGlass 命令手册（769 个）、
> 规则作者接口、goal 定义，以及三篇说明：
> [01 约束怎么用](./userguide/01-sgdc-constraints.md)、
> [02 约束 vs 规则（为什么命名要写规则卡）](./userguide/02-rule-vs-constraint.md)、
> [03 自己写一条规则](./userguide/03-write-rule-deck.md)。

跑单条工程：

```sh
./tools/run_sg.sh -n mycase -t my_top -F mylist.f -L sv
```

报告：`reports/mycase.rpt`（SpyGlass `moresimple` 格式）、
`reports/mycase.txt`（文本检查器）。

### 为什么不直接用 `.sgdc` 约束？

`.sgdc` 描述**设计事实**（哪个是时钟/复位、哪条路径例外、哪些消息免检），
没有“标识符该怎么写”的语法；命名判断在 SpyGlass 里是 **rule**
（C-primitive `veNamesLD` + Perl 回调），Synopsys 自己发运的 `SigName` /
`PortName` / `InstName` / `ParamName`（openmore）、`ModuleName-ML`（morelint）
也都是这么写的。

纯约束路线（openmore + `set_parameter` 改正则 + `overloadrules` 提严重度）
本项目也实现了，同一份 BAD 语料实测：

| 路线 | 命中 | 覆盖 |
| --- | --- | --- |
| 纯约束 `make native` | **11 条** | 只有“一个名字对一个正则”：signal/port/var/instance/function |
| 本 policy `make demo` | **35 条** | 另含 `_pkg`/`_t`/`_top`、正向使能、时钟复位、`_sMpN`、**后缀顺序**、枚举成员、文件名 |

详细对比、原厂源码引用、以及纯约束路线的三个“静默失效”，见
[userguide/02-rule-vs-constraint.md](./userguide/02-rule-vs-constraint.md)。

---

## 2. 目录结构

```text
spyglass/
├── Makefile                     # setup / test / demo / clean
├── policy/gnaming/              # ★ 真正的约束: SpyGlass 用户 policy
│   ├── gnaming-policy.pl        #   policy / severity 注册, 找 cfg
│   ├── gnaming-rules.pl         #   规则注册 + Perl 检查实现 (全部逻辑在这)
│   └── gnaming.cfg              # ★ 可调参数 (后缀、正则、开关) — 日常改这个
├── tools/
│   ├── make_shadow_home.sh      #   无 root 时让 SpyGlass 找到自建 policy
│   ├── run_sg.sh                #   生成 prj + 跑 goal + 收报告
│   ├── run_native.sh            #   纯约束路线 (openmore + set_parameter) 对照
│   ├── export_docs.sh           #   从安装目录导出 userguide/
│   └── check_src.py             #   文件名 / 枚举成员 (SpyGlass 报不了的两条)
├── userguide/                   # ★ SpyGlass 使用文档 + 约束/规则说明
│   ├── 01-sgdc-constraints.md   #   约束怎么写、怎么验证生效
│   ├── 02-rule-vs-constraint.md #   为什么命名检查是 rule 而不是 .sgdc
│   ├── 03-write-rule-deck.md    #   veNamesLD + Perl 规则卡写法
│   ├── cmds/  rules/  goals/    #   命令手册 / 规则接口 / goal 定义
│   ├── examples/*.sgdc          #   可跑的约束例子 (clock/reset/waive)
│   └── native/                  #   纯约束路线的参数配置
├── tests/
│   ├── run_tests.sh             #   回归入口
│   ├── count_violations.sh      #   统计某 case 的每条规则命中数
│   ├── expected.tsv             #   期望命中数
│   ├── lists/*.f                #   sourcelist
│   └── fixtures/                #   语料 (来自 ../tests/google_guide/04_naming)
├── work/                        # SpyGlass 中间产物 (gitignored)
└── reports/                     # 报告 (gitignored)
```

语料来源：`../tests/google_guide/{sv,v2001}/04_naming/{good,bad}.{sv,v}`，
即上一轮为 G-037~G-047 写的正反例；这里把 good 当“必须 0 违规”，bad 当命中清单。

---

## 3. 安装：policy 怎么被 SpyGlass 发现

SpyGlass console 流程**只从 `$SPYGLASS_HOME/policies/<name>/` 扫描 policy**
（文件名必须是 `<name>-policy.pl`）。`set_option I <dir>` 只管 `require` 的文件
搜索，**不会**扩 policy 发现路径 —— 实测无效，别浪费时间。

所以有两条路：

### 3.1 有写权限时（推荐在正式环境做）

```sh
sudo cp -r policy/gnaming $SPYGLASS_HOME/policies/
# 之后 --addpolicy / -policy 就能按名字引用 gnaming
```

### 3.2 无 root 时：影子 home（本机 /opt 属于 root，用的是这条）

```sh
./tools/make_shadow_home.sh $HOME/sgshadow-gnaming
```

它建一个目录：

```text
~/sgshadow-gnaming/
├── bin/          # 真实拷贝 (启动脚本用 $0 推导 home, 不能软链)
├── policies/     # 真目录: 全部官方 policy 软链 + 我们的 gnaming 软链
└── 其它条目       # 全部软链到 /opt/.../SPYGLASS_HOME
```

然后 `GNV_SG_HOME=~/sgshadow-gnaming` 启动即可（`run_sg.sh` 自动处理）。
软链**指向仓库里的 `policy/gnaming`**，改规则不用重建影子 home。

> 注意：`$SPYGLASS_HOME` 由启动脚本用 `pwd -P` 重新推导，所以 `bin/` 必须是
> 真目录；只软链 `bin/` 会让它又跑回 `/opt`。

---

## 4. 跑什么 goal

`run_sg.sh` 生成的工程文件长这样（核心就 6 行）：

```tcl
set_option enableSV09 yes
set_option enableSV12 yes
set_option language_mode mixed
read_file -type sourcelist <abs filelist>
current_methodology $::env(SPYGLASS_HOME)/GuideWare/latest/block/rtl_handoff

define_goal gnaming_lint -policy { lint gnaming } {
    set_goal_option rules GNV_ModuleName GNV_SignalName ...
}
current_goal gnaming_lint          # 多模块文件再加 -alltop
```

几个关键点：

* **`-policy { lint gnaming }`**：`gnaming` 的规则用 `veNamesLD` 这一 C-primitive，
  它的 `veNamesLD_Init` 前置规则由 `lint` policy 提供；只写 `{ gnaming }` 会报
  `Failed to find Init/Exec/Exit functions of Rule ...`。
* **`define_goal` + `set_goal_option rules`**：自定义 goal 里 `rules` 是**替换**
  规则集，所以报告里只有 GNV_ 规则，不会混进 STARC/OpenMORE 那 100+ 条。
  在预定义 goal（`lint/lint_rtl`）里 `rules` 只是追加，做不到这个效果。
* **`-alltop`**：一个文件里有多个互不实例化的 module 时必须加，否则只展开顶层
  层次，其余 module 的命名完全不检查。注意 `-alltop` 与 `set_option top` 同时写
  会让 goal 里的 `addrules/rules` 失效（实测 addrules 全丢），`run_sg.sh` 已经
  改成二选一。

---

## 5. 规则清单与指南对照

`V` = 检查对象类型（由 `veNamesLD` 提供），`默认` = `gnaming.cfg` 里的开关。

| 规则 | V | 查什么 | 指南条目 | 默认 |
| --- | --- | --- | --- | --- |
| `GNV_ModuleName` | module | `lower_snake_case`，禁 `__`、禁 `_<数字>` 结尾 | G-037 | on |
| `GNV_PackageName` | package | `lower_snake_case` + `_pkg` | G-030 | on |
| `GNV_TypedefName` | typedef | `lower_snake_case` + `_t` / `_e`（struct/union/enum 类型） | G-037/G-076 | on |
| `GNV_SignalName` | signal | `lower_snake_case`，禁 `__`、`_<数字>` 结尾 | G-037/G-282 | on |
| `GNV_PortName` | port | 同上 | G-037 | on |
| `GNV_InstanceName` | instance | `lower_snake_case`；禁 `u1`/`inst` 这类；禁与 master 同名 | G-037/G-061 | on |
| `GNV_FunctionName` | function | `lower_snake_case` | G-037 | on |
| `GNV_TaskName` | task | `lower_snake_case` | G-037 | on |
| `GNV_LabelName` | label | 生成块/命名块 label `lower_snake_case` | G-037 | on |
| `GNV_GenvarName` | genvar | `lower_snake_case` | G-037 | on |
| `GNV_ParameterName` | parameter, localparam | `UpperCamelCase`，允许 `IndexedThing_5_12` | G-037/G-072 | on |
| `GNV_MacroName` | macro | `ALL_CAPS` | G-050 | on |
| `GNV_PositiveEnable` | signal, port, parameter | 禁 `disable_/no_/not_/inhibit_`、`Disable/No/Not/...` 前缀 | **G-038** | on |
| `GNV_ClockName` | signal, port | 时钟必须 `clk` 或 `<domain>_clk`（允许差分 `clk_p/clk_n`） | **G-040** | on |
| `GNV_ResetName` | signal, port | 复位必须 `rst` / `arst`（可带域前缀，可叠 `_n`/时序后缀） | **G-040** | on |
| `GNV_AsyncResetName` | signal, port | 名字出现 `areset/async_reset` 时必须是 `arst` 形式 | G-040 | on |
| `GNV_FixedPointSuffix` | signal, port | 禁 `_q3_12` / `_fixed_4_9` 写法，必须 `_sMpN` / `_uMpN` | **G-046** | on |
| `GNV_SuffixOrder` | signal, port | 时序/定点/差分后缀顺序颠倒（`in_d_valid`、`packet_len_next_bytes`、`next_s3p12`、`sync_p_n`） | **G-047** | on |
| `GNV_TopName` | topmodule | 顶层模块必须 `_top` 结尾 | G-060 | **off**¹ |
| `GNV_TestName` | module | `*_tb` → 应改 `_test` | G-060 | on |
| `GNV_InterfaceName` | interface | `_if` 结尾 | G-037 | off² |
| `GNV_ActiveLowSuffix` | activelow | 低有效信号必须 `_n` | **G-042** | off³ |
| `GNV_FileName` | （文本） | 文件名 `lower_snake_case` + 扩展名（`.sv/.svh`、`-L v2001` 时 `.v/.vh`） | G-005/G-007 | on |
| `GNV_EnumValueName` | （文本） | enum 成员 `kUpperCamelCase` | **G-037** | on |

1. `-alltop` 时每个 module 都算 top，会全是误报，所以默认关；单顶层工程再打开。
2. 本仓库语料里没有 interface，规则写好但没在语料上验证过，默认关，用前先试。
3. 低有效判定要语义分析，`veNamesLD` 的 `activelow` 类型在 lint-only goal 里
   几乎不命中，默认关；真正的低有效检查建议交给 CDC/lint 的 reset 规则。

`G-` 编号对应 `../tests/google_guide/MAPPING.tsv` 的条目。

---

## 6. `gnaming.cfg`

`key = value`，`#` 注释，同名 key 可重复（列表型参数按空格合并）。
优先级：`$GNV_CFG` 环境变量 → policy 目录下的 `gnaming.cfg` →
`$SPYGLASS_HOME/policies/gnaming/gnaming.cfg`。

常用项：

| key | 作用 |
| --- | --- |
| `GNV_<Rule>_enable` | 单条规则开关 |
| `name_max_len` | 名字长度上限（0 = 不查） |
| `forbid_double_underscore` / `forbid_trailing_index` | `foo__bar` / `foo_1` |
| `top_suffix` / `test_suffix` / `legacy_test_suffix` | `_top` / `_test` / `_tb` |
| `package_suffix` / `typedef_suffix` / `interface_suffix` | `_pkg` / `_t _e` / `_if` |
| `clock_regex` / `reset_regex` / `async_reset_regex` | 时钟、复位命名正则 |
| `negative_prefix` / `negative_prefix_camel` | G-038 的禁用前缀 |
| `fixed_point_regex` / `fixed_point_bad_regex` | `_s3p12` 合法式 / 非法式 |
| `suffix...`, `delay_suffix_regex` | 后缀分类用 |
| `file_regex` / `file_regex_v2001` | 文件名正则（文本检查器用） |
| `enum_value_regex` | 枚举成员正则 |
| `textcheck_rules` | 交给 `check_src.py` 的规则（`run_sg.sh` 会从 `rules` 里剔除） |

改完直接重跑，不用重装 policy（policy 每次 run 都重新 `require`）。

---

## 7. 报告怎么读

`reports/<case>.rpt` 是 SpyGlass `moresimple` 格式：

```text
[21]  GNV_ClockName   Rule  naming_bad.sv  105  2  Clock name 'clk_a' does not match the clk naming rule (use clk or <domain>_clk)
 ID    规则           严重度 文件            行   权重  消息
```

`Rule`（ERROR）是硬约定，`Guideline`（WARNING）是建议。

`reports/<case>.txt` 是文本检查器：

```text
GNV_EnumValueName  Rule  .../naming_bad.sv:11  Enum member 'IDLE' does not follow kUpperCamelCase
```

---

## 8. 回归测试

```sh
make test
```

4 个 case（`sv_good`、`sv_bad`、`v_good`、`v_bad`），断言：

1. `sv_good` / `v_good` **0 违规**（当前实测 0）；
2. 每条规则的命中数与 `tests/expected.tsv` 完全一致。

当前基线：

| case | 违规总数 |
| --- | --- |
| `sv_good` | 0 |
| `v_good` | 0 |
| `sv_bad` | 35（SpyGlass 26 Rule + 6 Guideline，文本检查 3 条）|
| `v_bad` | 29（SpyGlass 23 Rule + 6 Guideline，文本检查 0 条）|

新增规则时：在 `gnaming-rules.pl` 里 `add_rule(...)` + 写回调 → cfg 加
`GNV_<Rule>_enable` → 跑 `./tests/count_violations.sh sv_bad` 看真实命中 →
把期望写进 `expected.tsv`。

---

## 9. 已知缺口（没做的部分）

| 指南条目 | 为什么没做 |
| --- | --- |
| **G-039 层次一致性** | 要比较 “上层线网名 vs 子模块端口名”。`veNamesLD` 回调只拿到名字本身，没有连接关系；可行方案是 `veInstConnect` 之类 primitive 或 `SpyGlass::Objects` API 做端口回溯，工作量大，未做 |
| **G-040 多时钟域前缀** | 需要“模块有几个时钟 + 每个信号属于哪个域”，属跨对象分析；目前只做了时钟/复位本身的命名 |
| **G-041 流水级前缀** | 需要识别流水寄存器链，属结构分析（`p1_/p2_` 这类约定也很项目化） |
| **G-043 差分对成对检查** | 需要成对匹配 `_p`/`_n` 并确认同一模块内都存在，`veNamesLD` 不提供配对信息；`GNV_SuffixOrder` 只能发现 `_p` 在 `_n` 之前的颠倒 |
| **G-037 中的 class / enum 类型名** | `veNamesLD` 支持 `typedef`（含 enum/struct 的**类型名**），但不支持 `class`、enum **成员**；成员用文本检查器补，class 名未覆盖 |
| 保留关键字做名字 | 语法上不可能合法，交给前端 parser（语法错误直接 FATAL） |
| 描述性/缩写质量 | 只能人工 review |

---

## 10. 踩过的坑（都实测过）

1. **policy 发现路径**：只认 `$SPYGLASS_HOME/policies/<name>/<name>-policy.pl`。
   `set_option I` 无效，`addpolicy` 也不接受绝对路径（报
   `Policy 'x' either not defined or not found in SpyGlass SearchPath`）。
   无 root 就用影子 home（第 3.2 节）。
2. **`file` 对象报违规 → SIGSEGV**：`veNamesLD` 的 `file` 类型回调只要返回 0
   （真要报违规），SpyGlass 会在 *Applying waivers* 阶段段错误退出；`FILENAME`
   和 `C_FILE_NAME` 两种 message label 都一样。这就是 `GNV_FileName` /
   `GNV_EnumValueName` 落在 `check_src.py` 的原因。
3. **不要在回调里 `local $/`**：读整个文件时用 `local $/` 会踩到 SpyGlass
   内嵌 perl 的全局状态（表现为同样的段错误）。改成逐行读、自己拼。
4. **message 参数 label 必须是已知值**：`MESSAGEARG => {"1" => "SG_STRING SG_STRING <label>"}`，
   label 缺失/拼错会在 goal 加载时报
   `Invalid MESSAGE argument value passed for rule ...`。
   已验证可用：`SIGNAL`、`MOD_PORT_NAME_RTL`、`MODULE_NAME_RTL`、`HDL_INST_NAME`、
   `BLOCK_NAME`、`TYPE`、`CLOCK`、`C_FILE_NAME`。
5. **`clock` / `areset` / `activelow` 类型命中率低**：这些依赖 SpyGlass 自己的
   时钟/复位/低有效推断，在 lint-only goal 里实测 0 命中。所以时钟/复位检查改成
   基于名字模式（`clk` / `rst` / `arst` 正则），低有效规则默认关闭。
6. **`set_option enableSV yes` 会和 `enableSV09/12` 冲突**（报
   `Option 'enableSV' ignored as another option(s) 'enableSV09' have been specified`），
   可以只留 SV09/SV12；`run_sg.sh` 保留三条是为了兼容老版本。
7. **project 文件里不能写 `new_project`**（`can not specify 'new_project'
   inside a project file`），也不能放 `run_goal`（和 `-batch -goals` 冲突）。
8. **`addpolicy` 必须在 methodology scope**：`current_methodology` 之后、
   `current_goal` 之前，否则 `addpolicy command can be executed only in
   methodology scope`。
9. **`-alltop` 与 `set_option top` 互斥**（见第 4 节）。
10. **Verilog-2001 模式**：`-L v2001` 会关掉 SV 开关，`package`/`typedef`
    相关规则自然不命中；`v2001/04_naming/bad.v` 里没有 package，所以期望值比
    SV 少两条。

---

## 11. 和 Verible 的关系 / CI

* 命名之外的格式（缩进、空格、行宽、声明顺序）继续用 Verible：
  `../.rules.verible_lint` + `../.verible-format*.flags`。
* 命名用这里：`make test` 或直接 `./tools/run_sg.sh`。
* CI 里跑：

  ```sh
  # 前置 (镜像里做一次): make setup
  cd spyglass && ./tests/run_tests.sh
  ```

  退出码 0 = 通过；报告在 `reports/`。
* 真实工程别用 `-alltop`，把 `-t <top>` 指向真顶层、`-F` 指向 RTL 的 filelist。

---

## 12. 验证记录（2026-12-03, SpyGlass X-2025.06）

```text
$ ./tests/run_tests.sh
== 运行 case ==
   sv_good  ok
   sv_bad   ok
   v_good   ok
   v_bad    ok

== 比对 tests/expected.tsv ==
   ok   sv_good: 0 违规
   ok   v_good: 0 违规
   ok   所有 (case, rule) 命中数与 expected.tsv 一致

PASS: gnaming 回归测试全部通过
```
