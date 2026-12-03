-- Copyright (c) Atrenta, Inc.

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
entity test is
	Port(
		a: in std_logic;
		b: in std_logic;
		c: out std_logic
	);
end test;

architecture arch of test is
begin
	c <= (a and b);
end arch;
