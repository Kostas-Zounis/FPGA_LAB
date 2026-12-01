LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY alu_timing_top IS
  PORT  (clk  : IN  STD_LOGIC;
         ac   : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
         db   : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
         alus : IN  STD_LOGIC_VECTOR(7 DOWNTO 1);
         dout : OUT STD_LOGIC_VECTOR(7 DOWNTO 0));
END alu_timing_top;

ARCHITECTURE arc OF alu_timing_top IS
SIGNAL ac_r, db_r, dout_c : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL alus_r             : STD_LOGIC_VECTOR(7 DOWNTO 1);

BEGIN
 PROCESS(clk)
 BEGIN
   IF rising_edge(clk) THEN
     ac_r   <= ac;
     db_r   <= db;
     alus_r <= alus;
     dout   <= dout_c;
   END IF;
 END PROCESS;

 alu_i : ENTITY work.alu PORT MAP (ac_r, db_r, alus_r, dout_c);

END arc;