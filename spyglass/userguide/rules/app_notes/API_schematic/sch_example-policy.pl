# Copyright (c) Atrenta, Inc.

spyLoadSharedRuleObject("libsch_example");

$msg = "Output '%s' is not registered.";
spyRegisterRule("verilog", "UnRegisteredOutput", "",  "", "isRegisteredOutput",
                "Warning", $msg, 10, "" , 1);


$msg = "Port '%s' is connected to a buffer.";
spyRegisterRule("verilog", "isoutPortBuffered", "",  "", "isoutPortBuffered",
                "Info", $msg, 10, "" , 1);

$msg = "Instance '%s' is a Flop.";
spyRegisterRule("verilog", "isInstanceAflop", "",  "", "isInstanceAflop",
                "Info", $msg, 10, "" , 1);

1;
