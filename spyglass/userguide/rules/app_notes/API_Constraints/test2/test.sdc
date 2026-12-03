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

create_clock -name CLK -period 10.000000 -waveform { 0.000000 5.000000 } {clk1 clk}
set_false_path -to flop1/flop/Q_reg/D -through flop1/flop/AND2/Z
set_input_delay 2 -clock CLK in1
set_input_delay 3 -clock CLK in2
set_output_delay 1 -clock CLK op1
