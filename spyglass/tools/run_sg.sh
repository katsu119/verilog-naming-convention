#!/bin/sh
# =============================================================================
# run_sg.sh -- 用 gnaming policy 跑 SpyGlass 的统一入口
# -----------------------------------------------------------------------------
# 用法:
#   tools/run_sg.sh -n <case> -t <top> -F <filelist> [-L sv|v2001] [-A]
#
#   -n  case 名 (决定 work/<case>/ 与 reports/<case>.rpt)
#   -t  top 模块名
#   -F  sourcelist 文件 (每行一个 HDL 路径; 相对路径按 spyglass/ 解析)
#   -L  语言: sv (默认, SystemVerilog-2012) | v2001 (Verilog-2001)
#   -A  文件里有多个互不实例化的 module 时, 用 -alltop 逐个展开
#   -g  自定义 goal 名, 默认 gnaming_lint (必须是新名字, 不能覆盖内置 goal)
#   -x  额外 prj 片段文件 (追加在 goal 定义之后)
#   -S  设计约束文件 (.sgdc: clock / reset / set_case_analysis / waive ...)
#
# 生成的工程文件里做三件事:
#   1) define_goal <goal> -policy { lint gnaming } { set_goal_option rules ... }
#      -- 用一个只含 gnaming 规则的干净 goal, 报告里不会混进 STARC/OpenMORE 的
#         一堆 lint 噪音 (lint policy 只用来提供 veNamesLD_Init 等前置规则);
#   2) set_goal_option rules <cfg 里所有 *_enable = yes 的规则>;
#   3) 可选 -alltop.
#
# 所有中间产物都在 spyglass/work/ 下; 报告拷到 spyglass/reports/.
#
# 环境变量:
#   GNV_SG_HOME  影子 home (tools/make_shadow_home.sh 生成);
#                若已把 policy 装进 $SPYGLASS_HOME/policies/gnaming, 可不设.
#   GNV_CFG      用别的配置文件 (默认 policy/gnaming/gnaming.cfg)
# =============================================================================
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
CASE=""
TOP=""
FLIST=""
LANG="sv"
GOAL="gnaming_lint"
EXTRA=""
ALLTOP="no"
SGDC=""

while [ $# -gt 0 ]; do
    case "$1" in
        -n) CASE=$2; shift 2 ;;
        -t) TOP=$2; shift 2 ;;
        -F) FLIST=$2; shift 2 ;;
        -L) LANG=$2; shift 2 ;;
        -g) GOAL=$2; shift 2 ;;
        -x) EXTRA=$2; shift 2 ;;
        -S) SGDC=$2; shift 2 ;;
        -A) ALLTOP="yes"; shift 1 ;;
        -h|--help) sed -n '2,32p' "$0"; exit 0 ;;
        *) echo "未知参数: $1" >&2; exit 2 ;;
    esac
done

[ -n "$CASE" ]  || { echo "缺 -n <case>" >&2; exit 2; }
[ -n "$TOP" ]   || { echo "缺 -t <top>"  >&2; exit 2; }
[ -n "$FLIST" ] || { echo "缺 -F <filelist>" >&2; exit 2; }
[ -f "$FLIST" ] || { echo "filelist 不存在: $FLIST" >&2; exit 2; }

CFG="${GNV_CFG:-$ROOT/policy/gnaming/gnaming.cfg}"

# --- 选可执行文件 -----------------------------------------------------------
if [ -n "${GNV_SG_HOME:-}" ] && [ -x "$GNV_SG_HOME/bin/spyglass" ]; then
    SG="$GNV_SG_HOME/bin/spyglass"
elif [ -n "${SPYGLASS_HOME:-}" ]; then
    SG="$SPYGLASS_HOME/bin/spyglass"
else
    SG=$(command -v spyglass || true)
fi
[ -n "$SG" ] && [ -x "$SG" ] || { echo "找不到 spyglass 可执行文件" >&2; exit 2; }

# --- 语言选项 ---------------------------------------------------------------
case "$LANG" in
    sv)
        LANG_OPTS="set_option enableSV yes
set_option enableSV09 yes
set_option enableSV12 yes
set_option enableSVA yes
set_option language_mode mixed"
        ;;
    v2001)
        LANG_OPTS="set_option enableSV no
set_option enableSV09 no
set_option enableSV12 no
set_option language_mode verilog"
        ;;
    *) echo "-L 只支持 sv|v2001" >&2; exit 2 ;;
esac

# --- 从 cfg 推导 addrules 所需的规则清单 ------------------------------------
# 只有 *_enable = yes 的规则才会被 policy 注册; 文本检查器承接的两条
# (textcheck_rules) 不注册, 必须剔除, 否则 SpyGlass 报 unknown rule.
TEXT_ONLY=$(awk '/^[[:space:]]*textcheck_rules/ { sub(/#.*/, ""); sub(/^[^=]*=/, ""); print }' "$CFG")

RULES=$(awk -v skip="$TEXT_ONLY" '
    BEGIN { n = split(skip, arr, " "); for (i = 1; i <= n; i++) S[arr[i]] = 1 }
    /^[[:space:]]*#/ { next }
    /^[[:space:]]*$/  { next }
    $0 ~ /^GNV_[A-Za-z]+_enable/ {
        line = $0
        sub(/#.*/, "", line)
        split(line, kv, "=")
        k = kv[1]; v = kv[2]
        gsub(/[[:space:]]/, "", k); gsub(/[[:space:]]/, "", v)
        sub(/_enable$/, "", k)
        if (tolower(v) ~ /^(yes|true|1|on)$/ && !(k in S)) printf "%s ", k
    }' "$CFG")

WORK="$ROOT/work/$CASE"
rm -rf "$WORK"
mkdir -p "$WORK" "$ROOT/reports"

# filelist 转绝对路径 (SpyGlass 在 work/ 里启动)
ABSFLIST="$WORK/design.f"
: > "$ABSFLIST"
while IFS= read -r line; do
    [ -z "$line" ] && continue
    case "$line" in \#*) continue ;; esac
    case "$line" in
        /*) echo "$line" >> "$ABSFLIST" ;;
        *)  echo "$ROOT/$line" >> "$ABSFLIST" ;;
    esac
done < "$FLIST"

PRJ="$WORK/$CASE.prj"
{
    echo "# 自动生成: tools/run_sg.sh   case=$CASE top=$TOP lang=$LANG alltop=$ALLTOP"
    echo "# cfg: $CFG"
    echo "$LANG_OPTS"
    [ "$ALLTOP" = "yes" ] || echo "set_option top $TOP"
    echo "read_file -type sourcelist $ABSFLIST"
    if [ -n "$SGDC" ]; then
        case "$SGDC" in /*) echo "read_file -type sgdc $SGDC" ;; *)
            echo "read_file -type sgdc $ROOT/$SGDC" ;; esac
    fi
    echo "current_methodology \$::env(SPYGLASS_HOME)/GuideWare/latest/block/rtl_handoff"
    echo "define_goal $GOAL -policy { lint gnaming } {"
    echo "    set_goal_option rules $RULES"
    if [ -n "$EXTRA" ]; then
        echo "    # ---- 额外片段: $EXTRA"
        sed 's/^/    /' "$EXTRA"
    fi
    echo "}"
    if [ "$ALLTOP" = "yes" ]; then
        echo "current_goal $GOAL -alltop"
    else
        echo "current_goal $GOAL"
    fi
} > "$PRJ"

echo "==> spyglass : $SG"
echo "==> project  : $PRJ"
echo "==> 规则数   : $(printf '%s' "$RULES" | wc -w)"

set +e
( cd "$WORK" && timeout 3600 "$SG" -batch -project "$CASE.prj" -goals "$GOAL" ) \
    > "$WORK/spyglass.out" 2>&1
RC=$?
set -e

# --- 收集报告 ---------------------------------------------------------------
RPT=$(find "$WORK" -name moresimple.rpt -printf '%T@ %p\n' 2>/dev/null \
        | sort -n | tail -1 | cut -d' ' -f2-)

if [ -n "$RPT" ]; then
    cp "$RPT" "$ROOT/reports/$CASE.rpt"
    echo "==> report   : $ROOT/reports/$CASE.rpt"
else
    echo "==> 未找到 moresimple.rpt, 见 $WORK/spyglass.out"
fi

# --- 文本级检查 (文件名 / 枚举成员) ------------------------------------------
TXT="$ROOT/reports/$CASE.txt"
python3 "$ROOT/tools/check_src.py" -F "$ABSFLIST" -c "$CFG" -L "$LANG" \
    > "$TXT" 2>/dev/null || true
echo "==> textcheck: $TXT ($(grep -c . "$TXT" 2>/dev/null || echo 0) 条)"

echo "==> exit=$RC"
grep -E "Reported Messages|Total Number of Generated Messages|ERROR \[|FATAL|abnormal" \
    "$WORK/spyglass.out" | tail -12 || true

exit $RC
