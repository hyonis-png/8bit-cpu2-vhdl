library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity lab6 is
    port(
        Clk : in  std_logic;                   -- clock signal
        A,B : in  signed(7 downto 0);          -- input operands
        Op : in  unsigned(15 downto 0);        -- 16-bit microcode (one-hot)
        R  : out signed(7 downto 0)            -- ALU result
    );
end lab6;

architecture Behavioral of lab6 is

    signal Reg1, Reg2, Reg3 : signed(7 downto 0) := (others => '0');

begin

    Reg1 <= A;
    Reg2 <= B;
    R    <= Reg3;

    process(Clk)
    begin
        if rising_edge(Clk) then
            case Op is

                when "0000000000000001" =>              -- NOP
                    Reg3 <= Reg3;

                when "0000000000000010" =>              -- ADD
                    Reg3 <= Reg1 + Reg2;

                when "0000000000000100" =>              -- SUB
                    Reg3 <= Reg1 - Reg2;

                when "0000000000001000" =>              -- NOT A
                    Reg3 <= not Reg1;

                when "0000000000010000" =>              -- NAND
                    Reg3 <= not (Reg1 and Reg2);

                when "0000000000100000" =>              -- NOR
                    Reg3 <= not (Reg1 or Reg2);

                when "0000000001000000" =>              -- AND
                    Reg3 <= Reg1 and Reg2;

                when "0000000010000000" =>              -- OR
                    Reg3 <= Reg1 or Reg2;

                when "0000000100000000" =>              -- XOR
                    Reg3 <= Reg1 xor Reg2;

                when "0000001000000000" =>              -- ROR A by 2
                    Reg3 <= Reg1(1) & Reg1(0) & Reg1(7) & Reg1(6) &
                            Reg1(5) & Reg1(4) & Reg1(3) & Reg1(2);

                when "0000010000000000" =>              -- SRL A by 2
                    Reg3 <= signed("00" & std_logic_vector(Reg1(7 downto 2)));

                when others =>
                    Reg3 <= (others => '0');

            end case;
        end if;
    end process;

end Behavioral;



