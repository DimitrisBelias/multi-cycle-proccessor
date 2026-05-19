library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity EXECSTAGE is
    Port ( RF_A  : in  STD_LOGIC_VECTOR (31 downto 0);
           RF_B  : in  STD_LOGIC_VECTOR (31 downto 0);
           Immed : in  STD_LOGIC_VECTOR (31 downto 0);
           ALU_Bin_sel : in  STD_LOGIC;
           ALU_func    : in  STD_LOGIC_VECTOR (3 downto 0);
           ALUOut_WrEn : in  STD_LOGIC;
           Zero_WrEn   : in  STD_LOGIC;
           CLK         : in  STD_LOGIC;
           RESET       : in  STD_LOGIC;
           ALU_out  : out STD_LOGIC_VECTOR (31 downto 0);
           Ovf      : out STD_LOGIC;
           Zero_reg : out STD_LOGIC;
           Cout     : out STD_LOGIC);
end EXECSTAGE;

architecture Structural of EXECSTAGE is

    COMPONENT ALU
        PORT(
            A  : IN  std_logic_vector(31 downto 0);
            B  : IN  std_logic_vector(31 downto 0);
            Op : IN  std_logic_vector(3 downto 0);
            Output : OUT std_logic_vector(31 downto 0);
            Zero   : OUT std_logic;
            Cout   : OUT std_logic;
            Ovf    : OUT std_logic
        );
    END COMPONENT;

    COMPONENT MUX_2to1
        PORT(
            In0 : IN  std_logic_vector(31 downto 0);
            In1 : IN  std_logic_vector(31 downto 0);
            SEL : IN  std_logic;
            Output : OUT std_logic_vector(31 downto 0)
        );
    END COMPONENT;

    COMPONENT Registerr
        PORT(
            CLK  : IN  std_logic;
            RST  : IN  std_logic;
            WE   : IN  std_logic;
            Data : IN  std_logic_vector(31 downto 0);
            Dout : OUT std_logic_vector(31 downto 0)
        );
    END COMPONENT;

    signal Mux_Out, ALU_Result : std_logic_vector(31 downto 0);
    signal Zero_internal : std_logic;
    signal Zero_reg_in, Zero_reg_out : std_logic_vector(31 downto 0);

begin

    Inst_ALU: ALU PORT MAP(
        A  => RF_A,
        B  => Mux_Out,
        Op => ALU_func,
        Output => ALU_Result,
        Zero   => Zero_internal,
        Cout   => Cout,
        Ovf    => Ovf
    );

    Inst_MUX_2to1: MUX_2to1 PORT MAP(
        In0 => RF_B,
        In1 => Immed,
        SEL => ALU_Bin_sel,
        Output => Mux_Out
    );

    -- ΝΕΟΣ: ALU_Out Register
    Inst_ALU_Out_Reg: Registerr PORT MAP(
        CLK  => CLK,
        RST  => RESET,
        WE   => ALUOut_WrEn,
        Data => ALU_Result,
        Dout => ALU_out
    );

    -- ΝΕΟΣ: Zero Register (1 bit, αλλά χρησιμοποιούμε 32-bit Registerr για απλότητα)
    Zero_reg_in <= (31 downto 1 => '0') & Zero_internal;

    Inst_Zero_Reg: Registerr PORT MAP(
        CLK  => CLK,
        RST  => RESET,
        WE   => Zero_WrEn,
        Data => Zero_reg_in,
        Dout => Zero_reg_out
    );

    Zero_reg <= Zero_reg_out(0);
    --Zero_reg <= Zero_internal;
    
end Structural;