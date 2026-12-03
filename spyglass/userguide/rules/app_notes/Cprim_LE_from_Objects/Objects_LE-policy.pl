# Copyright (c) Atrenta, Inc.

use SpyGlass;
use SpyGlass::Objects;

##########################################################################
# test_case specific values...for testing purpose only #
##########################################################################
$net_1_event = "1010";
$net_2_event = "0011";
$net_1_name  = "test.a";
$net_2_name  = "test.b";

#--------------------------------------------------------------------------
# Library required for simEvaluateInit/simEvaluate APIs
#--------------------------------------------------------------------------
spyLoadSharedRuleObject("libCoreRules");

#--------------------------------------------------------------------------
#
# Add event "1010" to test.a and "0011" to test.b
#
#--------------------------------------------------------------------------
sub event { 
  my $net = shift; 
  if($net->name eq "test.a") {
    printf("\n========================================================\n");
    printf("    SpyGlass Objects Based Rules Report\n");
    printf("========================================================\n");
    printf("    Setting Event %s on %s\n",$net_1_event,$net_1_name);
    $net->event($net_1_event);
  }
  if($net->name eq "test.b") {
    printf("    Setting Event %s on %s\n",$net_2_event,$net_2_name);
    $net->event($net_2_event);
  }
  return 1; 
}
#--------------------------------------------------------------------------
# setting watch on all flatnets 
#--------------------------------------------------------------------------
sub watch { 
  my $flat_net = shift; 
  printf("    Setting Watch on %s\n",$flat_net->name);
  $flat_net->watch ;
  return 1; 
} 
#--------------------------------------------------------------------------
# Evaluation of events...actual simulation
# The  istate=X  argument initializes the design with  'X'
#--------------------------------------------------------------------------
$first_time = 1;
sub getwatch { 
  my $net = shift; 
  if( $first_time == 1) {
      printf("    Printing Watch Values of all nets ...\n");
      $first_time = 0;
  }    
  printf("    %s : %s\n",$net->name,$net->getwatch);
    return 1; 
} 
#--------------------------------------------------------------------------
# Calling 'setEvent', 'setWatch', 'simulate' and 'getWatch' in that order #
#--------------------------------------------------------------------------
spyRegisterRule("Verilog+VHDL", "setEvent","", "Objects_Init", "Objects","Info", 
                "%s" , 1,  "event flatnets", 1);
spyRegisterRule("Verilog_VHDL", "setWatch", "", "Objects_Init", "Objects",
                 "Info", $msg, 1, "watch flatnets",1);
#@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
#                           WARNING !!!!!!!                                 @
#@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
# "simEvaluate" WILL STORE THE FINAL STATE AFTER SIMULATION ON "state2" VALUE
# OF EACH FLAT NET ... HENCE IF YOU ARE USING "state2" VALUE OF FLAT NETS
# AFTER THIS RULE, BEWARE !!! 
#@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
spyRegisterRule("Verilog_VHDL", "simulate","", "simEvaluateInit", "simEvaluate",
                 "Info" ,  "%s" , 1,  "null istate=X", 1);
spyRegisterRule("Verilog_VHDL", "getWatch","","Objects_Init", "Objects","Info",
                "%s" , 1,  "getwatch flatnets" , 1);
#--------------------------------------------------------------------------

1;

