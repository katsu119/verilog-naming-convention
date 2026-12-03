# Copyright (c) Atrenta Inc.

use spyglass;

##############################################################################
#                          BUS MERGE SAMPLE RULES
##############################################################################

spyLoadSharedRuleObject("libvn2_BusMergeRules");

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

spyRegisterRule("Verilog", "InfoFFOneWay", "",  "", "vnInferFFOneWay", "Info", $msg_one_way, 10, "", 1);

=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
BusMergedInfoFFOneWay Verilog SpyGlass
*
Provides merged(using the bus_merge APIs) information about the flops in the design.
*
This rule provides information about the following flop terminals.
  1) Q Terminal
  2) The Clock Terminal
=cut++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

spyRegisterRule("Verilog", "BusMergedInfoFFOneWay", "",  "", "vnInferFFWithOneWayBusMerge", "Info", $msg_one_way, 10, "", 1);

$msg_two_way = "Inferred '%s' for '%s' signal '%s' with '%s' signal '%s' and '%s' signal '%s'";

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

spyRegisterRule("Verilog", "InfoFFTwoWay", "",  "", "vnInferFFTwoWay", "Info", $msg_two_way, 10, "", 1);

=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
BusMergedInfoFFTwoWay Verilog SpyGlass
*
Provides merged(using the bus_merge APIs) information about the flops in the design.
The rule also provides information about the mux data and control bits through cross-merge.
*
This rule provides information about the following flop terminals.
  1) Q Terminal
  2) The Data Terminal
  3) The Clock Terminal
=cut++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

spyRegisterRule("Verilog", "BusMergedInfoFFTwoWay", "",  "", "vnInferFFWithTwoWayBusMerge", "Info", $msg_two_way, 10, "", 1);

1;

