LIBRARY ieee; 
USE ieee.std_logic_1164.all;

ENTITY mux4 IS 
	GENERIC (
		N : integer := 8  -- Πλάτος δεδομένων
	);
	PORT (
		    sel:    IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		A,B,C,D:    IN STD_LOGIC_VECTOR(N-1 downto 0);
		 output:    OUT STD_LOGIC_VECTOR(N-1 downto 0)
	);
END ENTITY;

ARCHITECTURE behavioral OF mux4 IS 
BEGIN

WITH sel SELECT
  output <= A WHEN "00",
            B WHEN "01",
            C WHEN "10",
            D WHEN OTHERS;
 END ARCHITECTURE;