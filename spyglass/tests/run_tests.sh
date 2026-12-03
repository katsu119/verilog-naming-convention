#!/bin/sh
# =============================================================================
# run_tests.sh -- gnaming policy 的回归测试
# -----------------------------------------------------------------------------
# 跑 4 个 case (SystemVerilog / Verilog-2001 各一对 GOOD/BAD 语料), 然后用
# tests/expected.tsv 逐条比对每条规则的命中数, 并要求 GOOD 语料 0 违规.
#
# 前置:
#   1) EDA 环境已加载 (SPYGLASS_HOME 可用);
#   2) 已建立影子 home: tools/make_shadow_home.sh  (或已把 policy 装进
#      $SPYGLASS_HOME/policies/gnaming).
#
# 用法:
#   ./tests/run_tests.sh            # 跑全部
#   KEEP=1 ./tests/run_tests.sh     # 保留 work/ 中间产物
# =============================================================================
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

: "${GNV_SG_HOME:=$HOME/sgshadow-gnaming}"
export GNV_SG_HOME

if [ ! -x "$GNV_SG_HOME/bin/spyglass" ]; then
    echo "找不到影子 home: $GNV_SG_HOME"
    echo "  先跑: ./tools/make_shadow_home.sh $GNV_SG_HOME"
    exit 2
fi

# case 表: name|top|filelist|lang
CASES="
sv_good|naming_overview_good|tests/lists/sv_good.f|sv
sv_bad|NamingOverviewBad|tests/lists/sv_bad.f|sv
v_good|naming_overview_good|tests/lists/v_good.f|v2001
v_bad|NamingOverviewBad|tests/lists/v_bad.f|v2001
"

ACTUAL="$ROOT/work/actual.tsv"
mkdir -p "$ROOT/work"
: > "$ACTUAL"

echo "== 运行 case =="
echo "$CASES" | while IFS='|' read -r name top flist lang; do
    [ -z "$name" ] && continue
    printf '   %-8s ' "$name"
    if ./tools/run_sg.sh -n "$name" -t "$top" -F "$flist" -L "$lang" -A \
            > "work/$name.run.log" 2>&1; then
        echo "ok"
    else
        rc=$?
        # SpyGlass 在有 error 级违规时返回非 0, 这里只记录不算失败
        echo "ok (exit=$rc, 有违规属正常)"
    fi
    ./tests/count_violations.sh "$name" | awk -v c="$name" '{ print c"\t"$1"\t"$2 }' >> "$ACTUAL"
done

echo
echo "== 比对 tests/expected.tsv =="
fail=0

# 1) GOOD 语料必须 0 违规
for c in sv_good v_good; do
    n=$(awk -v c="$c" '$1 == c { s += $3 } END { print s + 0 }' "$ACTUAL")
    if [ "$n" -eq 0 ]; then
        echo "   ok   $c: 0 违规"
    else
        echo "   FAIL $c: 期望 0, 实际 $n"
        fail=1
    fi
done

# 2) 逐条比对
EXPECTED="$ROOT/tests/expected.tsv"
TMP_EXP=$(mktemp)
TMP_ACT=$(mktemp)
grep -v '^#' "$EXPECTED" | grep -v '^$' | sort > "$TMP_EXP"
sort "$ACTUAL" > "$TMP_ACT"

if diff -u "$TMP_EXP" "$TMP_ACT" > "$ROOT/work/expected.diff"; then
    echo "   ok   所有 (case, rule) 命中数与 expected.tsv 一致"
else
    echo "   FAIL 命中数不一致, 见 work/expected.diff :"
    sed 's/^/        /' "$ROOT/work/expected.diff" | head -30
    fail=1
fi
rm -f "$TMP_EXP" "$TMP_ACT"

[ "${KEEP:-0}" = "1" ] || true

echo
if [ "$fail" -eq 0 ]; then
    echo "PASS: gnaming 回归测试全部通过"
else
    echo "FAIL: 有不符合预期的项"
fi
exit "$fail"
