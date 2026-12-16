LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY dec4to16 IS
    PORT (
        Din  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        Dout : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
END dec4to16;

ARCHITECTURE arc OF dec4to16 IS
BEGIN
    WITH Din SELECT
        Dout <= "0000000000000001" WHEN "0000", --  0: INOP
                "0000000000000010" WHEN "0001", --  1: ILDAC
                "0000000000000100" WHEN "0010", --  2: ISTAC
                "0000000000001000" WHEN "0011", --  3: IMVAC
                "0000000000010000" WHEN "0100", --  4: IMOVR
                "0000000000100000" WHEN "0101", --  5: IJUMP
                "0000000001000000" WHEN "0110", --  6: IJMPZ
                "0000000010000000" WHEN "0111", --  7: IJPNZ
                "0000000100000000" WHEN "1000", --  8: IADD
                "0000001000000000" WHEN "1001", --  9: ISUB
                "0000010000000000" WHEN "1010", -- 10: IINAC
                "0000100000000000" WHEN "1011", -- 11: ICLAC
                "0001000000000000" WHEN "1100", -- 12: IAND
                "0010000000000000" WHEN "1101", -- 13: IOR
                "0100000000000000" WHEN "1110", -- 14: IXOR
                "1000000000000000" WHEN "1111", -- 15: INOT
                (OTHERS => '0')    WHEN OTHERS;
END arc;