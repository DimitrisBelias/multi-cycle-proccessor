library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DATAPATH is
    Port ( CLK   : in  STD_LOGIC;
           RESET : in  STD_LOGIC;
           ALU_Bin_sel   : in  STD_LOGIC;
           RF_WrData_sel : in  STD_LOGIC;
           RF_B_sel      : in  STD_LOGIC;
           RF_WrEn       : in  STD_LOGIC;
           PC_Sel        : in  STD_LOGIC;
           PC_LdEn       : in  STD_LOGIC;
           Mem_WrEn      : in  STD_LOGIC;
           ByteOp        : in  STD_LOGIC;
           IR_WrEn       : in  STD_LOGIC;
           A_WrEn        : in  STD_LOGIC;
           B_WrEn        : in  STD_LOGIC;
           Immed_WrEn    : in  STD_LOGIC;
           ALUOut_WrEn   : in  STD_LOGIC;
           MDR_WrEn      : in  STD_LOGIC;
           Zero_WrEn     : in  STD_LOGIC;
           ALU_func      : in  STD_LOGIC_VECTOR(3 downto 0);
           Instr         : out STD_LOGIC_VECTOR(31 downto 0);
           Zero          : out STD_LOGIC;
           Ovf           : out STD_LOGIC;
           Cout          : out STD_LOGIC);
end DATAPATH;

architecture Structural of DATAPATH is

    COMPONENT IFSTAGE
        PORT(
            PC_Immed : IN  std_logic_vector(31 downto 0);
            PC_sel   : IN  std_logic;
            PC_LdEn  : IN  std_logic;
            Reset    : IN  std_logic;
            Clk      : IN  std_logic;
            Instr    : OUT std_logic_vector(31 downto 0)
        );
    END COMPONENT;

    COMPONENT DECSTAGE
        PORT(
            Instr   : IN  std_logic_vector(31 downto 0);
            RF_WrEn : IN  std_logic;
            ALU_out : IN  std_logic_vector(31 downto 0);
            MEM_out : IN  std_logic_vector(31 downto 0);
            RF_WrData_sel : IN std_logic;
            RF_B_sel  : IN std_logic;
            A_WrEn    : IN std_logic;
            B_WrEn    : IN std_logic;
            Immed_WrEn: IN std_logic;
            Clk      : IN  std_logic;
            Reset    : IN  std_logic;
            Immed : OUT std_logic_vector(31 downto 0);
            RF_A  : OUT std_logic_vector(31 downto 0);
            RF_B  : OUT std_logic_vector(31 downto 0)
        );
    END COMPONENT;

    COMPONENT EXECSTAGE
        PORT(
            RF_A  : IN  std_logic_vector(31 downto 0);
            RF_B  : IN  std_logic_vector(31 downto 0);
            Immed : IN  std_logic_vector(31 downto 0);
            ALU_Bin_sel : IN  std_logic;
            ALU_func    : IN  std_logic_vector(3 downto 0);
            ALUOut_WrEn : IN  std_logic;
            Zero_WrEn   : IN  std_logic;
            CLK         : IN  std_logic;
            RESET       : IN  std_logic;
            ALU_out  : OUT std_logic_vector(31 downto 0);
            Ovf      : OUT std_logic;
            Zero_reg : OUT std_logic;
            Cout     : OUT std_logic
        );
    END COMPONENT;

    COMPONENT MEMSTAGE
        PORT(
            Mem_WrEn  : IN  std_logic;
            MDR_WrEn  : IN  std_logic;
            CLK       : IN  std_logic;
            RESET     : IN  std_logic;
            ByteOp    : IN  std_logic;
            ALU_MEM_Addr : IN  std_logic_vector(31 downto 0);
            MEM_DataIn   : IN  std_logic_vector(31 downto 0);
            MEM_DataOut  : OUT std_logic_vector(31 downto 0)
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

    signal Instr_from_IF, Instr_in_IR : std_logic_vector(31 downto 0);
    signal Immed_sig, ALU_out_sig, MEM_DataOut_sig : std_logic_vector(31 downto 0);
    signal RF_A_sig, RF_B_sig : std_logic_vector(31 downto 0);

begin

    Inst_IFSTAGE: IFSTAGE PORT MAP(
        PC_Immed => Immed_sig,
        PC_sel   => PC_sel,
        PC_LdEn  => PC_LdEn,
        Reset    => RESET,
        Clk      => CLK,
        Instr    => Instr_from_IF
    );

    -- ΝΕΟΣ: Instruction Register
    Inst_IR: Registerr PORT MAP(
        CLK  => CLK,
        RST  => RESET,
        WE   => IR_WrEn,
        Data => Instr_from_IF,
        Dout => Instr_in_IR
    );

    Inst_DECSTAGE: DECSTAGE PORT MAP(
        Instr   => Instr_in_IR,
        RF_WrEn => RF_WrEn,
        ALU_out => ALU_out_sig,
        MEM_out => MEM_DataOut_sig,
        RF_WrData_sel => RF_WrData_sel,
        RF_B_sel  => RF_B_sel,
        A_WrEn    => A_WrEn,
        B_WrEn    => B_WrEn,
        Immed_WrEn=> Immed_WrEn,
        Clk   => CLK,
        Reset => RESET,
        Immed => Immed_sig,
        RF_A  => RF_A_sig,
        RF_B  => RF_B_sig
    );

    Inst_EXECSTAGE: EXECSTAGE PORT MAP(
        RF_A  => RF_A_sig,
        RF_B  => RF_B_sig,
        Immed => Immed_sig,
        ALU_Bin_sel => ALU_Bin_sel,
        ALU_func    => ALU_func,
        ALUOut_WrEn => ALUOut_WrEn,
        Zero_WrEn   => Zero_WrEn,
        CLK         => CLK,
        RESET       => RESET,
        ALU_out  => ALU_out_sig,
        Ovf      => Ovf,
        Zero_reg => Zero,
        Cout     => Cout
    );

    Inst_MEMSTAGE: MEMSTAGE PORT MAP(
        Mem_WrEn  => Mem_WrEn,
        MDR_WrEn  => MDR_WrEn,
        CLK       => CLK,
        RESET     => RESET,
        ByteOp    => ByteOp,
        ALU_MEM_Addr => ALU_out_sig,
        MEM_DataIn   => RF_B_sig,
        MEM_DataOut  => MEM_DataOut_sig
    );

    Instr <= Instr_in_IR;

end Structural;