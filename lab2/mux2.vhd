LIBRARY ieee; 
USE ieee.std_logic_1164.all;

ENTITY mux2 IS 
	GENERIC (
		N : integer := 8  -- Πλάτος δεδομένων
	);
	PORT (
		sel:    IN STD_LOGIC;
		A,B:    IN STD_LOGIC_VECTOR(N-1 downto 0);
		output: OUT STD_LOGIC_VECTOR(N-1 downto 0)
	);
END ENTITY;

ARCHITECTURE behavioral OF mux2 IS 
BEGIN

 output<=A WHEN sel='0' ELSE B; 
END ARCHITECTURE;