LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY hex7seg IS
    PORT (
        hex : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        seg : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END hex7seg;

ARCHITECTURE arc OF hex7seg IS
BEGIN
    -- Σειρά bits: g f e d c b a  (seg(6) DOWNTO seg(0)), ενεργά στο '0'
    WITH hex SELECT
        seg <= "1000000"       WHEN "0000", -- 0: abcdef
               "1111001"       WHEN "0001", -- 1: bc
               "0100100"       WHEN "0010", -- 2: abdeg
               "0110000"       WHEN "0011", -- 3: abcdg
               "0011001"       WHEN "0100", -- 4: bcfg
               "0010010"       WHEN "0101", -- 5: acdfg
               "0000010"       WHEN "0110", -- 6: acdefg
               "1111000"       WHEN "0111", -- 7: abc
               "0000000"       WHEN "1000", -- 8: abcdefg
               "0010000"       WHEN "1001", -- 9: abcdfg
               "0001000"       WHEN "1010", -- A: abcefg
               "0000011"       WHEN "1011", -- b: cdefg
               "1000110"       WHEN "1100", -- C: adef
               "0100001"       WHEN "1101", -- d: bcdeg
               "0000110"       WHEN "1110", -- E: adefg
               "0001110"       WHEN "1111", -- F: aefg
               (OTHERS => '1') WHEN OTHERS; -- όλα σβηστά
END arc;