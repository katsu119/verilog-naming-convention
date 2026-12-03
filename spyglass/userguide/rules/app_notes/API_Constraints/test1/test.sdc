#######################################################################
# *********************************************************************
# *********************************************************************
# *********        Copyright Notice                 *******************
# *********  This testcases is  a  proprietary      *******************
# *********  of Atrenta Inc.  Use,  disclosure      *******************
# *********  or duplication  of this  testcase      *******************
# *********  without  written   permission  of      *******************
# *********  Atrenta   Inc.   is    prohibited      *******************
# *********************************************************************
########################################################################

create_clock -name CLK1 -period 10.000000 -waveform { 0.000000 5.000000 } {clk1}
create_clock -name CLK -period 10.000000 -waveform { 0.000000 5.000000 } {clk}
create_clock -name CLK2 -period 10.000000 -waveform { 0.000000 5.000000 } {clk2}
create_clock -name CLK3 -period 10.000000 -waveform { 0.000000 5.000000 }  AND3/*/Z

set_clock_uncertainty 2 clk1
set_clock_uncertainty 2 clk
set_clock_uncertainty 2 clk2
#set_clock_uncertainty 2 AND3/*/Z
set_clock_uncertainty 2 [get_clock CLK3]
                               
set_clock_uncertainty 2 AND2/*/Z
set_clock_uncertainty 2 AND2/*/Z

