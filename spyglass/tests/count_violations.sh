#!/bin/sh
# =============================================================================
# count_violations.sh -- 统计一个 case 的违规, 输出 "<rule> <count>" (已排序)
#   SpyGlass 报告 (reports/<case>.rpt) 里的 GNV_ 规则 + 文本检查 (reports/<case>.txt)
# =============================================================================
set -eu
case=${1:?用法: count_violations.sh <case>}
ROOT=$(cd "$(dirname "$0")/.." && pwd)

{
    if [ -f "$ROOT/reports/$case.rpt" ]; then
        awk '$1 ~ /^\[/ && $2 ~ /^GNV_/ { print $2 }' "$ROOT/reports/$case.rpt"
    fi
    if [ -f "$ROOT/reports/$case.txt" ]; then
        cut -f1 "$ROOT/reports/$case.txt" | grep '^GNV_' || true
    fi
} | sort | uniq -c | awk '{ print $2, $1 }' | sort
