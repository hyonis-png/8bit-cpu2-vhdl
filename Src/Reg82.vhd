library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Reg82 is
    port(
        clk   : in  std_logic;
        reset : in  std_logic;                 -- active-high reset
        D     : in  unsigned(7 downto 0);      -- 8-bit input
        Q     : out unsigned(7 downto 0)       -- 8-bit output
    );
end Reg82;

architecture Behavioral of Reg82 is
    signal reg_data : unsigned(7 downto 0) := (others => '0');
begin

    process(clk, reset)
    begin
        if reset = '1' then                   -- reset clears register
            reg_data <= (others => '0');
        elsif rising_edge(clk) then           -- latch new data
            reg_data <= D;
        end if;
    end process;

    Q <= reg_data;

end Behavioral;
