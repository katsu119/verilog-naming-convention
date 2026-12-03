################################################################################
# FILE    : gnaming-rules.pl
# PURPOSE : gnaming policy 的规则注册与检查实现
#
# 每个规则都是 "veNamesLD + Perl 回调" 的形式:
#   - veNamesLD 负责把设计对象 (module/package/typedef/signal/port/...)
#     按类型送给 Perl 回调;
#   - 回调返回 1 = 合规, 返回 0 = 报违规.
#
# 覆盖的指南条目 (Google Verilog Style Guide, 命名约定 一章):
#   G-037 命名概览 (lower_snake_case / UpperCamelCase / ALL_CAPS / kCamelCase)
#   G-038 优先使用正向使能
#   G-042 低电平有效 _n
#   G-044 寄存器 _next / _le / _inc / _clear
#   G-045 延迟信号 _d / _d2 / _d3
#   G-046 定点信号 _sMpN / _uMpN
#   G-047 后缀顺序
#   + 时钟/复位命名 (clk / rst / arst), 顶层 _top, 包 _pkg, typedef _t/_e,
#     测试模块 _test, 文件名与扩展名, 枚举值 kUpperCamelCase
#
# 不覆盖 (需人工或其它工具, 见 README "已知缺口"):
#   G-039 层次一致性 (端口名 == 上层线网名)
#   G-040 多时钟域前缀
#   G-041 流水级前缀
#   G-043 差分对成对检查
################################################################################
package gnaming;

################################################################################
#  1. 读取配置
################################################################################
our %CFG;
our %CFGLIST;

sub gnvLoadCfg {
    my $f = gnaming::gnvFindCfg();
    return 0 if $f eq "";
    open(my $fh, '<', $f) or return 0;
    while (my $ln = <$fh>) {
        $ln =~ s/\r?\n\z//;
        next if $ln =~ /^\s*#/;
        next if $ln =~ /^\s*$/;
        next unless $ln =~ /^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*?)\s*$/;
        my ($k, $v) = ($1, $2);
        if (exists $CFG{$k}) {
            $CFG{$k} .= " " . $v;
            $CFGLIST{$k} = [ (@{ $CFGLIST{$k} || [] }), split(/\s+/, $v) ];
        } else {
            $CFG{$k} = $v;
            $CFGLIST{$k} = [ split(/\s+/, $v) ];
        }
    }
    close $fh;
    return 1;
}

sub cfgv {
    my ($k, $def) = @_;
    return (exists $CFG{$k} && $CFG{$k} ne "") ? $CFG{$k} : $def;
}

sub cfgl {
    my ($k, $def) = @_;
    my $v = cfgv($k, $def);
    return [ grep { $_ ne "" } split(/\s+/, $v) ];
}

sub cfg_on {
    my ($k, $def) = @_;
    my $v = lc(cfgv($k, $def));
    return 1 if $v =~ /^(yes|true|1|on)$/;
    return 0;
}

gnvLoadCfg();

# 规则开关: <Rule>_enable
sub rule_on {
    my ($rule) = @_;
    return cfg_on($rule . "_enable", "yes");
}

################################################################################
#  2. 命名基础判定
################################################################################
# lower_snake_case: 全小写字母数字 + 单下划线分隔, 不能以数字或下划线开头
sub is_snake {
    my ($n) = @_;
    return 1 if $n eq "";
    return 0 if $n =~ /__/ && cfg_on("forbid_double_underscore", "yes");
    return 0 if $n =~ /_[0-9]+\z/ && cfg_on("forbid_trailing_index", "yes");
    return 1 if $n =~ /^[a-z][a-z0-9]*(?:_[a-z0-9]+)*$/;
    return 0;
}

# UpperCamelCase, 允许 IndexedThing_5_12 形式
sub is_upper_camel {
    my ($n) = @_;
    return 0 if $n =~ /__/;
    return 1 if $n =~ /^[A-Z][A-Za-z0-9]*(?:_[0-9]+_[0-9]+)*$/;
    return 0;
}

# UPPER_SNAKE_CASE
sub is_upper_snake {
    my ($n) = @_;
    return 0 if $n =~ /__/;
    return 1 if $n =~ /^[A-Z][A-Z0-9]*(?:_[A-Z0-9]+)*$/;
    return 0;
}

# 名字长度上限
sub len_ok {
    my ($n) = @_;
    my $max = cfgv("name_max_len", "0");
    return 1 if $max !~ /^[0-9]+$/ || $max == 0;
    return length($n) <= $max ? 1 : 0;
}

# 去掉转义标识符的前导反斜杠 ( \\foo_bar )
sub strip_escape {
    my ($n) = @_;
    $n =~ s/^\\//;
    return $n;
}

################################################################################
#  3. 后缀分析 (G-044 / G-045 / G-046 / G-047)
################################################################################
# 后缀所属类别, 数字越大表示越靠外 (越靠名尾):
#   1 = 语义/单位      (_bytes, _valid, _ready, _req, _ack ...)
#   2 = 定点格式      (_s3p12 / _u4p9)
#   3 = 低电平有效    (_n)
#   4 = 差分极性      (_p)
#   5 = 时序限定      (_next, _le, _inc, _clear, _d, _d2 ...)
sub suffix_class {
    my ($t) = @_;
    return 2 if $t =~ /^[su][0-9]+p[0-9]+$/;
    return 3 if $t eq "n";
    return 4 if $t eq "p";
    return 5 if $t =~ /^(next|le|inc|clear|d[0-9]*)$/;
    return 1;
}

# 后缀顺序检查 (G-047)
#
# 指南规定的顺序: 语义/单位 -> 定点 -> 低电平有效(_n) -> 差分(_p) -> 时序。
# 实现上只对"无歧义"的颠倒报错, 因为裸 _n 既可能是低电平有效, 也可能是差分
# 对的一侧 (名字里没有 _p 时无法区分)。因此报错条件只有三种:
#   (a) 时序后缀 (_next/_d/_le/...) 后面又出现别的语义
#   (b) 定点后缀 (_s3p12) 后面又出现语义/单位
#   (c) 差分 _p 后面又出现 _n  (应为 ..._n_p? 不对: 指南要求低有效在差分之前,
#       即 foo_n_p; 出现 _p_n 就是颠倒)
sub suffix_order_ok {
    my ($n) = @_;
    my @t = split(/_/, $n);
    return 1 if @t < 2;

    my @cls = map { suffix_class($_) } @t;
    for (my $i = 0; $i < $#t; $i++) {
        my $c  = $cls[$i];
        my $tk = $t[$i];
        # (a) 时序后缀后面还跟着东西
        if ($c == 5) {
            my $rest = join("_", @t[$i + 1 .. $#t]);
            return 0 if $rest =~ /[a-z]/;      # 后面还有词
        }
        # (b) 定点后缀后面还有语义
        if ($c == 2) {
            return 0 if $cls[$i + 1] == 1 && $t[$i + 1] !~ /^[dn]$/;
        }
        # (c) _p 后面跟 _n
        if ($c == 4 && $t[$i + 1] eq "n") {
            return 0;
        }
    }
    return 1;
}

################################################################################
#  4. 规则回调
################################################################################
# ---- 模块 ---------------------------------------------------------------
sub cbModuleName {
    my ($name) = @_;
    $name = strip_escape($name);
    return 0 unless len_ok($name);
    return is_snake($name) ? 1 : 0;
}

# ---- 顶层模块: 必须带 _top ----------------------------------------------
sub cbTopName {
    my ($name) = @_;
    $name = strip_escape($name);
    my $suf = cfgv("top_suffix", "_top");
    return 1 if $suf eq "";
    return ($name =~ /\Q$suf\E\z/) ? 1 : 0;
}

# ---- 测试模块: 用 _test, 不用 _tb ---------------------------------------
sub cbTestName {
    my ($name) = @_;
    $name = strip_escape($name);
    my $legacy = cfgv("legacy_test_suffix", "_tb");
    return 1 if $legacy eq "";
    return 1 unless $name =~ /\Q$legacy\E\z/;
    return 0;   # 命中 *_tb -> 应改为 *_test
}

# ---- package: lower_snake_case + _pkg -----------------------------------
sub cbPackageName {
    my ($name) = @_;
    return 0 unless is_snake($name);
    my $suf = cfgv("package_suffix", "_pkg");
    return 1 if $suf eq "";
    return ($name =~ /\Q$suf\E\z/) ? 1 : 0;
}

# ---- typedef / 结构体 / 联合体 / 枚举类型: snake + _t / _e --------------
sub cbTypedefName {
    my ($name) = @_;
    return 0 unless is_snake($name);
    my $sufs = cfgl("typedef_suffix", "_t _e");
    foreach my $s (@$sufs) {
        return 1 if $name =~ /\Q$s\E\z/;
    }
    return 0;
}

# ---- interface: snake + _if --------------------------------------------
sub cbInterfaceName {
    my ($name) = @_;
    return 0 unless is_snake($name);
    my $suf = cfgv("interface_suffix", "_if");
    return 1 if $suf eq "";
    return ($name =~ /\Q$suf\E\z/) ? 1 : 0;
}

# ---- 信号 (wire/reg/logic/net) -----------------------------------------
sub cbSignalName {
    my ($name) = @_;
    $name = strip_escape($name);
    return 0 unless len_ok($name);
    return is_snake($name) ? 1 : 0;
}

# ---- 端口 ---------------------------------------------------------------
sub cbPortName {
    my ($name) = @_;
    $name = strip_escape($name);
    return 0 unless len_ok($name);
    return is_snake($name) ? 1 : 0;
}

# ---- instance: snake, 不能与 master 同名, 不能是 u1/inst 之类 -----------
sub cbInstanceName {
    my ($name, $type, $master) = @_;
    $name = strip_escape($name);
    return 0 unless is_snake($name);
    my $generic = cfgv("instance_generic_regex",
        '^u[0-9]+$|^u[0-9]+_[0-9]+$|^inst[0-9]*$|^insts?$');
    return 0 if $name =~ /$generic/;
    if (defined $master && $master ne "" && $master ne "0") {
        return 0 if $name eq $master;
    }
    return 1;
}

# ---- 生成块 label -------------------------------------------------------
sub cbLabelName {
    my ($name) = @_;
    return is_snake($name) ? 1 : 0;
}

# ---- genvar ------------------------------------------------------------
sub cbGenvarName {
    my ($name) = @_;
    return is_snake($name) ? 1 : 0;
}

# ---- function ----------------------------------------------------------
sub cbFunctionName {
    my ($name) = @_;
    $name = strip_escape($name);
    return is_snake($name) ? 1 : 0;
}

# ---- task --------------------------------------------------------------
sub cbTaskName {
    my ($name) = @_;
    $name = strip_escape($name);
    return is_snake($name) ? 1 : 0;
}

# ---- parameter / localparam: UpperCamelCase -----------------------------
sub cbParameterName {
    my ($name) = @_;
    return is_upper_camel($name) ? 1 : 0;
}

# ---- `define 宏: ALL_CAPS ----------------------------------------------
sub cbMacroName {
    my ($name) = @_;
    return is_upper_snake($name) ? 1 : 0;
}

# ---- 文件名 (basename) --------------------------------------------------
sub cbFileName {
    my ($path) = @_;
    my $f = $path;
    $f =~ s{.*/}{};
    my $re = cfgv("file_regex", '^[a-z][a-z0-9_]*\.(sv|svh)$');
    return 1 if $f =~ /$re/;
    return 0;
}

# ---- 正向使能 (G-038) ---------------------------------------------------
sub cbPositiveEnable {
    my ($name) = @_;
    $name = strip_escape($name);
    my $low  = lc($name);
    my $lpre = cfgl("negative_prefix", "disable no not inhibit deassert");
    foreach my $p (@$lpre) {
        return 0 if $low =~ /^\Q$p\E(_|\z)/;
    }
    my $cpre = cfgl("negative_prefix_camel", "Disable No Not Inhibit Deassert");
    foreach my $p (@$cpre) {
        return 0 if $name =~ /^\Q$p\E/;
    }
    return 1;
}

# ---- 低电平有效必须带 _n (G-042) ---------------------------------------
sub cbActiveLowName {
    my ($name) = @_;
    $name = strip_escape($name);
    my $suf = cfgv("active_low_suffix", "_n");
    return 1 if $suf eq "";
    return ($name =~ /\Q$suf\E\z/) ? 1 : 0;
}

# ---- 时钟 / 复位 (G-040) ------------------------------------------------
# 说明: veNamesLD 的 "clock"/"areset" 类型依赖 SpyGlass 自己的时钟识别,
# 在只跑 lint 的 goal 里通常识别不到 (实测 0 命中), 因此这里退一步做成
# "名字模式" 检查: 名字里出现 clk/clock/rst/reset 的, 必须符合 clk / rst /
# arst 的写法. 这样不依赖时钟推断, 结果稳定; 误报面由 cfg 的 regex 控制.
sub cbClockName {
    my ($name) = @_;
    $name = strip_escape($name);
    my $re = cfgv("clock_regex", '(^|_)clk$');
    # 时钟允许带差分极性: clk_p / clk_n
    return 1 if $name =~ /$re/;
    return 1 if $name =~ /(^|_)clk(_[pn])\z/;
    # 只有 "看起来像时钟" 的名字才报
    return 1 unless $name =~ /(^|_)(clk|clock)(_|$)/i;
    return 0;
}

sub cbResetName {
    my ($name) = @_;
    $name = strip_escape($name);
    my $re = cfgv("reset_regex", '(^|_)rst$');
    my $are = cfgv("async_reset_regex", '(^|_)arst$');

    # 允许复位名叠加 _n 以及时序后缀: rst_n_d / arst_n_next ...
    my $base = $name;
    while ($base =~ s/_(n|d[0-9]*|next|le|inc|clear)\z//) { }
    return 1 if $base =~ /$re/ || $base =~ /$are/;

    return 1 unless $name =~ /(^|_)(rst|reset|arst|nrst)(_|$)/i;
    return 0;
}

sub cbAsyncResetName {
    my ($name) = @_;
    $name = strip_escape($name);
    my $are = cfgv("async_reset_regex", '(^|_)arst$');
    # 只有明确写成 areset/async_reset 的才检查
    return 1 unless $name =~ /(^|_)(areset|async_reset)(_|$)/i;
    return ($name =~ /$are/) ? 1 : 0;
}

# ---- 定点后缀 (G-046) ---------------------------------------------------
sub cbFixedPoint {
    my ($name) = @_;
    $name = strip_escape($name);
    my $bad = cfgv("fixed_point_bad_regex",
        '_(q[0-9]+_[0-9]+|fixed_[0-9]+_[0-9]+|fix_[0-9]+_[0-9]+)$');
    return 0 if $name =~ /$bad/;
    return 1;
}


# ---- 后缀顺序 (G-047) ---------------------------------------------------
sub cbSuffixOrder {
    my ($name) = @_;
    $name = strip_escape($name);
    return suffix_order_ok($name) ? 1 : 0;
}

# ---- 枚举值 (G-037): 枚举成员必须是 kUpperCamelCase ---------------------
# veNamesLD 不提供 enum 成员对象, 这里退化为文件级文本扫描.
sub cbEnumValues {
    my ($path, $type) = @_;
    return 1 unless defined $path && -f $path && -r $path;
    return 1 if $path =~ /\.(vh|svh)\z/;

    # 注意: 不能用 local($/), 会踩到 SpyGlass 内嵌 perl 的全局状态.
    my $src = "";
    if (open(my $fh, '<', $path)) {
        while (my $ln = <$fh>) {
            last if length($src) > 4_000_000;   # 保险丝
            $src .= $ln;
        }
        close $fh;
    }
    return 1 if $src eq "";

    # 去掉注释, 避免注释里的 enum 干扰
    $src =~ s{/\*.*?\*/}{ }gs;
    $src =~ s{//[^\n]*}{ }g;

    my $re = cfgv("enum_value_regex", '^k[A-Z][A-Za-z0-9]*$');
    my $badcnt = 0;
    while ($src =~ /enum\b[^{;]*\{(.*?)\}/gs) {
        my $body = $1;
        foreach my $item (split(/,/, $body)) {
            $item =~ s/^\s+//;
            $item =~ s/\s+$//;
            next if $item eq "";
            next unless $item =~ /^([A-Za-z_][A-Za-z0-9_]*)/;
            my $nm = $1;
            $badcnt++ unless $nm =~ /$re/;
        }
    }
    return $badcnt == 0 ? 1 : 0;
}

################################################################################
#  5. 注册规则
#      参数: 规则名, 对象类型列表, 严重度, 消息, 消息参数标签, 回调, 说明
################################################################################
our @RULES;

sub add_rule {
    my ($rule, $types, $sev, $msg, $label, $cb) = @_;
    return 0 unless rule_on($rule);

    spyRegisterRule("Verilog", $rule, "", "veNamesLD_Init", "veNamesLD",
                    $sev, $msg, 2,
                    "gnaming::$cb $types -enable_dup_msg_removal", 0);

    spyRegisterRuleMessage(
        LANGUAGE     => "Verilog",
        RULE         => $rule,
        SEVERITY     => $sev,
        MESSAGETEXT  => $msg,
        MESSAGELABEL => "${rule}_ve",
        MESSAGEARG   => { "1" => "SG_STRING SG_STRING $label" });

    push @RULES, { name => $rule, types => $types, sev => $sev };
    return 1;
}

add_rule("GNV_ModuleName", "module", "Rule",
         "Module name '%1' does not follow lower_snake_case",
         "MODULE_NAME_RTL", "cbModuleName");

add_rule("GNV_TopName", "topmodule", "Guideline",
         "Top module name '%1' does not end with the configured top suffix (_top)",
         "MODULE_NAME_RTL", "cbTopName");

add_rule("GNV_TestName", "module", "Guideline",
         "Test module name '%1' uses _tb; use the _test suffix instead",
         "MODULE_NAME_RTL", "cbTestName");

add_rule("GNV_PackageName", "package", "Rule",
         "Package name '%1' does not follow lower_snake_case + _pkg",
         "MODULE_NAME_RTL", "cbPackageName");

add_rule("GNV_TypedefName", "typedef", "Rule",
         "Type name '%1' does not follow lower_snake_case + _t/_e",
         "TYPE", "cbTypedefName");

add_rule("GNV_InterfaceName", "interface", "Rule",
         "Interface name '%1' does not follow lower_snake_case + _if",
         "MODULE_NAME_RTL", "cbInterfaceName");

add_rule("GNV_SignalName", "signal", "Rule",
         "Signal name '%1' does not follow lower_snake_case",
         "SIGNAL", "cbSignalName");

add_rule("GNV_PortName", "port", "Rule",
         "Port name '%1' does not follow lower_snake_case",
         "MOD_PORT_NAME_RTL", "cbPortName");

add_rule("GNV_InstanceName", "instance", "Rule",
         "Instance name '%1' does not follow lower_snake_case (or is not descriptive)",
         "HDL_INST_NAME", "cbInstanceName");

add_rule("GNV_LabelName", "label", "Rule",
         "Generate/block label '%1' does not follow lower_snake_case",
         "BLOCK_NAME", "cbLabelName");

add_rule("GNV_GenvarName", "genvar", "Rule",
         "Genvar name '%1' does not follow lower_snake_case",
         "SIGNAL", "cbGenvarName");

add_rule("GNV_FunctionName", "function", "Rule",
         "Function name '%1' does not follow lower_snake_case",
         "SIGNAL", "cbFunctionName");

add_rule("GNV_TaskName", "task", "Rule",
         "Task name '%1' does not follow lower_snake_case",
         "SIGNAL", "cbTaskName");

add_rule("GNV_ParameterName", "parameter localparameter", "Rule",
         "Parameter/constant name '%1' does not follow UpperCamelCase (e.g. MaxRetries, IndexedThing_5_12)",
         "SIGNAL", "cbParameterName");

add_rule("GNV_MacroName", "macro", "Rule",
         "Macro name '%1' does not follow ALL_CAPS",
         "SIGNAL", "cbMacroName");

# ---------------------------------------------------------------------------
# 注意: 下面两条规则改用 tools/check_src.py 实现 (不是 SpyGlass rule).
#
# 原因: veNamesLD 的 "file" 对象没有可用位置, 一旦回调返回 0 (即真的要报违规),
# SpyGlass X-2025.06 在 "Applying waivers" 阶段 SIGSEGV; 试过 FILENAME /
# C_FILE_NAME 两种 message label, 都会崩. 而文件级检查 (文件名规则, 枚举成员
# 命名) 不需要 elaboration, 因此放到随包的文本检查器里, 配置仍读同一个
# gnaming.cfg (file_regex / enum_value_regex), 结果合并进同一份测试报告.
#
# add_rule("GNV_FileName", "file", "Guideline",
#          "File name '%1' does not match the configured file naming rule",
#          "C_FILE_NAME", "cbFileName");
# ---------------------------------------------------------------------------

add_rule("GNV_PositiveEnable", "signal port parameter localparameter", "Rule",
         "Name '%1' uses a negative/passive prefix; use positive-enable naming",
         "SIGNAL", "cbPositiveEnable");

# 说明: 低有效判定需要语义分析 (推断某根线是低有效), veNamesLD 的 "activelow"
# 类型依赖 SpyGlass 自己的推断, 在只跑 lint 的 goal 里命中极少, 因此本规则
# 默认关闭 (gnaming.cfg 里 GNV_ActiveLowSuffix_enable = no). 打开后它只对
# SpyGlass 判定为低有效的信号检查 _n 后缀.
add_rule("GNV_ActiveLowSuffix", "activelow", "Rule",
         "Active-low signal '%1' does not end with the configured _n suffix",
         "SIGNAL", "cbActiveLowName");

add_rule("GNV_ClockName", "signal port", "Rule",
         "Clock name '%1' does not match the clk naming rule (use clk or <domain>_clk)",
         "CLOCK", "cbClockName");

add_rule("GNV_ResetName", "signal port", "Rule",
         "Reset name '%1' does not match the rst naming rule (use rst / arst, optional <domain>_ prefix)",
         "SIGNAL", "cbResetName");

# 异步复位单独成条: 只在名字里出现 areset/async_reset 时检查
add_rule("GNV_AsyncResetName", "signal port", "Rule",
         "Asynchronous reset name '%1' does not match the arst naming rule",
         "SIGNAL", "cbAsyncResetName");

add_rule("GNV_FixedPointSuffix", "signal port", "Guideline",
         "Fixed-point signal '%1' does not use the _sMpN/_uMpN suffix form",
         "SIGNAL", "cbFixedPoint");

add_rule("GNV_SuffixOrder", "signal port", "Guideline",
         "Signal '%1' combines suffixes in the wrong order (semantic -> fixed-point -> _n -> _p -> _next/_d)",
         "SIGNAL", "cbSuffixOrder");

# add_rule("GNV_EnumValueName", "file", ...) -> 见 tools/check_src.py

1;
