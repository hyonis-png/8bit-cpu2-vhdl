library ieee;
use ieee.std_logic_1164.all;

entity fsm92 is
    port(
        data_in      : in  std_logic;                     -- extra input (can ignore for now)
        clk          : in  std_logic;
        reset        : in  std_logic;                     -- active-high
        current_state: out std_logic_vector(3 downto 0);  -- to 4-to-16 decoder
        student_id   : out std_logic_vector(3 downto 0)   -- to 7-seg (via sseg)
    );
end entity;

architecture rtl of fsm92 is
    -- 9 states: 0..8
    type state_type is (S0, S1, S2, S3, S4, S5, S6, S7, S8);
    signal cs, ns : state_type;
begin

    --------------------------------------------------------------------
    -- State register (flip-flops)
    --------------------------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            cs <= S0;                        -- start at state 0
        elsif rising_edge(clk) then
            cs <= ns;                        -- go to next state
        end if;
    end process;

    --------------------------------------------------------------------
    -- Next state logic: simple up-counter 0→1→…→8→0
    --------------------------------------------------------------------
    process(cs)
    begin
        case cs is
            when S0 => ns <= S1;
            when S1 => ns <= S2;
            when S2 => ns <= S3;
            when S3 => ns <= S4;
            when S4 => ns <= S5;
            when S5 => ns <= S6;
            when S6 => ns <= S7;
            when S7 => ns <= S8;
            when S8 => ns <= S0;
        end case;
    end process;

    --------------------------------------------------------------------
    -- Outputs: encode state number on 4-bit buses
    --------------------------------------------------------------------
    with cs select
        current_state <= "0000" when S0,  -- 0
                         "0001" when S1,  -- 1
                         "0010" when S2,  -- 2
                         "0011" when S3,  -- 3
                         "0100" when S4,  -- 4
                         "0101" when S5,  -- 5
                         "0110" when S6,  -- 6
                         "0111" when S7,  -- 7
                         "1000" when S8;  -- 8

    -- for now, just mirror current_state onto student_id
    student_id <= current_state;

end rtl;
