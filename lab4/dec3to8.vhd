LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY dec3to8 IS
    PORT (
        Din  : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
        Dout : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END dec3to8;

ARCHITECTURE arc OF dec3to8 IS
BEGIN
    WITH Din SELECT
        Dout <= "00000001"      WHEN "000", -- T0 (FETCH1)
                "00000010"      WHEN "001", -- T1 (FETCH2)
                "00000100"      WHEN "010", -- T2 (FETCH3)
                "00001000"      WHEN "011", -- T3
                "00010000"      WHEN "100", -- T4
                "00100000"      WHEN "101", -- T5
                "01000000"      WHEN "110", -- T6
                "10000000"      WHEN "111", -- T7
                (OTHERS => '0') WHEN OTHERS;
END arc;