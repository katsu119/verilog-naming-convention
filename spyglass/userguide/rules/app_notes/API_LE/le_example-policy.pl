# Copyright (c) Atrenta, Inc.

use SpyGlass;

spyLoadSharedRuleObject("lible_example");

$lastcycle = -1;
sub le_perl_func {
    my $obj = shift;
    my $cycle = shift;
    my $state = shift;
    my $nextstate = shift;
    print "       ----------------------- Cycle $cycle ------------------------\n" if $cycle != $lastcycle;
    print "         NETNAME            Previous State       Current State\n" if $cycle != $lastcycle;
    $lastcycle = $cycle;
    printf "        %-25s %s \t\t      %s\n", $obj->name, $state, $nextstate;

    return 1;
}


####################################################################################
$msg = "dummy";
spyRegisterRule(
    "$spyglass_language", "le_exampleRule1", "",
    "", "leExampleRule1", 
    "Info", "$msg", 10, "", 1
    );
$msg = "dummy";
spyRegisterRule(
    "$spyglass_language", "le_exampleRule2", "",
    "", "leExampleRule2", 
    "Info", "$msg", 10, "", 1
    );
spyRegisterRule(
    "$spyglass_language", "le_exampleRuleWithPerlCallBack", "",
    "", "leExampleRuleWithPerlCallBack",
    "Info", "$msg", 10, "", 1
    );
$msg = "dummy";
spyRegisterRule(
    "$spyglass_language", "le_exampleRuleWithCCallBack", "",
    "", "leExampleRuleWithCCallBack",
    "Info", "$msg", 10, "", 1
    );
    
1;
