################################################################################
# POLICY          : gnaming
# FILE            : gnaming-policy.pl
# PURPOSE         : Google Verilog Style Guide "命名约定" (Chapter: Naming) 的
#                   SpyGlass 自定义检查规则集.
#
# 载入方式        : 见 ../README.md
#   1) policy 目录必须出现在 SpyGlass 的 policy 搜索路径下
#      (即 $SPYGLASS_HOME/policies/gnaming 或影子 home 下的同名目录);
#   2) 工程里 addpolicy <goal> gnaming ;
#   3) set_goal_option addrules <规则名> 逐条打开 (或整组打开, 见 README).
#
# 本 policy 只做 "命名" 相关检查, 不重复 lint/morelint/starc 已有的
# 语法/综合/时序检查.
################################################################################
package gnaming;

use spyglass;
use SpyGlass;

my $polVersion = "SpyGlass_vX-2025.06";
my $need       = "SpyGlass_vX-2025.06";

spyRegisterPolicy(
    "gnaming", $polVersion,
    "Google Verilog Style Guide naming convention checks (lower_snake_case, "
  . "UpperCamelCase parameters, _n/_p/_d/_next/fixed-point suffixes, "
  . "positive-enable naming, clock/reset naming).",
    $need, "", "", "", "", "", "", "", "", "", "", {}, "-abstract=yes");

################################################################################
#  Severity 定义
#    Rule      -> ERROR     命名硬约定 (违反即需要改代码)
#    Guideline -> WARNING   命名建议 (例如测试模块后缀)
################################################################################
spyRegisterSeverity("gnaming", "Rule",      "ERROR",   -1, "");
spyRegisterSeverity("gnaming", "Guideline", "WARNING", -1, "");

################################################################################
#  配置文件定位: 优先 $GNV_CFG, 其次 policy 目录, 最后 $SPYGLASS_HOME 默认路径
################################################################################
sub gnvFindCfg {
    my @cand;
    push @cand, $ENV{GNV_CFG} if defined $ENV{GNV_CFG} && $ENV{GNV_CFG} ne "";
    my $here = $INC{"gnaming-policy.pl"};
    if (defined $here && $here ne "") {
        $here =~ s{/[^/]+$}{};
        push @cand, "$here/gnaming.cfg";
    }
    push @cand, "$ENV{SPYGLASS_HOME}/policies/gnaming/gnaming.cfg"
        if defined $ENV{SPYGLASS_HOME};
    foreach my $c (@cand) {
        return $c if -r $c;
    }
    return "";
}

require "gnaming-rules.pl";

1;
