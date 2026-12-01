LIBRARY ieee;
USE ieee.std_logic_1164.all;

PACKAGE mseqlib IS

  COMPONENT mseq_rom
    PORT (address : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
          clock   : IN  STD_LOGIC := '1';
          q       : OUT STD_LOGIC_VECTOR(35 DOWNTO 0));
  END COMPONENT;

  COMPONENT regnbit
    GENERIC (n : INTEGER := 8);
    PORT (din         : IN  STD_LOGIC_VECTOR(n-1 DOWNTO 0);
          clk, rst, ld : IN  STD_LOGIC;
          inc         : IN  STD_LOGIC;
          dout        : OUT STD_LOGIC_VECTOR(n-1 DOWNTO 0));
  END COMPONENT;

  COMPONENT mux4
    GENERIC (N : INTEGER := 8);  -- Πλάτος δεδομένων
    PORT (sel        : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
          A, B, C, D : IN  STD_LOGIC_VECTOR(N-1 DOWNTO 0);
          output     : OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0));
  END COMPONENT;

END PACKAGE mseqlib;