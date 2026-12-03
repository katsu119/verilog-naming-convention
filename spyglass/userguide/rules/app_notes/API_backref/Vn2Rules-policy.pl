# Copyright (c) Atrenta, Inc.

use SpyGlass;

spyLoadSharedRuleObject("libVn2Rules");


$msg = "dummy";
spyRegisterRule("Verilog", "testVn2APIs", "testVn2APIs",  "", "testVn2APIs", "Info","$msg", 10, "", 1);

1;

