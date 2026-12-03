#!/usr/bin/env bash
# Google Verilog Style Guide —— 手工/半自动条目的正反例语料检查
#
# 用途：
#   * 验证所有 .sv/.v 文件语法正确；
#   * 验证 ITEMS.tsv 中所有 M/P 条目都在某个示例文件中有 G-xxx 标记；
#   * 验证每个章节都有 SystemVerilog good/bad 文件。
#
# 本脚本不运行 SpyGlass，也不检查 SpyGlass 规则。
#
# 用法：./tests/google_guide/run_checks.sh

set -u

suite_dir="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$suite_dir/../.." && pwd)"
cd "$root"

syntax="./verible/verible-verilog-syntax"
items="tests/google_guide/ITEMS.tsv"
fail=0

echo "== syntax check =="
while IFS= read -r f; do
  if ! "$syntax" "$f" >/dev/null 2>&1; then
    echo "FAIL syntax: $f"
    fail=1
  fi
done < <(find tests/google_guide/sv tests/google_guide/v2001 -type f \( -name '*.sv' -o -name '*.v' \) | sort)
[ "$fail" -eq 0 ] && echo "ok   所有示例文件语法正确"

echo ""
echo "== chapter files =="
for dir in tests/google_guide/sv/*/; do
  ch="$(basename "$dir")"
  for v in good bad; do
    if [ ! -e "$dir/$v.sv" ]; then
      echo "FAIL 缺少 $dir/$v.sv"
      fail=1
    fi
  done
done
[ "$fail" -eq 0 ] && echo "ok   每个章节都有 SystemVerilog good/bad 文件"

echo ""
echo "== item traceability =="
total=0
covered=0
missing=""
while IFS=$'\t' read -r item chapter status title summary; do
  [ "$item" = "item" ] && continue
  total=$((total + 1))
  if grep -rq --include='*.sv' --include='*.v' "$item" tests/google_guide/sv tests/google_guide/v2001; then
    covered=$((covered + 1))
  else
    missing="$missing $item($title)"
  fi
done < "$items"
if [ -n "$missing" ]; then
  echo "FAIL 未覆盖条目：$missing"
  fail=1
else
  echo "ok   $covered/$total 条 M/P 条目都有示例标记"
fi

echo ""
echo "== mapping completeness =="
mapping="tests/google_guide/MAPPING.tsv"
missing_map=""
while IFS=$'\t' read -r item chapter status title summary; do
  [ "$item" = "item" ] && continue
  if ! awk -F '\t' -v it="$item" '$1==it {found=1} END {exit !found}' "$mapping"; then
    missing_map="$missing_map $item"
  fi
done < "$items"
if [ -n "$missing_map" ]; then
  echo "FAIL MAPPING.tsv 缺少条目：$missing_map"
  fail=1
else
  echo "ok   MAPPING.tsv 覆盖全部 M/P 条目"
fi

missing_file=""
while IFS=$'\t' read -r item chapter status title sg sb vg vb exp notes; do
  [ "$item" = "item" ] && continue
  for f in "$sg" "$sb" "$vg" "$vb"; do
    [ "$f" = "N/A" ] && continue
    path="${f%%:*}"
    [ -e "$path" ] || missing_file="$missing_file\n  $item -> $path"
  done
done < "$mapping"
if [ -n "$missing_file" ]; then
  echo -e "FAIL MAPPING.tsv 引用了不存在的文件：$missing_file"
  fail=1
else
  echo "ok   MAPPING.tsv 引用的文件都存在"
fi

echo ""
if [ "$fail" -eq 0 ]; then
  echo "PASS: Google Guide 示例语料检查通过"
  exit 0
fi
echo "FAILED"
exit 1
