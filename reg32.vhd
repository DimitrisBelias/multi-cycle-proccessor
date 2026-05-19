----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/16/2026 11:04:35 PM
-- Design Name: 
-- Module Name: reg32 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
 use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity reg32 is
    Port ( CLK : in STD_LOGIC;
           Data : in STD_LOGIC_VECTOR (31 downto 0);
           Dout : out STD_LOGIC_VECTOR (31 downto 0);
           WE : in STD_LOGIC);
end reg32;

architecture Behavioral of reg32 is
    signal stored : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');

begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            if WE = '1' then
                stored <= Data;
            end if;
        end if;
    end process;

    Dout <= stored;



end Behavioral;
