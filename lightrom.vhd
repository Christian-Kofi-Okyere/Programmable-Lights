-- Christian Okyere
-- Quartus II VHDL Template
-- Unsigned Adder

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lightrom is

	port 
	(
		addr	   : in std_logic_vector(3 downto 0);
		data : out std_logic_vector(2 downto 0)
	);

--		port 
--	(
--		addr	   : in std_logic_vector(4 downto 0);
--		data : out std_logic_vector(3 downto 0)
--	);
	
end entity;

architecture rtl of lightrom is
begin

   data <= 
      "000" when addr = "0000" else -- move 0s to LR  00000000
      "101" when addr = "0001" else -- bit invert LR  11111111
      "101" when addr = "0010" else -- bit invert LR  00000000
      "101" when addr = "0011" else -- bit invert LR  11111111
      "001" when addr = "0100" else -- shift LR right 01111111
      "001" when addr = "0101" else -- shift LR right 00111111
      "111" when addr = "0110" else -- rotate LR left 01111110
      "111" when addr = "0111" else -- rotate LR left 11111100
      "111" when addr = "1000" else -- rotate LR left 11111001
      "111" when addr = "1001" else -- rotate LR left 11110011
      "010" when addr = "1010" else -- shift LR left  11100110
      "010" when addr = "1011" else -- shift LR left  11001100
      "011" when addr = "1100" else -- add 1 to LR    11001101
      "100" when addr = "1101" else -- sub 1 from LR  11001100
      "101" when addr = "1110" else -- bit invert LR  00110011
      "011";                        -- add 1 to LR    00110100
		
		
		
--	--	 DATA SET FOR THE PROGRAM 1
--	data <= 
--				 "000" when addr = "0000" else -- move 0s to LR   00000000
--				 "101" when addr = "0001" else -- bit invert LR  11111111
--				 "001" when addr = "0010" else -- shift LR right  01111111
--				 "001" when addr = "0011" else -- shift LR right  00111111
--				 "001" when addr = "0100" else -- shift LR right  00011111
--				 "001" when addr = "0101" else -- shift LR right  00001111
--				 "001" when addr = "0110" else -- shift LR right  00000111
--				 "001" when addr = "0111" else -- shift LR right  00000011
--				 "001" when addr = "1000" else -- shift LR right  00000001
--				 "010" when addr = "1001" else -- shift LR left   11111110
--				 "010" when addr = "1010" else -- shift   "0010" when addr = "00101" else -- Shift LR left  (00000010)
  "1110" when addr = "00110" else -- Shift LR right (11111111)
  "1110" when addr = "00111" else -- Shift LR right (11111110)
  "1110" when addr = "01000" else -- Shift LR right (11111101)
  "1110" when addr = "01001" else -- Shift LR right (11111100)
  "0100" when addr = "01010" else -- Rotate LR right (01111111)
  "0100" when addr = "01011" else -- Rotate LR right (10111111)
  "0110" when addr = "01100" else -- Add 1 to LR (00000001)
  "1000" when addr = "01101" else -- Find the 2’s complement (11111110)
  "1010" when addr = "01110" else -- Toggle even-indexed bits (01010101)
  "0111" when addr = "01111" else -- Set all bits to 1 (11111111)
  "1011" when addr = "10000" else -- Rotate LR left by two positions (11111100)
  "1100" when addr = "10001" else -- Rotate LR right by two positions (00111111)
  "0010" when addr = "10010" else -- Shift LR left  (00000001)
  "0010" when addr = "10011" else -- Shift LR left  (00000010)
  "0010" when addr = "10100" else -- Shift LR left  (00000100)
  "0010" when addr = "10101" else -- Shift LR left  (00001000)
  "0011" when addr = "10110" else -- Add 1 to LR (00001001)
  "0100" when addr = "10111" else -- Subtract 1 from LR (00001000)
  "1010" when addr = "11000" else -- Toggle even-indexed bits (01010101)
  "0111" when addr = "11001" else -- Set all bits to 1 (11111111)
  "0000" when addr = "11010" else -- Load 0000 into LR (00000000)
  "1010" when addr = "11011" else -- Toggle even-indexed bits (01010101)
  "1010" when addr = "11100" else -- Toggle even-indexed bits (01010101)
  "1010" when addr = "11101" else -- Toggle even-indexed bits (01010101)
  "0010" when addr = "11110" else -- Shift LR left (fill from right with '0') (00000001)
  "0010";   -- Shift LR left (fill from right with '0') (00000010)LR left   11111100
--				 "010" when addr = "1011" else -- shift LR left   11111000
--				 "010" when addr = "1100" else -- shift LR left   11110000
--				 "010" when addr = "1101" else -- shift LR left   11100000
--				 "010" when addr = "1110" else -- shift LR left   11000000
--				 "011";                        -- shift LR left   00000000
--
--
--	-- DATA SET FOR PROGRAM 2
--	data <= 
--			  "000" when addr = "0000" else -- Load 00000000 into LR
--			  "101" when addr = "0001" else -- Invert bits of LR (11111111)
--			  "101" when addr = "0010" else -- Invert bits of LR (00000000)
--			  "101" when addr = "0011" else -- Invert bits of LR (11111111)
--			  "001" when addr = "0100" else -- Shift LR right (01111111)
--			  "001" when addr = "0101" else -- Shift LR right (00111111)
--			  "111" when addr = "0110" else -- Rotate LR left (01111110)
--			  "111" when addr = "0111" else -- Rotate LR left (11111100)
--			  "111" when addr = "1000" else -- Rotate LR left (11111001)
--			  "111" when addr = "1001" else -- Rotate LR left (11110011)
--			  "010" when addr = "1010" else -- Shift LR left (11100110)
--			  "010" when addr = "1011" else -- Shift LR left (11001100)
--			  "011" when addr = "1100" else -- Add 1 to LR (11001101)
--			  "100" when addr = "1101" else -- Sub 1 from LR (11001100)
--			  "101" when addr = "1110" else -- Invert bits of LR (00110011)
--			  "011";                       -- Shift LR right (00111111)

--
--	--DATASET FOR EXTENSION
--	data <= 
--	  "0000" when addr = "00000" else -- Load 0000 into LR (00000000)
--	  "1010" when addr = "00001" else -- Toggle even-indexed bits (01010101)
--	  "1010" when addr = "00010" else -- Toggle even-indexed bits (01010101)
--	  "1010" when addr = "00011" else -- Toggle even-indexed bits (01010101)
--	  "0010" when addr = "00100" else -- Shift LR left  (00000001)
--	  "0010" when addr = "00101" else -- Shift LR left  (00000010)
--	  "1110" when addr = "00110" else -- Shift LR right (11111111)
--	  "1110" when addr = "00111" else -- Shift LR right (11111110)
--	  "1110" when addr = "01000" else -- Shift LR right (11111101)
--	  "1110" when addr = "01001" else -- Shift LR right (11111100)
--	  "0100" when addr = "01010" else -- Rotate LR right (01111111)
--	  "0100" when addr = "01011" else -- Rotate LR right (10111111)
--	  "0110" when addr = "01100" else -- Add 1 to LR (00000001)
--	  "1000" when addr = "01101" else -- Find the 2’s complement (11111110)
--	  "1010" when addr = "01110" else -- Toggle even-indexed bits (01010101)
--	  "0111" when addr = "01111" else -- Set all bits to 1 (11111111)
--	  "1011" when addr = "10000" else -- Rotate LR left by two positions (11111100)
--	  "1100" when addr = "10001" else -- Rotate LR right by two positions (00111111)
--	  "0010" when addr = "10010" else -- Shift LR left  (00000001)
--	  "0010" when addr = "10011" else -- Shift LR left  (00000010)
--	  "0010" when addr = "10100" else -- Shift LR left  (00000100)
--	  "0010" when addr = "10101" else -- Shift LR left  (00001000)
--	  "0011" when addr = "10110" else -- Add 1 to LR (00001001)
--	  "0100" when addr = "10111" else -- Subtract 1 from LR (00001000)
--	  "1010" when addr = "11000" else -- Toggle even-indexed bits (01010101)
--	  "0111" when addr = "11001" else -- Set all bits to 1 (11111111)
--	  "0000" when addr = "11010" else -- Load 0000 into LR (00000000)
--	  "1010" when addr = "11011" else -- Toggle even-indexed bits (01010101)
--	  "1010" when addr = "11100" else -- Toggle even-indexed bits (01010101)
--	  "1010" when addr = "11101" else -- Toggle even-indexed bits (01010101)
--	  "0010" when addr = "11110" else -- Shift LR left (fill from right with '0') (00000001)
--	  "0010";   -- Shift LR left (fill from right with '0') (00000010)

end rtl;
