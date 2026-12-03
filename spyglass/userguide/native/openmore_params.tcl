# ---------------------------------------------------------------------------
# openmore_params.tcl
#   纯约束路线: 把 openmore 自带命名规则的正则改成 Google 指南的风格
#   这里每一行都是 SpyGlass 原生命令 (set_parameter / overloadrules),
#   没有任何自定义 Perl.
#
#   参数名 -> 规则 (来自 $SPYGLASS_HOME/policies/openmore/*-prepolicy.pl):
#     signame     SigName         信号名
#     portname    PortName        端口名
#     instname    InstName        instance 名
#     paramname   ParamName       参数名
#     constname   ConstName       常量名
#     funcname    FuncName        函数名
#     varname     VarName         变量名
#     typename    TypeName        类型名
#     clkname     ClkName         时钟名
#     resetname   ResetName       复位名
#     actlowname  ActLowName      低有效名
#     triname     TriStateName    三态名
#
#   正则语法是 perl 正则 + and/or/not/xor 组合 (openmore 的 getActualRegExp),
#   必须用 Tcl 花括号 {} 包住, 否则 [a-z] 会被 Tcl 当命令替换.
# ---------------------------------------------------------------------------

# --- G-037: lower_snake_case (禁双下划线, 禁 _<数字> 结尾) ------------------
set_parameter signame   {/^[a-z][a-z0-9_]*$/ and not /__/ and not /_[0-9]+$/}
set_parameter portname  {/^[a-z][a-z0-9_]*$/ and not /__/ and not /_[0-9]+$/}
set_parameter varname   {/^[a-z][a-z0-9_]*$/ and not /__/ and not /_[0-9]+$/}
set_parameter funcname  {/^[a-z][a-z0-9_]*$/ and not /__/ and not /_[0-9]+$/}
set_parameter instname  {/^[a-z][a-z0-9_]*$/ and not /__/ and not /_[0-9]+$/ and not /^u[0-9]+$/}

# --- G-037: 参数/常量 UpperCamelCase ---------------------------------------
set_parameter paramname {/^[A-Z][A-Za-z0-9]*$/ and not /__/}
set_parameter constname {/^[A-Z][A-Za-z0-9]*$/ and not /__/}

# --- G-037: 类型名 _t / _e -------------------------------------------------
set_parameter typename  {/^[a-z][a-z0-9_]*_(t|e)$/}

# --- G-040: 时钟 / 复位 ----------------------------------------------------
# 参数照指南写好了, 但实测**不生效**: openmore 的 ClkName / ResetName 用的是
# vnClkName / vnReset 这类 netlist primitive, 依赖 SpyGlass 自己的时钟/复位
# 识别, 而且只在 "Verilog+vhdl" 语言模式下注册 (OpenMORE-mixed.pl).
# 纯 Verilog 跑 lint+openmore 时, 即使 SGDC 里声明了 clock/reset, 这两条规则
# 也不会产生违规 —— 这正是"纯约束路线"的覆盖风险, 见 02 文档第 4 节.
# set_parameter clkname   {/^clk(_[pn])?$/ or /^[a-z][a-z0-9_]*_clk(_[pn])?$/}
# set_parameter resetname {/^rst$/ or /^arst$/ or /^[a-z][a-z0-9_]*_(rst|arst)(_n)?$/}
# set_parameter actlowname {/_n$/}

# --- G-038: 正向使能 (只能靠"名字里不许出现这些词"近似) --------------------
# openmore 没有"禁止前缀"参数, 所以这一条纯约束做不到, 见 02 文档.

# --- 严重度: 把命名类规则从 Guideline(WARNING) 提到 Error -------------------
# (OpenMORE 这些规则默认是 Guideline)
set_goal_option overloadrules SigName+severity=Error
set_goal_option overloadrules PortName+severity=Error
set_goal_option overloadrules InstName+severity=Error
set_goal_option overloadrules ParamName+severity=Error
set_goal_option overloadrules ConstName+severity=Error
set_goal_option overloadrules FuncName+severity=Error
set_goal_option overloadrules VarName+severity=Error
set_goal_option overloadrules TypeName+severity=Error

# --- 只跑这几条 (openmore 还有几百条别的规则) ------------------------------
set_goal_option rules SigName PortName VarName InstName ParamName ConstName \
    FuncName TypeName
