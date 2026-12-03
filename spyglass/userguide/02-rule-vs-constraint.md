# 2. 约束 vs 规则：为什么命名检查要用 Perl 规则卡

> 这是对“为什么不能直接用 SpyGlass 的约束写命名规则”的完整回答。
> 结论先给：**.sgdc 里没有描述命名规则的语法；命名检查在 SpyGlass 里就是
> rule（C-primitive + 规则卡），Synopsys 自己发运的命名检查也是用 Perl 写的。**

---

## 2.1 先把 SpyGlass 的对象模型摆清楚

```text
methodology  (rtl_handoff …)        一组 goal 的集合
   └── goal        (lint/lint_rtl)   一次分析 = 若干 policy + 规则集 + 参数 + 约束
         ├── policy   (lint, openmore, morelint, gnaming…)   规则包
         │     └── rule(SigName, GNV_SignalName…)            真正的“检查”
         ├── 参数 (signame / modulename …)                   改规则的旋钮
         ├── 约束 (SGDC: clock/reset/waive…)                 喂事实、做豁免
         └── 严重度 (overloadrules rule+severity=Error)      警告变错误
```

* **rule** 才是“判断逻辑”的载体。它由两部分组成：
  一个 **C-primitive**（内置的遍历器，如 `veNamesLD`）+ 一个 **Perl 回调**
  （判断这个名字合不合规）。
* **SGDC** 只在最右边那一层：给规则提供它算不出来的**事实**（谁时钟、谁复位、
  哪些路径例外），以及过滤结果（`waive`）。
* **参数**（`set_parameter`）只能改**已经存在的规则**的旋钮（阈值、正则），
  不能凭空造出“Google 指南第 47 条后缀顺序”这种新判断。

`.sgdc` 支持的指令在 [cmds/](./cmds/) 里都能查到：`clock`、`reset`、
`set_case_analysis`、`set_false_path`、`domain`、`dont_touch`、`abstract_*`、
`waive`……**没有** `naming`、`name_style`、`suffix` 这类东西。

---

## 2.2 “命名要用 Perl”不是我们的发明：Synopsys 自己就这么发运

看安装目录里克制的原文（都是只读的原厂文件）：

**openmore 的信号名规则** — `policies/openmore/OpenMORE-mixed.pl:1681`

```perl
spyRegisterRule("Verilog", "SigName", "(OpenMORE 5.2.1.2 and 5.2.1.4)",
                "veNamesLD_Init", "veNamesLD", "Guideline",
                $SigName_msg, 2, "openmore::subSigName signal ...", $::fullpolicy);
```

**openmore 的 instance / port / 参数名规则** — 同文件 `:1463` / `:1179` / `:1771`，
形式完全一样。

**morelint 的模块名规则** — `policies/morelint/mixedmorelint.pl:2087` 起：

```perl
my $regExp_ModuleName = getActualRegExp($modulename, "name", "match", "modulename");
sub subModName {
    my $name = shift;
    eval ($regExp_ModuleName);
    ...
}
spyRegisterRule("Verilog", "ModuleName-ML", "", "veNamesLD_Init", "veNamesLD", ...);
```

也就是说：**原厂的命名检查 = 正则参数 + Perl 回调 + `veNamesLD`**。
`veNamesLD` 自己的文档（[rules/libCoreRules/veNamesLD.txt](./rules/libCoreRules/veNamesLD.txt)）写得很直白：

> This C-Primitive performs general purpose checks on names of various design
> construct. It checks the naming conventions for various objects **by passing
> the object to the perl function** and depending upon the return value of perl
> callback, it flags violation.

所以我们这套 `policy/gnaming` 用的是**同一个官方扩展点**，不是野路子：
只是把“回调里判什么”换成 Google 指南的条款。

---

## 2.3 纯约束路线能做到什么（原生可配参数全表）

openmore / morelint 把命名正则暴露成 `spyParameter`，可以用 `set_parameter` 覆盖：

| 参数 | 规则 | 原厂默认值 | 能否表达 Google 指南 |
| --- | --- | --- | --- |
| `signame` | SigName | `/^[a-z][a-z0-9_]*$/ and /^.{1,32}$/ and not /__/` | ✅ 基本一致 |
| `portname` | PortName | 同上，长度 16 | ✅ |
| `varname` | VarName | 同上，长度 32 | ✅ |
| `instname` | InstName | `/^U_/` + 长度 16 | ⚠️ 默认要 `U_` 前缀，与指南相反，需覆盖 |
| `paramname` | ParamName | `/^[A-Z][A-Z0-9_]*$/` | ⚠️ 默认 ALL_CAPS，指南要 UpperCamelCase |
| `constname` | ConstName | 同上 | ⚠️ 同上 |
| `funcname` | FuncName | `/^[a-z][a-z0-9_]*$/` + 16 | ✅ |
| `typename` | TypeName | 见 prepolicy | ⚠️ 可配 `_t` 结尾 |
| `modulename` | ModuleName-ML (morelint) | `/^[a-zA-Z0-9_]*$/ and not /__/` | ✅ 可配成 lowercase |
| `clkname` | ClkName | `/^clk$/i or /^clk_/i` | ❌ 实测不生效（见 2.5） |
| `resetname` | ResetName | `/^rst/i` | ❌ 同上 |
| `actlowname` | ActLowName | `/_n$/ or /_b$/` | ❌ 同上 |

参数定义位置（只读原厂文件，可自行核对）：
`policies/openmore/openmore-mixed-prepolicy.pl:749`（signame）、`:635`（portname）、
`:531`（instname）、`:624`（paramname）、`:385`（funcname）、`:857`（varname）、
`:149`（clkname）、`:739`（resetname）、`:62`（actlowname）；
`policies/morelint/morelint-mixed-prepolicy.pl:630`（modulename）。

### 纯约束版的写法（本项目已可跑）

```tcl
define_goal naming_native -policy { lint openmore morelint } {
    set_parameter signame  {/^[a-z][a-z0-9_]*$/ and not /__/ and not /_[0-9]+$/}
    set_parameter portname {/^[a-z][a-z0-9_]*$/ and not /__/ and not /_[0-9]+$/}
    set_parameter instname {/^[a-z][a-z0-9_]*$/ and not /__/ and not /^u[0-9]+$/}
    set_parameter paramname {/^[A-Z][A-Za-z0-9]*$/ and not /__/}
    set_parameter modulename {/^[a-z][a-z0-9_]*$/ and not /__/}
    set_goal_option rules SigName PortName VarName InstName ParamName FuncName TypeName ModuleName-ML
    set_goal_option overloadrules SigName+severity=Error      // 默认是 Guideline(WARNING)
}
```

可直接跑：

```sh
tools/run_native.sh -n sv_bad -t NamingOverviewBad -F tests/lists/sv_bad.f -L sv -A
```

---

## 2.4 同一份语料的实测对比

语料：`tests/fixtures/sv/naming_bad.sv`（Google 指南 G-037~G-047 的反例合集，
12 个 module，`-alltop` 展开）。

| 指南条款 | 检查对象 | 纯约束（openmore+morelint） | `gnaming` |
| --- | --- | --- | --- |
| G-037 lower_snake_case | module | ✅ 2 | ✅ 2 |
| | package + `_pkg` | ❌ 无此规则 | ✅ 1 |
| | typedef `_t`/`_e` | ⚠️ TypeName 参数可配但未覆盖 enum/struct 类型名 | ✅ 1 |
| | signal | ✅ 3 | ✅ 3 |
| | port | ✅ 4 | ✅ 4 |
| | instance（含 `u1`/`inst`） | ✅ 1 | ✅ 1 |
| | function / task | ✅ 1 / ❌ | ✅ 1 / ✅ 1 |
| | label / genvar | ❌ | ✅ 规则在，语料无违例 |
| G-037 UpperCamelCase | parameter / constant | ⚠️ 需改 `paramname`；package 作用域的没查到 | ✅ |
| G-037 ALL_CAPS | `\`define` 宏 | ❌ 无此规则 | ✅ 规则在 |
| **G-038 正向使能** | signal/port/param | ❌ 参数只能“要求匹配”，无法“禁止前缀” | ✅ 6 |
| **G-040 时钟/复位命名** | clock/reset | ❌ ClkName/ResetName 实测 0 命中 | ✅ 4 / 2 |
| **G-046 定点后缀 `_sMpN`** | signal | ❌ | ✅ 2 |
| **G-047 后缀顺序** | signal | ❌ 参数是单条正则，表达不了“类别先后” | ✅ 4 |
| G-037 枚举成员 `kCamelCase` | enum | ❌ | ✅ 3（文本检查器） |
| 文件名 / 扩展名 | file | ❌ | ✅ 规则在（文本检查器） |
| **合计** | | **11 条**（+2 若有 morelint 模块名） | **35 条** |

（数字是实测输出，见 `reports/native_sv_bad.rpt` 与 `reports/sv_bad.rpt`。）

**为什么差这么多**：纯约束路线只有“一个名字对一个正则”的表达力；而指南里
G-038 / G-046 / G-047 本质是**结构化判断**：

* `_next` 只能表示寄存器 D 端、`_le` 只能是装载使能 —— 需要知道对象角色；
* `foo_s3p12` 要按 `_sMpN` 形式拆位宽 —— 需要多段匹配 + 语义；
* “语义 → 定点 → 低有效 → 差分 → 时序”是**后缀类别之间的偏序**，一条正则写不出来；
* `disable_*` / `Disable*` 是**禁止模式**，而 `spyParameter` 语义是“必须匹配”。

这些都只能在回调里写代码 —— 也就是规则卡。

---

## 2.5 纯约束路线的三个“静默失效”

1. **`ClkName` / `ResetName` 不报**：它们用 `vnClkName` / `vnReset` 这类
   netlist primitive，且注册在 `OpenMORE-mixed.pl`（`Verilog+vhdl` 语言模式）。
   纯 Verilog 跑 lint 时即使 SGDC 里声明了 `clock`/`reset`，也拿不到违规。
   实测：`userguide/examples/clocks.sgdc` + `clock-reset` policy，0 条 ClkName。
2. **`instname` 默认要 `U_` 前缀**，`paramname` 默认 ALL_CAPS —— 与 Google 指南
   **正好相反**，不覆盖参数就是错的方向。
3. **`ParamName` 抓不到 package 作用域的参数**（语料里的 `MAX_RETRIES` 没报），
   而 `gnaming` 的 `GNV_ParameterName` 能。

> 这三条就是“看起来配了，其实没查”的典型。我们的 `gnaming` 里
> `GNV_ClockName` / `GNV_ResetName` 特意改成**基于名字模式**的检查（不依赖
> SpyGlass 的时钟推断），就是为了避开这种静默失效（见 `policy/gnaming/gnaming-rules.pl`
> 里 `cbClockName` 的注释）。

---

## 2.6 那 SGDC 在这套流程里还有什么用

很有用，用得着三处：

1. **喂事实**：`clock` / `reset` / `domain` 声明后，CDC、clock-reset、低功耗类
   规则才有输入。命名检查里的时钟/复位规则也理应基于它（我们在 `gnaming` 里
   用的是名字模式，属于退让方案，README 里标了）。
2. **免检**：老代码里已经定型的名字用 `waive` 白名单，避免一次性 3000 条违规：
   ```tcl
   waive -rule GNV_SignalName -file legacy/uart.sv
   waive -rule GNV_TopName    -severity Guideline
   ```
3. **调严重度 / 调参数**：`overloadrules GNV_PositiveEnable+severity=Warning`
   之类，按项目松紧。

---

## 2.7 选哪条路（决策建议）

| 你的需求 | 选 |
| --- | --- |
| 只要“小写下划线、参数大驼峰”这种**单词级**风格 | 纯参数（openmore + `set_parameter`），改动最小 |
| 要覆盖 Google 指南的**后缀语义/顺序/禁止模式/枚举/文件名** | 必须写规则卡（本项目 `policy/gnaming`） |
| 只是想让老代码慢慢收敛 | 先 pure-参数 + `waive`，再逐模块收紧 |
| 需要跨对象判断（层次一致性、多时钟域前缀） | 规则卡 + `SpyGlass::Objects` API（还没做，见 README 缺口） |

一句话：**约束解决“工具不知道的事实”，规则解决“工具不知道该不该报”。**
命名约定是后者；写规则卡的载体是 policy（`.pl`），不是 `.sgdc`。
