# Copyright (c) Atrenta Inc.

use SpyGlass;

##############################################################################
#                          BUS MERGE SAMPLE RULES
##############################################################################

spyLoadSharedRuleObject("libnom_BusMergeRules");

$msg_one_way = "Inferred flop for signal '%s' with clock signal '%s'";

=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
InfoFFOneWay Verilog SpyGlass
*
Provides information about the flops in the design.
*
This rule provides information about the following flop terminals.
  1) Q Terminal
  2) The Clock Terminal
=cut++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

spyRegisterRule("Verilog", "InfoFFOneWay", "",  "", "vsInferFFOneWay", "Info", $msg_one_way, 10, "", 1);

=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
BusMergedInfoFFOneWay Verilog SpyGlass
*
Provides merged(using the bus_merge APIs) information about the flops in the design.
*
This rule provides information about the following flop terminals.
  1) Q Terminal
  2) The Clock Terminal
=cut++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


spyRegisterRule("Verilog", "BusMergedInfoFFOneWay", "",  "", "vsInferFFWithOneWayBusMerge", "Info", $msg_one_way, 10, "", 1);

$msg_two_way = "Inferred instance for signal '%s', with data '%s' and clock signal '%s'";

=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
InfoFFTwoWay Verilog SpyGlass
*
Provides information about the flops in the design.
*
This rule provides information about the following flop terminals.
  1) Q Terminal
  2) The Data Terminal
  3) The Clock Terminal
=cut++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

spyRegisterRule("Verilog", "InfoFFTwoWay", "",  "", "vsInferFFTwoWay", "Info", $msg_two_way, 10, "", 1);

=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
BusMergedInfoFFTwoWay Verilog SpyGlass
*
Provides merged(using the bus_merge APIs) information about the flops in the design.
*
This rule provides information about the following flop terminals.
  1) Q Terminal
  2) The Data Terminal
  3) The Clock Terminal
=cut++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

spyRegisterRule("Verilog", "BusMergedInfoFFTwoWay", "",  "", "vsInferFFWithTwoWayBusMerge", "Info", $msg_two_way, 10, "", 1);


1;

