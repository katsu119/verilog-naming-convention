#!/usr/bin/env bash
# Google Verilog Style Guide 测试套件
#
# 用法：
#   ./tests/google_style/run_tests.sh
#
# 检查内容：
#   1. lint/good/*.sv  -> 0 诊断
#   2. lint/bad/*.sv   -> 诊断的规则与数量必须与 lint/expected.tsv 完全一致
#   3. format/good/*.sv -> verible-verilog-format --verify 通过
#   4. format/bad/*.sv  -> 格式化结果必须与 format/expected/ 下的 golden 文件一致
#
# 依赖：./verible/ 下的可执行文件、根目录的 .rules.verible_lint 和 .verible-format.flags

set -u

suite_dir="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$suite_dir/../.." && pwd)"
cd "$root"

lint="./verible/verible-verilog-lint"
fmt="./verible/verible-verilog-format"
rules_config=".rules.verible_lint"
format_flags=".verible-format.flags,.verible-format-cli.flags"
manifest="tests/google_style/lint/expected.tsv"

fail=0
fail_details=""

record_fail() {
  fail=1
  fail_details="${fail_details}
- $1"
}

rule_counts() {
  grep -o '\[[a-z0-9-]*\]$' \
    | tr -d '[]' \
    | sort \
    | uniq -c \
    | awk '{print $2" "$1}' \
    | sort
}

echo "== lint: rule coverage =="
enabled_rules="$(grep -v '^[[:space:]]*#' "$rules_config" \
  | grep -v '^[[:space:]]*$' \
  | sed 's/=.*$//' \
  | sed 's/^[+-]//' \
  | sort -u)"
covered_rules="$(awk -F '\t' '!/^#/ && NF >= 3 {print $2}' "$manifest" | sort -u)"
missing_rules="$(comm -23 <(printf '%s\n' "$enabled_rules") <(printf '%s\n' "$covered_rules"))"
unexpected_rules="$(comm -13 <(printf '%s\n' "$enabled_rules") <(printf '%s\n' "$covered_rules"))"

if [ -n "$missing_rules" ]; then
  record_fail "以下已启用规则没有 bad 夹具：\n$missing_rules"
  echo "FAIL 缺少夹具：$(printf '%s' "$missing_rules" | tr '\n' ' ')"
else
  echo "ok   所有 $(printf '%s\n' "$enabled_rules" | grep -c .) 条启用规则都有 bad 夹具"
fi
if [ -n "$unexpected_rules" ]; then
  record_fail "expected.tsv 中出现未启用的规则：\n$unexpected_rules"
  echo "FAIL 未启用规则出现在 manifest：$(printf '%s' "$unexpected_rules" | tr '\n' ' ')"
fi

echo ""
echo "== lint: good files (expect 0 diagnostics) =="
for f in tests/google_style/lint/good/*.sv; do
  [ -e "$f" ] || continue
  out="$("$lint" --ruleset=none --rules_config="$rules_config" "$f" 2>&1)"
  status=$?
  rel="${f#tests/google_style/}"
  if [ "$status" -ne 0 ] || [ -n "$out" ]; then
    record_fail "$rel 预期 0 诊断，实际退出码 $status：\n$out"
    echo "FAIL $rel"
  else
    echo "ok   $rel"
  fi
done

echo ""
echo "== lint: bad files (expect rules from expected.tsv) =="
for f in tests/google_style/lint/bad/*.sv; do
  [ -e "$f" ] || continue
  rel="${f#tests/google_style/}"
  out="$("$lint" --ruleset=none --rules_config="$rules_config" "$f" 2>&1)"
  status=$?
  actual="$(printf '%s\n' "$out" | rule_counts)"
  expected="$(awk -F '\t' -v file="$rel" '$1==file {print $2" "$3}' "$manifest" | sort)"

  if [ -z "$expected" ]; then
    record_fail "$rel 在 expected.tsv 中没有预期条目"
    echo "FAIL $rel (no manifest entry)"
    continue
  fi

  if [ "$actual" = "$expected" ]; then
    echo "ok   $rel"
  else
    record_fail "$rel 规则命中不一致\n--- expected ---\n$expected\n--- actual (exit $status) ---\n$actual\n--- output ---\n$out"
    echo "FAIL $rel"
  fi
done

echo ""
echo "== format: good files (expect --verify success) =="
for f in tests/google_style/format/good/*.sv; do
  [ -e "$f" ] || continue
  out="$("$fmt" --flagfile="$format_flags" --verify "$f" 2>&1)"
  status=$?
  rel="${f#tests/google_style/}"
  if [ "$status" -eq 0 ]; then
    echo "ok   $rel"
  else
    record_fail "$rel 预期已格式化，实际需要格式化：\n$out"
    echo "FAIL $rel"
  fi
done

echo ""
echo "== format: bad files (expect golden output) =="
for f in tests/google_style/format/bad/*.sv; do
  [ -e "$f" ] || continue
  base="$(basename "$f")"
  rel="${f#tests/google_style/}"
  expected="tests/google_style/format/expected/$base"
  tmp="$(mktemp)"

  if ! "$fmt" --flagfile="$format_flags" "$f" > "$tmp" 2>/dev/null; then
    record_fail "$rel 格式化失败"
    echo "FAIL $rel (formatter error)"
    rm -f "$tmp"
    continue
  fi

  if [ ! -e "$expected" ]; then
    record_fail "$rel 缺少 golden 文件 $expected"
    echo "FAIL $rel (missing golden)"
    rm -f "$tmp"
    continue
  fi

  if diff -u "$expected" "$tmp" >/dev/null 2>&1; then
    echo "ok   $rel"
  else
    record_fail "$rel 与 golden 不一致：\n$(diff -u "$expected" "$tmp")"
    echo "FAIL $rel (diff)"
  fi
  rm -f "$tmp"
done

echo ""
echo "== format: option behavior =="
# --verify 对未格式化文件应返回 1
bad_sample="tests/google_style/format/bad/basic_indent_spacing.sv"
"$fmt" --flagfile="$format_flags" --verify "$bad_sample" >/dev/null 2>&1
if [ $? -eq 1 ]; then
  echo "ok   --verify 对未格式化文件返回 1"
else
  record_fail "--verify 对未格式化文件的退出码不是 1"
  echo "FAIL --verify"
fi

# failsafe_success=false：语法错误应返回非零
tmp_bad="$(mktemp)"
printf 'module broken(\n' > "$tmp_bad"
"$fmt" --flagfile="$format_flags" "$tmp_bad" >/dev/null 2>&1
if [ $? -ne 0 ]; then
  echo "ok   语法错误时 formatter 返回非零"
else
  record_fail "语法错误时 formatter 返回 0，failsafe_success 配置可能未生效"
  echo "FAIL failsafe_success"
fi
rm -f "$tmp_bad"

echo ""
if [ "$fail" -eq 0 ]; then
  echo "PASS: Google Style 测试套件全部通过"
  exit 0
fi

echo "FAILED:"
printf '%b\n' "$fail_details"
exit 1
