#!/usr/bin/env bash
# 校验 examples/google_style_examples.sv 的 lint 结果是否符合预期。
#
# 预期：每条 BAD 示例命中对应规则；GOOD 示例不产生诊断。
# 用法：./examples/run_examples.sh

set -u

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

lint="./verible/verible-verilog-lint"
config=".rules.verible_lint"
file="examples/google_style_examples.sv"

if [ ! -x "$lint" ]; then
  echo "ERROR: 找不到可执行文件 $lint" >&2
  exit 2
fi

output="$("$lint" --ruleset=none --rules_config="$config" "$file" 2>&1)"
status=$?

actual="$(printf '%s\n' "$output" \
  | grep -o '\[[a-z0-9-]*\]$' \
  | tr -d '[]' \
  | sort \
  | uniq -c \
  | awk '{print $2" "$1}' \
  | sort)"

expected="$(cat <<'EOF'
constraint-name-style 1
enum-name-style 1
explicit-parameter-storage-type 1
forbid-consecutive-null-statements 2
generate-label 1
generate-label-prefix 1
interface-name-style 1
legacy-generate-region 1
legacy-genvar-declaration 1
line-length 1
macro-name-style 1
module-begin-block 1
parameter-name-style 1
parameter-type-name-style 1
positive-meaning-parameter-name 1
signal-name-style 1
struct-union-name-style 1
typedef-enums 1
typedef-structs-unions 1
v2001-generate-begin 1
EOF
)"

if [ "$status" -eq 0 ]; then
  echo "FAIL: 预期存在 BAD 示例的违规，但 lint 返回 0" >&2
  exit 1
fi

if [ "$actual" = "$expected" ]; then
  echo "PASS: 预期规则命中数与实际一致（共 $(printf '%s\n' "$expected" | awk '{s+=$2} END {print s}') 条诊断）"
  exit 0
fi

echo "FAIL: lint 结果与预期不一致" >&2
echo "" >&2
echo "--- 预期 ---" >&2
printf '%s\n' "$expected" >&2
echo "" >&2
echo "--- 实际 ---" >&2
printf '%s\n' "$actual" >&2
echo "" >&2
echo "--- 原始输出 ---" >&2
printf '%s\n' "$output" >&2
exit 1
