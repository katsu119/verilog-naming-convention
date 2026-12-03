# Copyright (c) Atrenta, Inc.

use SpyGlass;

spyLoadSharedRuleObject("libold_BusMergeRules");


$msg = "Inferred flop for signal '%s' with clock signal '%s'";

spyRegisterRule("Verilog", "InfoFF", "",  "", "vnInferFF", "Info", $msg, 10, "", 1);

spyRegisterRule("Verilog", "BusMergedInfoFF", "",  "", "vnInferFFWithBusMerge", "Info", $msg, 10, "", 1);

1;

