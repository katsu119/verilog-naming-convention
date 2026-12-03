#!/bin/sh
# =============================================================================
# export_docs.sh -- 把 SpyGlass 安装目录里的"使用文档"导出到 userguide/
# -----------------------------------------------------------------------------
# SpyGlass 默认安装是**不带 PDF 用户手册**的 (spydocviewer 也不在 PATH 里),
# 真正随安装发运的文档是下面四类, 本脚本把它们复制/渲染到：
#
#   userguide/cmds/     sg_shell 全部 Tcl 命令手册 (769 个 man page -> txt)
#                       含 clock/reset/waive/set_parameter/set_goal_option ...
#   userguide/rules/    C-primitive (规则作者接口) 文档 + API app note
#   userguide/goals/    GuideWare 里 lint goal 的原始定义 (.spq / custom.tcl)
#   userguide/INDEX.md  自动生成的命令索引
#
# 用法: tools/export_docs.sh [输出目录]   默认 userguide/
# 幂等: 每次覆盖, 内容始终和当前安装版本一致.
# =============================================================================
set -eu

: "${SPYGLASS_HOME:?请先加载 EDA 环境}"
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=${1:-$ROOT/userguide}
MAN="$SPYGLASS_HOME/auxi/help_doc/man/man1"
CORE="$SPYGLASS_HOME/doc/c_primitives"
APPN="$SPYGLASS_HOME/doc/app_notes"
GOALD="$SPYGLASS_HOME/GuideWare/latest/block/rtl_handoff/lint"

echo "SPYGLASS_HOME = $SPYGLASS_HOME"
echo "输出目录       = $OUT"

rm -rf "$OUT"
mkdir -p "$OUT/cmds" "$OUT/rules" "$OUT/goals"

VERSION=$(sed -n 's/^.*Version \([^ ]*\) for linux64.*/\1/p' \
          "$SPYGLASS_HOME/SPYGLASS_Version" 2>/dev/null | head -1)
[ -n "${VERSION:-}" ] || VERSION="X-2025.06"

# --- 1. 命令手册: groff 渲染成纯文本 ----------------------------------------
echo "==> 渲染 man page ($(ls "$MAN" | wc -l) 个) ..."
for f in "$MAN"/*.1; do
    b=$(basename "$f" .1)
    groff -man -Tutf8 "$f" 2>/dev/null \
        | sed 's/\x1b\[[0-9;]*m//g; s/.\x08//g' \
        > "$OUT/cmds/$b.txt"
done

# --- 2. 规则作者接口文档 ----------------------------------------------------
echo "==> 复制 c_primitives / app_notes ..."
cp -r "$CORE/libCoreRules" "$OUT/rules/libCoreRules"
[ -d "$CORE/c_primitives" ] && cp -r "$CORE/c_primitives" "$OUT/rules/c_primitives" 2>/dev/null || true
cp -r "$APPN" "$OUT/rules/app_notes"

# --- 3. goal 原始定义 -------------------------------------------------------
echo "==> 复制 GuideWare lint goal ..."
cp "$GOALD"/*.spq "$OUT/goals/" 2>/dev/null || true
cp "$GOALD"/*_custom.tcl "$OUT/goals/" 2>/dev/null || true
cp "$GOALD"/*_debug_help.htm "$OUT/goals/" 2>/dev/null || true

# --- 4. 生成索引 ------------------------------------------------------------
echo "==> 生成 INDEX.md ..."
{
    echo "# SpyGlass 命令手册索引"
    echo ""
    echo "来源: \`\$SPYGLASS_HOME/auxi/help_doc/man/man1\`（SpyGlass ${VERSION}）"
    echo "共 $(ls "$OUT/cmds" | wc -l) 个 sg_shell 命令。"
    echo ""
    echo "> 约束相关先看：\`sgdc\` \`read_file\` \`waive\` \`clock\` \`reset\`"
    echo "> \`set_parameter\` \`set_goal_option\` \`addpolicy\` \`define_goal\`"
    echo "> \`current_goal\` \`current_methodology\` \`overloadrules\` \`define_severity\`"
    echo ""
    echo "| 命令 | 说明 |"
    echo "| --- | --- |"
    for f in "$OUT/cmds"/*.txt; do
        b=$(basename "$f" .txt)
        desc=$(awk '/^NAME/{found=1; next} found && /^[[:space:]]+[a-zA-Z]/{sub(/^[[:space:]]+/, ""); print; exit}' "$f")
        # NAME 后面的下一行通常是命令名本身, 再下一行才是描述
        if [ "$desc" = "$b" ]; then
            desc=$(awk '/^NAME/{found=1; next} found && /^[[:space:]]+[a-zA-Z]/{c++; if (c==2) {sub(/^[[:space:]]+/, ""); print; exit}}' "$f")
        fi
        echo "| [$b](./cmds/$b.txt) | $desc |"
    done
} > "$OUT/INDEX.md"

echo
echo "完成："
echo "  $OUT/cmds/     $(ls "$OUT/cmds" | wc -l) 个命令手册"
echo "  $OUT/rules/    $(ls "$OUT/rules" | wc -l) 个目录"
echo "  $OUT/goals/    $(ls "$OUT/goals" | wc -l) 个 goal 文件"
echo "  $OUT/INDEX.md"
du -sh "$OUT"
