LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY adder8bit IS
PORT (a, b: IN STD_LOGIC_VECTOR(7 DOWNTO 0);
		 cin: IN STD_LOGIC;
			S: OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
		cout: OUT STD_LOGIC);
END adder8bit;

ARCHITECTURE chain OF adder8bit IS

  COMPONENT adder1bit
    PORT (A, B: IN STD_LOGIC;
				cin: IN STD_LOGIC;
				 S: OUT STD_LOGIC;
			 cout: OUT STD_LOGIC);
  END COMPONENT;
  
 SIGNAL p : std_logic_vector(8 downto 0);    -- 9 κόμβοι για 8 βαθμίδες
  
 BEGIN
  p(0) <= cin;                                -- αρχή αλυσίδας
  gen: for i in 0 to 7 generate
    u: adder1bit port map (a    => a(i), 
									b    => b(i), 
									cin  => p(i), 
									s    => s(i), 
									cout => p(i+1));
  END GENERATE;
 cout <= p(8);                                  -- τέλος αλυσίδας
END chain;