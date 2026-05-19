library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity MUX_32to1 is
    Port ( SEL : in  STD_LOGIC_VECTOR (4 downto 0);
           R0  : in  STD_LOGIC_VECTOR (31 downto 0);
           R1  : in  STD_LOGIC_VECTOR (31 downto 0);
           R2  : in  STD_LOGIC_VECTOR (31 downto 0);
           R3  : in  STD_LOGIC_VECTOR (31 downto 0);
           R4  : in  STD_LOGIC_VECTOR (31 downto 0);
           R5  : in  STD_LOGIC_VECTOR (31 downto 0);
           R6  : in  STD_LOGIC_VECTOR (31 downto 0);
           R7  : in  STD_LOGIC_VECTOR (31 downto 0);
           R8  : in  STD_LOGIC_VECTOR (31 downto 0);
           R9  : in  STD_LOGIC_VECTOR (31 downto 0);
           R10 : in  STD_LOGIC_VECTOR (31 downto 0);
           R11 : in  STD_LOGIC_VECTOR (31 downto 0);
           R12 : in  STD_LOGIC_VECTOR (31 downto 0);
           R13 : in  STD_LOGIC_VECTOR (31 downto 0);
           R14 : in  STD_LOGIC_VECTOR (31 downto 0);
           R15 : in  STD_LOGIC_VECTOR (31 downto 0);
           R16 : in  STD_LOGIC_VECTOR (31 downto 0);
           R17 : in  STD_LOGIC_VECTOR (31 downto 0);
           R18 : in  STD_LOGIC_VECTOR (31 downto 0);
           R19 : in  STD_LOGIC_VECTOR (31 downto 0);
           R20 : in  STD_LOGIC_VECTOR (31 downto 0);
           R21 : in  STD_LOGIC_VECTOR (31 downto 0);
           R22 : in  STD_LOGIC_VECTOR (31 downto 0);
           R23 : in  STD_LOGIC_VECTOR (31 downto 0);
           R24 : in  STD_LOGIC_VECTOR (31 downto 0);
           R25 : in  STD_LOGIC_VECTOR (31 downto 0);
           R26 : in  STD_LOGIC_VECTOR (31 downto 0);
           R27 : in  STD_LOGIC_VECTOR (31 downto 0);
           R28 : in  STD_LOGIC_VECTOR (31 downto 0);
           R29 : in  STD_LOGIC_VECTOR (31 downto 0);
           R30 : in  STD_LOGIC_VECTOR (31 downto 0);
           R31 : in  STD_LOGIC_VECTOR (31 downto 0);
           Output : out  STD_LOGIC_VECTOR (31 downto 0));
end MUX_32to1;

architecture Structural of MUX_32to1 is

begin

	Output <= R0  when SEL="00000" else
				 R1  when SEL="00001" else
				 R2  when SEL="00010" else
				 R3  when SEL="00011" else
				 R4  when SEL="00100" else
				 R5  when SEL="00101" else
				 R6  when SEL="00110" else
				 R7  when SEL="00111" else
				 R8  when SEL="01000" else
				 R9  when SEL="01001" else
				 R10 when SEL="01010" else
				 R11 when SEL="01011" else			
				 R12 when SEL="01100" else
				 R13 when SEL="01101" else
			     R14 when SEL="01110" else			
				 R15 when SEL="01111" else			
				 R16 when SEL="10000" else			
				 R17 when SEL="10001" else
				 R18 when SEL="10010" else
				 R19 when SEL="10011" else
				 R20 when SEL="10100" else
				 R21 when SEL="10101" else
				 R22 when SEL="10110" else
				 R23 when SEL="10111" else
				 R24 when SEL="11000" else
				 R25 when SEL="11001" else
				 R26 when SEL="11010" else
				 R27 when SEL="11011" else
				 R28 when SEL="11100" else
				 R29 when SEL="11101" else
				 R30 when SEL="11110" else
				 R31;

end Structural;

