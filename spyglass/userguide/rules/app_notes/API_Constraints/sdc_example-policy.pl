use SpyGlass;
spyRegisterPolicy("sdc_example",
          "3.8.1",
          "SpyGlass builder rules that check Synopsys Design Constraints and HDL designs 
          for proper constraints specification",
          "3.8.1",
          "",
          "",
          "",
		  "SDCPARSE");


spyLoadSharedRuleObject("libsdc_example");
spyRegisterSeverity("sdc_example", "TC_STX_ERROR", "Error", -1, "");
spyCreateRuleByCopy("sanity_rule","constraints::Const_Sanity_Rule");
::spyRegisterReportGenerator("tc_unparsed_commands", "", "constraints_reports::unparsed_cmd_report", "", "$::constraintUnparsedFileLable");


=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
CreateClockWithMultPort Verilog+VHDL sdc_example
*
create_clock cannot define one clock name to multiple ports.
* 
=cut+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
$msg = "Same clock name \"%1\" can't be defined to multiple ports in 'create_clock'";
spyRegisterRule("Verilog+VHDL", "CreateClockWithMultPort", "", "tcCreateClockWithMultPortInit", "tcCreateClockWithMultPortExec", "ERROR", $msg, 5, "" , 1);
=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
CoincidentConstr Verilog+VHDL sdc_example
*
A constraint will not be accepted if the hierarchical boundary pin is the same net as the destination pin.
* 
=cut+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
$msg = "hierarchical boundary pin \"%1\" is the same net as the destination pin \"%2\" which is not allowed";
spyRegisterRule("Verilog+VHDL", "CoincidentConstr", "", "coincidentConstr_Init", "coincidentConstr_Exec", "ERROR", $msg, 5, "", 1);
=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DelayPortConnected Verilog+VHDL sdc_example
*
Port to port combinational path is constraints with input and output delay.
* 
=cut+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
$msg = "Input port \"%1\" with input delay and output port \"%2\" with output delay has combinational path";
spyRegisterRule("Verilog+VHDL", "DelayPortConnected", "", "DelayConnected_Init", "DelayConnected_Exec", "ERROR", $msg, 5, "", 1);

=pod+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
UncertOnSameClockLine Verilog+VHDL sdc_example
*
set_clock_uncertainty is specify on same clock line
* 
=cut+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
$msg = "Multiple set_clock_uncertainty in same clock line for clock \"%1\"";
spyRegisterRule("Verilog+VHDL", "UncertOnSameClockLine", "", "uncertOnSameClockLineInit", "uncertOnSameClockLineExec", "ERROR", $msg, 5, "", 1);



1;
