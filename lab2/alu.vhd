LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE work.alulib.all;

ENTITY alu IS
  GENERIC (n : integer := 8);
  PORT  (ac   : in  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
         db   : in  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
         alus : in  STD_LOGIC_VECTOR(7 DOWNTO 1);
         dout : out STD_LOGIC_VECTOR(n-1 DOWNTO 0));
END alu;

ARCHITECTURE arch OF alu IS
SIGNAL zeros   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL notdb   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL x       : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL y       : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL arith   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL and_r   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL or_r    : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL xor_r   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL not_r   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL logic   : STD_LOGIC_VECTOR(n-1 DOWNTO 0);
SIGNAL sel_bus : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL sel_log : STD_LOGIC_VECTOR(1 DOWNTO 0);

BEGIN
 zeros   <= (others => '0');
 notdb   <= NOT db;
 and_r   <= ac AND db;
 or_r    <= ac OR db;
 xor_r   <= ac XOR db;
 not_r   <= NOT ac;
 sel_bus <= alus(2) & alus(3);
 sel_log <= alus(5) & alus(6);
 
 mux_ac      : mux2 PORT MAP      (sel => alus(1), A => zeros, B => ac, output => x);
 mux_logic   : mux4 PORT MAP      (sel => sel_log, A => and_r, B => or_r, C => xor_r, D => not_r, output => logic);
 mux_bus     : mux4 PORT MAP      (sel => sel_bus, A => zeros, B => db, C => notdb, D => zeros, output => y); 
 adder_arith : adder8bit PORT MAP (a => x, b => y, cin => alus(4), S => arith, cout => open);
 mux_out     : mux2 PORT MAP      (sel => alus(7), A => arith, B => logic, output => dout);
   
END arch;