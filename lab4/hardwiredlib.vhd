LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

PACKAGE hardwiredlib IS

    COMPONENT dec4to16 IS
        PORT (
            Din  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
            Dout : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT dec3to8 IS
        PORT (
            Din  : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
            Dout : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT counter3bit IS
        PORT (
            clock, inc, rst : IN  STD_LOGIC;
            count           : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
        );
    END COMPONENT;

END hardwiredlib;