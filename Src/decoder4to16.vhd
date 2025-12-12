library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decoder4to16 is
    port (
        sel : in  std_logic_vector(3 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end decoder4to16;

architecture rtl of decoder4to16 is
begin
    process(sel)
    begin
        y <= (others => '0');
        y(to_integer(unsigned(sel))) <= '1';
    end process;
end rtl;
