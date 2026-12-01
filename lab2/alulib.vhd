LIBRARY ieee;
USE ieee.std_logic_1164.all;

PACKAGE alulib IS

  COMPONENT adder1bit
    PORT (A, B : IN STD_LOGIC;
          cin  : IN STD_LOGIC;
          S    : OUT STD_LOGIC;
          cout : OUT STD_LOGIC);
  END COMPONENT;

  COMPONENT adder8bit
    PORT (a, b : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
          cin  : IN STD_LOGIC;
          S    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
          cout : OUT STD_LOGIC);
  END COMPONENT;

  COMPONENT mux2
    GENERIC (N : integer := 8);
    PORT (sel    : IN STD_LOGIC;
          A, B   : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
          output : OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0));
  END COMPONENT;

  COMPONENT mux4
    GENERIC (N : integer := 8);
    PORT (sel        : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
          A, B, C, D : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
          output     : OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0));
  END COMPONENT;

END PACKAGE alulib;