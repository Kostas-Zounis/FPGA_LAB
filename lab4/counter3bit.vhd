LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.ALL;   -- για το cnt + 1

ENTITY counter3bit IS
    PORT (
        clock, inc, rst : IN  STD_LOGIC;                    -- rst ενεργό στο '1', σύγχρονο
        count           : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
    );
END counter3bit;

ARCHITECTURE arc OF counter3bit IS
    SIGNAL cnt : STD_LOGIC_VECTOR(2 DOWNTO 0);
BEGIN
    PROCESS(clock)
    BEGIN
        IF rising_edge(clock) THEN
            IF rst = '1' THEN                -- προτεραιότητα στο clear
                cnt <= (OTHERS => '0');
            ELSIF inc = '1' THEN
                cnt <= cnt + 1;
            END IF;                          -- αλλιώς: hold
        END IF;
    END PROCESS;

    count <= cnt;
END arc;