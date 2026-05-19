library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CONTROL is
    Port ( CLK   : in  STD_LOGIC;
           RESET : in  STD_LOGIC;
           Instr : in  STD_LOGIC_VECTOR(31 downto 0);
           Zero  : in  STD_LOGIC;
           Ovf   : in  STD_LOGIC;
           Cout  : in  STD_LOGIC;
           ALU_func      : out STD_LOGIC_VECTOR(3 downto 0);
           ALU_Bin_sel   : out STD_LOGIC;
           RF_WrData_sel : out STD_LOGIC;
           RF_B_sel      : out STD_LOGIC;
           RF_WrEn       : out STD_LOGIC;
           PC_Sel        : out STD_LOGIC;
           PC_LdEn       : out STD_LOGIC;
           ByteOp        : out STD_LOGIC;
           Mem_WrEn      : out STD_LOGIC;
           IR_WrEn       : out STD_LOGIC;
           A_WrEn        : out STD_LOGIC;
           B_WrEn        : out STD_LOGIC;
           Immed_WrEn    : out STD_LOGIC;
           ALUOut_WrEn   : out STD_LOGIC;
           MDR_WrEn      : out STD_LOGIC;
           Zero_WrEn     : out STD_LOGIC);
end CONTROL;

architecture Behavioral of CONTROL is

    type state_type is (S_IF, S_ID, S_EX_R, S_EX_I, S_EX_MEM, S_EX_BR, S_BR_COMPLETE, S_EX_J, S_MEM, S_MEM_WAIT, S_WB);
    signal current_state, next_state : state_type;

    signal opcode : std_logic_vector(5 downto 0);
    signal func   : std_logic_vector(5 downto 0);

begin

    opcode <= Instr(31 downto 26);
    func   <= Instr(5 downto 0);


    PROCESS(CLK, RESET)
    BEGIN
        IF RESET = '1' THEN
            current_state <= S_IF;
        ELSIF CLK'EVENT AND CLK = '1' THEN
            current_state <= next_state;
        END IF;
    END PROCESS;

  
    PROCESS(current_state, opcode, Zero)
    BEGIN
        -- Default values: όλα τα signals 0 
        ALU_func      <= "0000";
        ALU_Bin_sel   <= '0';
        RF_WrData_sel <= '0';
        RF_B_sel      <= '0';
        RF_WrEn       <= '0';
        PC_Sel        <= '0';
        PC_LdEn       <= '0';
        ByteOp        <= '0';
        Mem_WrEn      <= '0';
        IR_WrEn       <= '0';
        A_WrEn        <= '0';
        B_WrEn        <= '0';
        Immed_WrEn    <= '0';
        ALUOut_WrEn   <= '0';
        MDR_WrEn      <= '0';
        Zero_WrEn     <= '0';
        next_state    <= S_IF;

        case current_state is

        
            -- S_IF: Instruction Fetch
        
            when S_IF =>
                IR_WrEn    <= '1';   -- γράψε εντολή στο IR
                next_state <= S_ID;

           
            -- S_ID: Instruction Decode
           
            when S_ID =>
                A_WrEn     <= '1';   -- γράψε RF[rs] στο A
                B_WrEn     <= '1';   -- γράψε RF[rt/rd] στο B
                Immed_WrEn <= '1';   -- γράψε extended immediate

                -- RF_B_sel: για beq/bne/sb/sw διαβάζουμε rd (Instr(20-16))
                if opcode = "010000" or opcode = "010001" or
                   opcode = "000111" or opcode = "011111" then
                    RF_B_sel <= '1';
                else
                    RF_B_sel <= '0';
                end if;

                
                case opcode is
                    when "100000" =>           -- R-type
                        next_state <= S_EX_R;
                    when "111000" | "111001" | "110000" | "110010" | "110011" =>  -- I-ALU
                        next_state <= S_EX_I;
                    when "000011" | "000111" | "001111" | "011111" =>             -- loads/stores
                        next_state <= S_EX_MEM;
                    when "010000" | "010001" =>  -- beq, bne
                        next_state <= S_EX_BR;
                    when "111111" =>             -- B (jump)
                        next_state <= S_EX_J;
                    when "000000" =>             -- NOP
                        PC_LdEn    <= '1';       -- ενημέρωση PC κατευθείαν
                        PC_Sel     <= '0';       -- PC+4
                        next_state <= S_IF;
                    when others =>
                        PC_LdEn    <= '1';       -- ενημέρωση PC σαν NOP
                        next_state <= S_IF;
                end case;

          
            -- S_EX_R: Execute R-type
           
            when S_EX_R =>
                ALU_func    <= Instr(3 downto 0);  -- από func field
                ALU_Bin_sel <= '0';                -- B από RF_B
                ALUOut_WrEn <= '1';                -- γράψε αποτέλεσμα
                next_state  <= S_WB;

         
            -- S_EX_I: Execute I-type ALU
         
            when S_EX_I =>
                ALU_Bin_sel <= '1';   -- B από Immed
                ALUOut_WrEn <= '1';

                -- Επιλογή ALU func ανά εντολή
                case opcode is
                    when "111000" => ALU_func <= "0000";  -- li:  0+Imm
                    when "111001" => ALU_func <= "0000";  -- lui: 0+Imm (το shift γίνεται στο Extender)
                    when "110000" => ALU_func <= "0000";  -- addi
                    when "110010" => ALU_func <= "0010";  -- andi
                    when "110011" => ALU_func <= "0011";  -- ori
                    when others   => ALU_func <= "0000";
                end case;

                next_state <= S_WB;

           
            -- S_EX_MEM: Address Calculation
         
            when S_EX_MEM =>
                ALU_func    <= "0000";  -- ADD: A + Immed
                ALU_Bin_sel <= '1';     -- B από Immed
                ALUOut_WrEn <= '1';
                next_state  <= S_MEM;

       
            -- S_EX_BR: Branch (beq, bne)
      
            when S_EX_BR =>
                ALU_func    <= "0001";  -- SUB
                ALU_Bin_sel <= '0';     -- B από RF_B
                Zero_WrEn   <= '1';     -- αποθήκευση Zero 
                --PC_LdEn     <= '1';
               
                next_state <= S_BR_COMPLETE;
        
           -- S_BR_COMPLETE
            when S_BR_COMPLETE =>
                PC_LdEn <= '1';
                if opcode = "010000" then         -- beq
                    PC_Sel <= Zero;
                elsif opcode = "010001" then      -- bne
                    PC_Sel <= not Zero;
                else
                    PC_Sel <= '0';
                end if;
                next_state <= S_IF;
    
    
           
            -- S_EX_J: Jump (B)
          
            when S_EX_J =>
                PC_LdEn    <= '1';
                PC_Sel     <= '1';   -- PC = PC+4+Immed<<2
                next_state <= S_IF;

          
            -- S_MEM: Memory Access
     
           when S_MEM =>
                case opcode is
                    when "000011" =>   -- LB
                        ByteOp     <= '1';
                        next_state <= S_MEM_WAIT;
                    when "001111" =>   -- LW
                        ByteOp     <= '0';
                        next_state <= S_MEM_WAIT;
                    when "000111" =>   -- SB
                        ByteOp   <= '1';
                        Mem_WrEn <= '1';
                        PC_LdEn  <= '1';
                        next_state <= S_IF;
                    when "011111" =>   -- SW
                        ByteOp   <= '0';
                        Mem_WrEn <= '1';
                        PC_LdEn  <= '1';
                        next_state <= S_IF;
                    when others =>
                        next_state <= S_IF;
                end case;


            when S_MEM_WAIT =>
                    -- Περιμένει την memory output και γράφει στο MDR
                    -- Διατηρούμε το ByteOp για να μη χαθεί η επιλογή byte/word
                    if opcode = "000011" then
                        ByteOp <= '1';
                    else
                        ByteOp <= '0';
                    end if;
                    MDR_WrEn   <= '1';     -- ΕΔΩ γράφεται το MDR (όχι στο S_MEM)
                    next_state <= S_WB;
                

          
            -- S_WB: Write Back
           
            when S_WB =>
                RF_WrEn <= '1';
                PC_LdEn <= '1';   -- ενημέρωση PC με PC+4
                PC_Sel  <= '0';

                -- RF_WrData_sel: 1 για loads (από MDR), 0 αλλιώς (από ALU_Out)
                if opcode = "000011" or opcode = "001111" then
                    RF_WrData_sel <= '1';
                else
                    RF_WrData_sel <= '0';
                end if;

                next_state <= S_IF;

        end case;
    END PROCESS;

end Behavioral;