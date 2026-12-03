# Copyright (c) Atrenta, Inc.

use SpyGlass;

spyLoadSharedRuleObject("CAPI_LE");

$msg = "checking LE functionality through Objects";
spyRegisterRule("Verilog+VHDL", "checkLeFlowInObjects", "",  "", "leFlowInObjects", "Info","$msg", 10, "", 1);

1;

