#!/bin/sh
# =============================================================================
# make_shadow_home.sh -- 无 root 权限时让 SpyGlass 加载自建 policy
# -----------------------------------------------------------------------------
# SpyGlass (X-2025.06 console 流程) 只从 "$SPYGLASS_HOME/policies/<name>" 扫描
# policy, set_option I 不会影响 policy 发现. 如果 $SPYGLASS_HOME 不可写
# (装的 /opt/synopsys 属 root), 就用这个脚本搭一个 "影子 home":
#
#   shadow/
#     bin/          真实拷贝 (启动脚本要靠 $0 推导 SPYGLASS_HOME)
#     policies/     真目录, 里面软链全部原 policy + 软链我们的 gnaming
#     其它条目      全部软链到真实安装
#
# 之后用 "<shadow>/bin/spyglass" 启动即可, 只多了几十个软链, 不占空间.
#
# 用法:
#   tools/make_shadow_home.sh [shadow_dir]
#   默认 shadow_dir = $HOME/sgshadow-gnaming
# =============================================================================
set -eu

: "${SPYGLASS_HOME:?请先加载 EDA 环境 (SPYGLASS_HOME 未设置)}"

ROOT=$(cd "$(dirname "$0")/.." && pwd)
SHADOW=${1:-$HOME/sgshadow-gnaming}

echo "SPYGLASS_HOME = $SPYGLASS_HOME"
echo "shadow home   = $SHADOW"

rm -rf "$SHADOW"
mkdir -p "$SHADOW/bin" "$SHADOW/policies"

# --- 顶层条目: bin / policies 单独处理, 其余软链 -----------------------------
for f in "$SPYGLASS_HOME"/* "$SPYGLASS_HOME"/.[a-zA-Z]*; do
    [ -e "$f" ] || continue
    b=$(basename "$f")
    case "$b" in
        bin|policies) continue ;;
    esac
    ln -s "$f" "$SHADOW/$b"
done

# --- bin: 必须是真目录 (脚本用 pwd -P 推导 home), 内容整体拷贝 --------------
cp -a "$SPYGLASS_HOME/bin/." "$SHADOW/bin/"

# --- policies: 每个官方 policy 软链过来 -------------------------------------
for d in "$SPYGLASS_HOME"/policies/*; do
    [ -e "$d" ] || continue
    ln -s "$d" "$SHADOW/policies/$(basename "$d")"
done
# order 文件用来固定 policy 运行顺序; 上面的循环已经把它软链过来了
if [ -f "$SPYGLASS_HOME/policies/order" ] && [ ! -e "$SHADOW/policies/order" ]; then
    cp "$SPYGLASS_HOME/policies/order" "$SHADOW/policies/order"
fi

# --- 我们的 policy: 软链, 保证改代码后无需重建 ------------------------------
ln -s "$ROOT/policy/gnaming" "$SHADOW/policies/gnaming"

echo
echo "完成. 用法:"
echo "  $SHADOW/bin/spyglass -batch -project <prj> -goals lint/lint_rtl"
echo "或直接用 tools/run_sg.sh (它会自动处理)"
