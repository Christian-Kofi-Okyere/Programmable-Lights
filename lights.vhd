-- Christian Okyere
-- Quartus II VHDL Template
-- Four-State Moore State Machine

-- A Moore machine's outputs are dependent only on the current state.
-- The output is written only when the state changes.  (State
-- transitions are synchronous.)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;  -- defines the unsigned type

entity lights is

	port(
		clk		 : in	std_logic;
		reset	 : in	std_logic;
		lightsig : out std_logic_vector(7 downto 0)
	);

end entity;

architecture rtl of lights is

	component lightrom
	port 
	(
		addr	   : in std_logic_vector (3 downto 0); -- PC signal
		data : out std_logic_vector (2 downto 0)  -- ROMValue signal
	);
	end component;

	-- Build an enumerated type for the state machine
	type state_type is (sFetch, sExecute);

	-- Register to hold the current state
	signal state   : state_type;
	signal IR : std_logic_vector(2 downto 0);
	signal PC : unsigned (3 downto 0);
	signal LR : unsigned (7 downto 0);
	signal ROMvalue : std_logic_vector(2 downto 0);
	signal slowclock : std_logic;
   signal counter: unsigned (24 downto 0);

begin

	  -- used to slow down the clock
  process(clk, reset) 
    begin
      if reset = '0' then
        counter <= (others => '0');
      elsif (rising_edge(clk)) then
        counter <= counter + 1;
      end if;
  end process;
	
  slowclock <= counter(23);
    --slowclock <= clk;

	-- Logic to advance to the next state
	process (slowclock, reset)
	begin
		if reset = '0' then --when reset button is pressed
			PC <= (others => '0');
			IR <= (others => '0');
			LR <= (others => '0');
			state <= sFetch;

		elsif (rising_edge(slowclock)) then
			case state is
				when sFetch=>
					IR <= ROMvalue;
					PC <= PC + 1;
					state <= sExecute;
					
				when sExecute=>
					case IR is 
						when "000" =>
							LR <= (others=>'0'); -- move 0s to LR
						when "001" =>
							LR <= '0' & LR(7 downto 1); --shift the LR right by one position, fill from the left with a '0'
						when "010" =>
							LR <= LR(6 downto 0) & '0'; -- shift the LR left by one position, fill from the right with a '0'
						when "011" =>
							LR <= LR + 1; --add 1 to the LR
						when "100" =>
							LR <= LR - 1; --subtract 1 from the LR
						when "101" =>
							LR <= NOT LR; --subtract 1 from the LR
						when "110" =>
							LR <= LR(0) & LR(7 downto 1); --rotate the LR right by one position (rightmost bit becomes leftmost bit)
						when others =>
							LR <= LR(6 downto 0) & LR(7); --rotate the LR left by one position (leftmost bit becomes rightmost bit)
							
					end case;
-- 
					state <= sFetch;
				
			end case;
		end if;
	end process;
	
	lightsig <= std_logic_vector(LR);
	
   --instance of lightrom
	lr1: lightrom port map (addr => std_logic_vector(PC), data => ROMvalue);
	
end rtl;


-- EXTENSION

-- Christian Okyere
-- Quartus II VHDL Template
-- Four-State Moore State Machine

-- A Moore machine's outputs are dependent only on the current state.
-- The output is written only when the state changes.  (State
-- transitions are synchronous.)

-- 
--library ieee;
--use ieee.std_logic_1164.all;
--use ieee.numeric_std.all;
--
--entity lights is
--
--	port(
--		clk		 : in	std_logic;
--		reset	 : in	std_logic;
--		lightsig	 : out	std_logic_vector(7 downto 0)
--	);
--
--end entity;
--
--
--architecture rtl of lights is
--
--	component lightrom
--	port 
--	(
--		addr	   : in std_logic_vector (4 downto 0);
--		data : out std_logic_vector (3 downto 0)
--	);
--	end component;
--
--	-- Build an enumerated type for the state machine
--	type state_type is (sFetch, sExecute);
--
--	-- Register to hold the current state
--	signal state   : state_type;
--	signal IR : std_logic_vector(3 downto 0);
--	signal PC : unsigned (4 downto 0);
--	signal LR : unsigned (7 downto 0);
--	signal ROMvalue : std_logic_vector(3 downto 0);
--	signal slowclock : std_logic;
--   signal counter: unsigned (24 downto 0);
--
--begin
--
--	  -- used to slow down the clock
--  process(clk, reset) 
--    begin
--      if reset = '0' then
-- 
--        counter <= (others => '0');
--      elsif (rising_edge(clk)) then
--        counter <= counter + 1;
--      end if;
--  end process;
--	
--  slowclock <= counter(23);
--   -- slowclock <= clk;
--
--	-- Logic to advance to the next state
--	process (slowclock, reset)
--	begin
--		if reset = '0' then  --when reset button is pressed
--			PC <= (others => '0');
--			IR <= (others => '0');
--			LR <= (others => '0');
--			state <= sFetch;
--
--		elsif (rising_edge(slowclock)) then
--			case state is
--				when sFetch=>
--					IR <= ROMvalue;
--					PC <= PC + 1;
--					state <= sExecute;
--			
--				when sExecute=>
--					 case IR is
--						  when "0000" =>
--								LR <= (others => '0'); -- Load "00000000" into the LR
--						  when "0001" =>
--								LR <= '0' & LR(7 downto 1); -- Shift the LR right by one position, fill from the left with a '0'
--						  when "0010" =>
--								LR <= LR(6 downto 0) & '0'; -- Shift the LR left by one position, fill from the right with a '0'
--						  when "0011" =>
--								LR <= LR + 1; -- Add 1 to the LR
--						  when "0100" =>
--								LR <= LR - 1; -- Subtract 1 from the LR
--						  when "0101" =>
--								LR <= NOT LR; -- Invert all of the bits of the LR
--						  when "0110" =>
--								LR <= LR(0) & LR(7 downto 1); -- Rotate the LR right by one position (rightmost bit becomes leftmost bit)
--						  when "0111" =>
--								LR <= LR(7) & LR(6 downto 0); -- Rotate the LR left by one position (leftmost bit becomes rightmost bit)
--						  when "1000" =>
--								LR <= NOT LR + 1; -- Find the 2’s complement
--						  when "1001" =>
--								LR <=  LR(7) & LR(6 downto 1) & LR(0); -- Swap the most significant bit with the least significant
--						  when "1010" =>
--								LR <= NOT LR(0) & LR(1) & NOT LR(2) & LR(3) & NOT LR(4) & LR(5) & NOT LR(6) & LR(7); -- Toggle even-indexed bits
--						  when "1011" =>
--								LR <= LR(1 downto 0) & LR(7 downto 2); -- Rotate the LR left by two positions
--						  when "1100" =>
--								LR <= LR(5 downto 0) & LR(7 downto 6); -- Rotate the LR right by two positions
--						  when "1101" =>
--								LR <= '1' & LR(7 downto 1); -- Shift the LR one position to the left, fill from the right with a '1'
--						  when "1110" =>
--								LR <= LR(6 downto 0) & '1'; -- Shift the LR one position to the right, fill from the left with a '1'
--						  when others =>
--								LR <= (others => '1'); -- Set all bits to 1
--					 end case;
--							
--					state <= sFetch;
--				
--			end case;
--		end if;
--	end process;
--	
--	lightsig <= std_logic_vector(LR);
--	lr1: lightrom port map (addr => std_logic_vector(PC), data => ROMvalue);
--	
end rtl;
