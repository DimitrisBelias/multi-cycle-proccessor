library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity Compare_Module is
    Port ( In0    : in  STD_LOGIC_VECTOR (4 downto 0);
           In1    : in  STD_LOGIC_VECTOR (4 downto 0);
			  WrEn   : in STD_LOGIC;
           Output : out STD_LOGIC);
end Compare_Module;

architecture Structural of Compare_Module is

begin

	Output <= '1' when In0 = In1 and WrEn = '1' else '0';

end Structural;

