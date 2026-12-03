#!/bin/sh
# =============================================================================
# run_native.sh -- "纯约束" 路线：不写任何 Perl, 只用 SpyGlass 自带命名规则
# -----------------------------------------------------------------------------
# 用 openmore policy 自带的命名规则 (SigName/PortName/InstName/ParamName/
# ClkName/ResetName/ActLowName/TypeName/ConstName/VarName/FuncName),
# 通过 set_parameter 把它们的正则改成 Google 指南的风格, 再用 overloadrules
# 把严重度提到 Error.
#
# 这是"只用约束"能达到的上限 —— 详细对比见 userguide/02-rule-vs-constraint.md
#
# 用法: tools/run_native.sh -n <case> -t <top> -F <filelist> [-L sv|v2001] [-A]
# =============================================================================
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
CASE=""
TOP=""
FLIST=""
LANG="sv"
ALLTOP="no"
SGDC=""

while [ $# -gt 0 ]; do
    case "$1" in
        -n) CASE=$2; shift 2 ;;
        -t) TOP=$2; shift 2 ;;
        -F) FLIST=$2; shift 2 ;;
        -L) LANG=$2; shift 2 ;;
        -A) ALLTOP="yes"; shift 1 ;;
        -S) SGDC=$2; shift 2 ;;
        -h|--help) sed -n '2,16p' "$0"; exit 0 ;;
        *) echo "未知参数: $1" >&2; exit 2 ;;
    esac
done
[ -n "$CASE" ] && [ -n "$TOP" ] && [ -n "$FLIST" ] || { echo "缺 -n/-t/-F" >&2; exit 2; }

if [ -n "${GNV_SG_HOME:-}" ] && [ -x "$GNV_SG_HOME/bin/spyglass" ]; then
    SG="$GNV_SG_HOME/bin/spyglass"
else
    SG="${SPYGLASS_HOME:?}/bin/spyglass"
fi

case "$LANG" in
    sv)     LANG_OPTS="set_option enableSV09 yes
set_option enableSV12 yes
set_option language_mode mixed" ;;
    v2001)  LANG_OPTS="set_option enableSV no
set_option enableSV09 no
set_option enableSV12 no
set_option language_mode verilog" ;;
esac

WORK="$ROOT/work/native_$CASE"
rm -rf "$WORK"; mkdir -p "$WORK" "$ROOT/reports"

ABSFLIST="$WORK/design.f"
: > "$ABSFLIST"
while IFS= read -r line; do
    [ -z "$line" ] && continue
    case "$line" in \#*) continue ;; esac
    case "$line" in /*) echo "$line" >> "$ABSFLIST" ;; *) echo "$ROOT/$line" >> "$ABSFLIST" ;; esac
done < "$FLIST"

PRJ="$WORK/native_$CASE.prj"
{
    echo "# 自动生成: tools/run_native.sh  纯约束路线 (openmore + set_parameter)"
    echo "$LANG_OPTS"
    [ "$ALLTOP" = "yes" ] || echo "set_option top $TOP"
    echo "read_file -type sourcelist $ABSFLIST"
    if [ -n "$SGDC" ]; then
        case "$SGDC" in /*) echo "read_file -type sgdc $SGDC" ;; *)
            echo "read_file -type sgdc $ROOT/$SGDC" ;; esac
    fi
    echo "current_methodology \$::env(SPYGLASS_HOME)/GuideWare/latest/block/rtl_handoff"
    echo "define_goal naming_native -policy { lint openmore } {"
    cat "$ROOT/userguide/native/openmore_params.tcl"
    echo "}"
    if [ "$ALLTOP" = "yes" ]; then
        echo "current_goal naming_native -alltop"
    else
        echo "current_goal naming_native"
    fi
} > "$PRJ"

set +e
( cd "$WORK" && timeout 3600 "$SG" -batch -project "native_$CASE.prj" -goals naming_native ) \
    > "$WORK/spyglass.out" 2>&1
RC=$?
set -e

RPT=$(find "$WORK" -name moresimple.rpt -printf '%T@ %p\n' 2>/dev/null \
        | sort -n | tail -1 | cut -d' ' -f2-)
if [ -n "$RPT" ]; then
    cp "$RPT" "$ROOT/reports/native_$CASE.rpt"
    echo "==> report: $ROOT/reports/native_$CASE.rpt"
fi
echo "==> exit=$RC"
grep -E "Reported Messages|abnormal|ERROR \[" "$WORK/spyglass.out" | tail -6 || true
exit $RC
