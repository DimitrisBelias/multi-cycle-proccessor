library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TOP_LEVEL is
    Port ( CLK   : in  STD_LOGIC;
           RESET : in  STD_LOGIC;
           Ovf   : out STD_LOGIC;
           Cout  : out STD_LOGIC);
end TOP_LEVEL;

architecture Behavioral of TOP_LEVEL is

    COMPONENT CONTROL
        PORT(
            CLK   : IN  std_logic;
            RESET : IN  std_logic;
            Instr : IN  std_logic_vector(31 downto 0);
            Zero  : IN  std_logic;
            Ovf   : IN  std_logic;
            Cout  : IN  std_logic;
            ALU_func      : OUT std_logic_vector(3 downto 0);
            ALU_Bin_sel   : OUT std_logic;
            RF_WrData_sel : OUT std_logic;
            RF_B_sel      : OUT std_logic;
            RF_WrEn       : OUT std_logic;
            PC_Sel        : OUT std_logic;
            PC_LdEn       : OUT std_logic;
            Mem_WrEn      : OUT std_logic;
            ByteOp        : OUT std_logic;
            IR_WrEn       : OUT std_logic;
            A_WrEn        : OUT std_logic;
            B_WrEn        : OUT std_logic;
            Immed_WrEn    : OUT std_logic;
            ALUOut_WrEn   : OUT std_logic;
            MDR_WrEn      : OUT std_logic;
            Zero_WrEn     : OUT std_logic
        );
    END COMPONENT;

    COMPONENT DATAPATH
        PORT(
            CLK   : IN  std_logic;
            RESET : IN  std_logic;
            ALU_Bin_sel   : IN  std_logic;
            RF_WrData_sel : IN  std_logic;
            RF_B_sel      : IN  std_logic;
            RF_WrEn       : IN  std_logic;
            PC_Sel        : IN  std_logic;
            PC_LdEn       : IN  std_logic;
            Mem_WrEn      : IN  std_logic;
            ByteOp        : IN  std_logic;
            IR_WrEn       : IN  std_logic;
            A_WrEn        : IN  std_logic;
            B_WrEn        : IN  std_logic;
            Immed_WrEn    : IN  std_logic;
            ALUOut_WrEn   : IN  std_logic;
            MDR_WrEn      : IN  std_logic;
            Zero_WrEn     : IN  std_logic;
            ALU_func      : IN  std_logic_vector(3 downto 0);
            Instr         : OUT std_logic_vector(31 downto 0);
            Zero          : OUT std_logic;
            Ovf           : OUT std_logic;
            Cout          : OUT std_logic
        );
    END COMPONENT;

    signal Zero, Cout_temp, Ovf_temp : std_logic;
    signal ALU_Bin_sel, RF_WrData_sel, RF_B_sel, RF_WrEn : std_logic;
    signal PC_Sel, PC_LdEn, Mem_WrEn, ByteOp : std_logic;
    signal IR_WrEn, A_WrEn, B_WrEn, Immed_WrEn : std_logic;
    signal ALUOut_WrEn, MDR_WrEn, Zero_WrEn : std_logic;
    signal ALU_func : std_logic_vector(3 downto 0);
    signal Instr    : std_logic_vector(31 downto 0);

begin

    Inst_CONTROL: CONTROL PORT MAP(
        CLK   => CLK,
        RESET => RESET,
        Instr => Instr,
        Zero  => Zero,
        Ovf   => Ovf_temp,
        Cout  => Cout_temp,
        ALU_func      => ALU_func,
        ALU_Bin_sel   => ALU_Bin_sel,
        RF_WrData_sel => RF_WrData_sel,
        RF_B_sel      => RF_B_sel,
        RF_WrEn       => RF_WrEn,
        PC_Sel        => PC_Sel,
        PC_LdEn       => PC_LdEn,
        Mem_WrEn      => Mem_WrEn,
        ByteOp        => ByteOp,
        IR_WrEn       => IR_WrEn,
        A_WrEn        => A_WrEn,
        B_WrEn        => B_WrEn,
        Immed_WrEn    => Immed_WrEn,
        ALUOut_WrEn   => ALUOut_WrEn,
        MDR_WrEn      => MDR_WrEn,
        Zero_WrEn     => Zero_WrEn
    );

    Inst_DATAPATH: DATAPATH PORT MAP(
        CLK   => CLK,
        RESET => RESET,
        ALU_Bin_sel   => ALU_Bin_sel,
        RF_WrData_sel => RF_WrData_sel,
        RF_B_sel      => RF_B_sel,
        RF_WrEn       => RF_WrEn,
        PC_Sel        => PC_Sel,
        PC_LdEn       => PC_LdEn,
        Mem_WrEn      => Mem_WrEn,
        ByteOp        => ByteOp,
        IR_WrEn       => IR_WrEn,
        A_WrEn        => A_WrEn,
        B_WrEn        => B_WrEn,
        Immed_WrEn    => Immed_WrEn,
        ALUOut_WrEn   => ALUOut_WrEn,
        MDR_WrEn      => MDR_WrEn,
        Zero_WrEn     => Zero_WrEn,
        ALU_func      => ALU_func,
        Instr         => Instr,
        Zero          => Zero,
        Ovf           => Ovf_temp,
        Cout          => Cout_temp
    );

    Ovf  <= Ovf_temp;
    Cout <= Cout_temp;

end Behavioral;