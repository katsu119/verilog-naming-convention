# 3. 自己写一条规则（veNamesLD + Perl 规则卡）

> 本项目 `policy/gnaming/` 就是按这篇的做法写的，可以直接抄。
> 原始接口文档：[rules/libCoreRules/veNamesLD.txt](./rules/libCoreRules/veNamesLD.txt)，
> 更多 primitive 见 [rules/libCoreRules/](./rules/libCoreRules/)。

## 3.1 policy 目录长什么样

```text
$SPYGLASS_HOME/policies/gnaming/      # 目录名必须 == policy 名
├── gnaming-policy.pl                 # 必须叫 <policy>-policy.pl, 是入口
├── gnaming-rules.pl                  # 规则注册 + 回调 (入口里 require)
└── gnaming.cfg                       # 自己的配置文件 (随便, 只是习惯)
```

`gnaming-policy.pl` 最小骨架：

```perl
package gnaming;                       # 包名建议同 policy 名
use spyglass;
use SpyGlass;

spyRegisterPolicy("gnaming", "SpyGlass_vX-2025.06",
    "一句话说明这个 policy 算什么", "SpyGlass_vX-2025.06",
    "", "", "", "", "", "", "", "", "", "", {}, "-abstract=yes");

spyRegisterSeverity("gnaming", "Rule",      "ERROR",   -1, "");   # 硬约定
spyRegisterSeverity("gnaming", "Guideline", "WARNING", -1, "");   # 建议

require "gnaming-rules.pl";            # 相对路径, SpyGlass 会把 policy 目录加进 @INC
1;
```

## 3.2 注册一条规则

```perl
spyRegisterRule(
    "Verilog",            # 语言: Verilog / vhdl / Verilog+vhdl
    "GNV_SignalName",     # 规则名 (全局唯一, 报告里显示这个)
    "",                   # 别名
    "veNamesLD_Init",     # 前置规则 (veNamesLD 系列固定写这个)
    "veNamesLD",          # C-primitive: 遍历器
    "Rule",               # 严重度标签
    $msg,                 # 消息模板, 用 %1 占位
    2,                    # weight
    "gnaming::cbSignalName signal -enable_dup_msg_removal",   # 回调 + 对象类型列表
    0                     # 是否默认启用
);

spyRegisterRuleMessage(
    LANGUAGE     => "Verilog",
    RULE         => "GNV_SignalName",
    SEVERITY     => "Rule",
    MESSAGETEXT  => $msg,
    MESSAGELABEL => "GNV_SignalName_ve",          # 唯一
    MESSAGEARG   => { "1" => "SG_STRING SG_STRING SIGNAL" });   # 类型 + label
```

第 9 个参数是 `"<perl 子程序> <对象类型...> [额外参数]"`，`veNamesLD` 会按类型
把对象逐个送进回调。**前置规则 `veNamesLD_Init` 由 `lint` policy 提供**，
所以 goal 里必须带上 `lint`（`-policy { lint gnaming }`），否则会报
`Failed to find Init/Exec/Exit functions of Rule ...`。

## 3.3 `veNamesLD` 支持哪些对象类型（实测，X-2025.06）

| 类型 | 回调收到的参数 | 备注 |
| --- | --- | --- |
| `module` | `(name, "module", isCellDefined)` | |
| `topmodule` / `submodule` | 同上 | 顶层/子层 |
| `package` | `(name, "package", 0)` | |
| `interface` | 同上 | |
| `typedef` | `(name, "typedef", 0)` | enum/struct/union 的**类型名**；成员拿不到 |
| `signal` | `(name, "signal", 0)` | wire/reg/logic 都算，含内部 net |
| `wire` | 同上 | `signal` 的子集，别重复注册 |
| `port` | `(name, "port", 模块名, 0, 0)` | 含 top port |
| `instance` | `(name, "instance", master, 所在模块, isCellDefined)` | 能查“与 master 同名” |
| `function` | `(name, "function", 返回类型, isCellDefined)` | |
| `task` | `(name, "task", 0)` | |
| `label` | `(name, "label", 0)` | 生成块/命名块 |
| `genvar` | `(name, "genvar", 0)` | |
| `variable` | `(name, "variable", 0)` | 函数形参也会进来 |
| `parameter` / `localparameter` | `(name, ..., isCellDefined)` | package 作用域的参数**不出现** |
| `macro` | `(name, "macro")` | `` `define `` 名 |
| `file` | `(path, "file", 首个模块名)` | ⚠️ 见 3.6 第 1 条 |
| `clock` / `areset` / `activelow` | — | 依赖 SpyGlass 自己的识别，lint-only goal 里基本不命中 |

不支持的（会打印 `Unknown check type 'xxx', ignoring it`）：
`struct`、`union`、`enum`、`class`、`net`、`enum_value`、`assertion`…

## 3.4 回调怎么写

```perl
sub cbSignalName {
    my ($name, $type, $a3, $a4, $a5) = @_;
    return 1 if $name =~ /^[a-z][a-z0-9]*(?:_[a-z0-9]+)*$/;   # 1 = 合规
    return 0;                                                  # 0 = 报违规
}
```

* 返回 **1 = 通过，0 = 违规**（和直觉相反，容易写反）；
* 违规位置由 primitive 决定（名字的声明处），你控制不了；
* 消息里的 `%1` 会被 `MESSAGEARG` 指定的对象替换；
* 想给“期望样式”提示，最好直接写死在消息文本里（如
  `use clk or <domain>_clk`），因为 `MESSAGEARG` 的 label 有类型校验。

### `MESSAGEARG` 可用的 label（实测能过校验的）

| label | 适合的对象 |
| --- | --- |
| `SIGNAL` | 信号、变量、参数、宏（纯文本） |
| `MOD_PORT_NAME_RTL` | 端口 |
| `MODULE_NAME_RTL` | module / package / interface |
| `HDL_INST_NAME` | instance |
| `BLOCK_NAME` | label |
| `TYPE` | typedef |
| `CLOCK` | 时钟 |
| `C_FILE_NAME` / `FILENAME` | 文件 |

写错 label 会在 goal 加载阶段直接报
`Invalid MESSAGE argument value passed for rule ...`（还算友好）。

## 3.5 最小可运行例子

```perl
# demo-policy.pl  ——  检查 module 名必须小写下划线
package demo;
use spyglass;
use SpyGlass;

spyRegisterPolicy("demo", "SpyGlass_vX-2025.06", "demo", "SpyGlass_vX-2025.06",
    "", "", "", "", "", "", "", "", "", "", {}, "-abstract=yes");
spyRegisterSeverity("demo", "Rule", "ERROR", -1, "");

sub cbModule {
    my ($n) = @_;
    return $n =~ /^[a-z][a-z0-9_]*$/ ? 1 : 0;
}

my $msg = "Module name '%1' must be lower_snake_case";
spyRegisterRule("Verilog", "DEMO_ModuleName", "", "veNamesLD_Init", "veNamesLD",
                "Rule", $msg, 2, "demo::cbModule module -enable_dup_msg_removal", 0);
spyRegisterRuleMessage(LANGUAGE => "Verilog", RULE => "DEMO_ModuleName",
    SEVERITY => "Rule", MESSAGETEXT => $msg,
    MESSAGELABEL => "DEMO_ModuleName_ve",
    MESSAGEARG  => { "1" => "SG_STRING SG_STRING MODULE_NAME_RTL" });
1;
```

跑：

```tcl
define_goal demo_lint -policy { lint demo } {
    set_goal_option rules DEMO_ModuleName
}
current_goal demo_lint
```

## 3.6 踩过的坑（都是实测）

1. **`file` 对象一报违规就 SIGSEGV**
   `veNamesLD` 的 `file` 类型回调只要返回 0（真报违规），SpyGlass 会在
   *Applying waivers* 阶段段错误退出；`FILENAME` / `C_FILE_NAME` 两种 label 都一样。
   → 文件级检查（文件名、枚举成员）改到 `tools/check_src.py`，配置仍读 `gnaming.cfg`。
2. **回调里不要 `local $/`**
   读整个文件时用 `local $/` 会踩到 SpyGlass 内嵌 perl 的全局状态，
   表现为同样的段错误。改成逐行读、自己拼字符串。
3. **goal 里必须带 `lint`**
   `veNamesLD_Init` 前置规则由 `lint` policy 提供；只写 `-policy { gnaming }`
   → `Failed to find Init/Exec/Exit functions of Rule ...`。
4. **policy 发现路径固定**
   只认 `$SPYGLASS_HOME/policies/<name>/<name>-policy.pl`；
   `set_option I` 无效、`addpolicy` 不接受绝对路径。无 root 就用
   `tools/make_shadow_home.sh` 建影子 home。
5. **自定义 goal 里 `rules` 是替换，预定义 goal 里是追加**
   `define_goal { set_goal_option rules A B }` 会得到干净规则集；
   在 `lint/lint_rtl` 上用同样语句则不会去掉 STARC/OpenMORE 的几百条。
6. **`-alltop` 与 `set_option top` 互斥**
   同时写会让 goal 里的 `rules/addrules` 失效（实测规则一条都不跑）。
7. **别在 `.pl` 里 `use strict`**
   policy 的全局变量（`$spyglass_language` 等）会打架，原厂 policy 也都不用。
