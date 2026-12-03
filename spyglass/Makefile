# =============================================================================
# SpyGlass 命名约束 (gnaming policy) 的日常入口
#   环境: 需要已加载 EDA 环境 (SPYGLASS_HOME), 在 eda-2025 容器里跑
# =============================================================================
SHELL      := /bin/sh
SG_SHADOW  ?= $(HOME)/sgshadow-gnaming
export GNV_SG_HOME := $(SG_SHADOW)

.PHONY: help setup test demo native docs clean report distclean

help:
	@echo "SpyGlass 命名约束 (gnaming) — 常用目标"
	@echo ""
	@echo "可用目标:"
	@echo "  make setup     建立影子 SPYGLASS_HOME (无 root 时加载自建 policy 用)"
	@echo "  make test      跑 4 个语料 case 并和 tests/expected.tsv 比对"
	@echo "  make demo      只跑 SystemVerilog BAD 语料, 打印违规摘要"
	@echo "  make native    纯约束路线 (openmore + set_parameter, 无 Perl) 对照跑一遍"
	@echo "  make docs      重新导出 userguide/ (命令手册/规则接口/goal 定义)"
	@echo "  make report    列出已有报告"
	@echo "  make clean     删掉 work/ (SpyGlass 中间产物)"
	@echo "  make distclean clean + 删掉 reports/ 和影子 home"

setup:
	./tools/make_shadow_home.sh $(SG_SHADOW)

test:
	./tests/run_tests.sh

demo: 
	./tools/run_sg.sh -n demo_bad -t NamingOverviewBad \
		-F tests/lists/sv_bad.f -L sv -A || true
	@echo ""
	@echo "== 违规摘要 =="
	@./tests/count_violations.sh demo_bad

native:
	./tools/run_native.sh -n sv_bad -t NamingOverviewBad \
		-F tests/lists/sv_bad.f -L sv -A || true
	@echo ""
	@echo "== 纯约束路线命中 =="
	@awk '$$1 ~ /^\[/ && $$2 !~ /^(WarnAnalyzeBBox|DetectTopDesignUnits|ElabSummary|checkSGDC)/ { print $$2 }' \
		reports/native_sv_bad.rpt | sort | uniq -c | sort -rn

docs:
	./tools/export_docs.sh

report:
	@ls -l reports 2>/dev/null || echo "还没有报告, 先跑 make test / make demo"

clean:
	rm -rf work

distclean: clean
	rm -rf reports $(SG_SHADOW)
