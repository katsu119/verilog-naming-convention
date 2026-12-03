# SpyGlass 使用文档（本机快照）

这些文件是从 **容器里这套 SpyGlass X-2025.06 安装**直接导出的，不是网上抄的：

| 目录 | 内容 | 来源 |
| --- | --- | --- |
| [cmds/](./cmds/) | sg_shell 全部 **769** 个 Tcl 命令手册（`clock` / `reset` / `waive` / `set_parameter` / `set_goal_option` / `read_file` / `define_goal` / `addpolicy` …） | `$SPYGLASS_HOME/auxi/help_doc/man/man1/*.1`，用 `groff -man` 渲染成纯文本 |
| [rules/](./rules/) | 规则作者接口文档：291 个 C-primitive（`veNamesLD` 等）+ API app note | `$SPYGLASS_HOME/doc/c_primitives`、`$SPYGLASS_HOME/doc/app_notes` |
| [goals/](./goals/) | GuideWare `lint` 系列 goal 的原始定义（`.spq`、`*_custom.tcl`） | `$SPYGLASS_HOME/GuideWare/latest/block/rtl_handoff/lint/` |
| [INDEX.md](./INDEX.md) | 上面 769 个命令的索引（命令 → 一句话说明） | 自动生成 |

> **注意**：SpyGlass 默认安装**不带 PDF 用户手册**（`spydocviewer` 也不在 PATH 里），
> `$SPYGLASS_HOME/doc` 只有 `c_primitives / app_notes / foss`。
> 所以“官方 userguide”在本机就等于这四类东西 + 各 policy 的 `.pl` 源码（源码里的
> `=pod` 段就是每条规则的文档）。
> 需要重新导出/升级版本时跑：`tools/export_docs.sh`。

## 建议阅读顺序

1. **[01-sgdc-constraints.md](./01-sgdc-constraints.md)** — 约束（SGDC）是什么、怎么写、
   怎么验证它生效。先搞清楚 `.sgdc` 里能放什么。
2. **[02-rule-vs-constraint.md](./02-rule-vs-constraint.md)** — **约束 vs 规则**：
   为什么“命名检查”在 SpyGlass 里天生是 rule（C-primitive + Perl 规则卡），
   而 SGDC 只能喂事实/调参数/开豁免。附同一份语料上两条路线的实测对比。
3. **[03-write-rule-deck.md](./03-write-rule-deck.md)** — 真要写规则时的 minimal how-to
   （本项目 `policy/gnaming` 就是按这个写的）。
4. 查命令用法 → [INDEX.md](./INDEX.md) 或 `cmds/<命令>.txt`。

## 一句话结论

`.sgdc` 描述的是**设计事实**（哪个信号是时钟、哪条路径是 false path、哪些消息免检），
规则卡（policy）描述的是**判断**（这个标识符该怎么写）。
命名约定属于后者；Synopsys 自己发运的命名检查（openmore 的 `SigName`/`PortName`/
`InstName`/`ParamName`、morelint 的 `ModuleName-ML`）也都是 Perl 规则卡，
不是 `.sgdc`——这不是我们另搞一套，这就是它的标准做法。
