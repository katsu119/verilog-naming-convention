# Copyright (c) Atrenta, Inc.

use SpyGlass;

spyLoadSharedRuleObject("libbp_example");


####################################################################################
$msg = "dummy";
spyRegisterRule(
    "$spyglass_language", "bp_exampleRule", "",
    "", "bpExampleRule", 
    "Info", "$msg", 10, "", 1
    );
    
1;
