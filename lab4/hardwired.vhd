LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.ALL;
LIBRARY lpm;
USE lpm.lpm_components.ALL;
USE work.hardwiredlib.ALL;

ENTITY hardwired IS
    PORT (
        ir           : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        clock, reset : IN  STD_LOGIC;                       -- reset ενεργό στο '0'
        z            : IN  STD_LOGIC;
        mOPs         : OUT STD_LOGIC_VECTOR(26 DOWNTO 0);
        tstate       : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
    );
END hardwired;

ARCHITECTURE arc OF hardwired IS

    -- Έξοδοι αποκωδικοποιητών και σήματα απαριθμητή
    SIGNAL I        : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL T        : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL cnt      : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL inc, clr : STD_LOGIC;

    -- Οι 37 καταστάσεις του Πίνακα 1
    SIGNAL FETCH1, FETCH2, FETCH3                      : STD_LOGIC;
    SIGNAL NOP1                                        : STD_LOGIC;
    SIGNAL LDAC1, LDAC2, LDAC3, LDAC4, LDAC5           : STD_LOGIC;
    SIGNAL STAC1, STAC2, STAC3, STAC4, STAC5           : STD_LOGIC;
    SIGNAL MVAC1, MOVR1                                : STD_LOGIC;
    SIGNAL JUMP1, JUMP2, JUMP3                         : STD_LOGIC;
    SIGNAL JMPZY1, JMPZY2, JMPZY3, JMPZN1, JMPZN2      : STD_LOGIC;
    SIGNAL JPNZY1, JPNZY2, JPNZY3, JPNZN1, JPNZN2      : STD_LOGIC;
    SIGNAL ADD1, SUB1, INAC1, CLAC1                    : STD_LOGIC;
    SIGNAL AND1, OR1, XOR1, NOT1                       : STD_LOGIC;

BEGIN

    -- 5α. Instantiations των 3 στοιχείων
    inst_dec_ir : dec4to16    PORT MAP (Din => ir,  Dout => I);
    inst_dec_st : dec3to8     PORT MAP (Din => cnt, Dout => T);
    inst_cnt    : counter3bit PORT MAP (clock => clock, inc => inc,
                                        rst => clr, count => cnt);

    -- 5β. Οι 37 καταστάσεις του Πίνακα 1
    -- Ανάκληση εντολής (FETCH: ανεξάρτητη από το I)
    FETCH1 <= T(0);
    FETCH2 <= T(1);
    FETCH3 <= T(2);

    NOP1   <= I(0) AND T(3);                                -- NOP  (0000)

    LDAC1  <= I(1) AND T(3);                                -- LDAC (0001)
    LDAC2  <= I(1) AND T(4);
    LDAC3  <= I(1) AND T(5);
    LDAC4  <= I(1) AND T(6);
    LDAC5  <= I(1) AND T(7);

    STAC1  <= I(2) AND T(3);                                -- STAC (0010)
    STAC2  <= I(2) AND T(4);
    STAC3  <= I(2) AND T(5);
    STAC4  <= I(2) AND T(6);
    STAC5  <= I(2) AND T(7);

    MVAC1  <= I(3) AND T(3);                                -- MVAC (0011)
    MOVR1  <= I(4) AND T(3);                                -- MOVR (0100)

    JUMP1  <= I(5) AND T(3);                                -- JUMP (0101)
    JUMP2  <= I(5) AND T(4);
    JUMP3  <= I(5) AND T(5);

    JMPZY1 <= I(6) AND z       AND T(3);                    -- JMPZ (0110), z = 1
    JMPZY2 <= I(6) AND z       AND T(4);
    JMPZY3 <= I(6) AND z       AND T(5);
    JMPZN1 <= I(6) AND (NOT z) AND T(3);                    -- JMPZ, z = 0
    JMPZN2 <= I(6) AND (NOT z) AND T(4);

    JPNZY1 <= I(7) AND (NOT z) AND T(3);                    -- JPNZ (0111), z = 0
    JPNZY2 <= I(7) AND (NOT z) AND T(4);
    JPNZY3 <= I(7) AND (NOT z) AND T(5);
    JPNZN1 <= I(7) AND z       AND T(3);                    -- JPNZ, z = 1
    JPNZN2 <= I(7) AND z       AND T(4);

    ADD1   <= I(8)  AND T(3);                               -- ADD  (1000)
    SUB1   <= I(9)  AND T(3);                               -- SUB  (1001)
    INAC1  <= I(10) AND T(3);                               -- INAC (1010)
    CLAC1  <= I(11) AND T(3);                               -- CLAC (1011)
    AND1   <= I(12) AND T(3);                               -- AND  (1100)
    OR1    <= I(13) AND T(3);                               -- OR   (1101)
    XOR1   <= I(14) AND T(3);                               -- XOR  (1110)
    NOT1   <= I(15) AND T(3);                               -- NOT  (1111)

    -- 5γ. Σήματα ελέγχου του απαριθμητή
    -- clr: reset (ενεργό στο '0') ή τελευταία κατάσταση κάθε εντολής (18)
    clr <= (NOT reset) OR NOP1   OR LDAC5  OR STAC5  OR MVAC1  OR MOVR1  OR
           JUMP3  OR JMPZY3 OR JMPZN2 OR JPNZY3 OR JPNZN2 OR
           ADD1   OR SUB1   OR INAC1  OR CLAC1  OR AND1   OR OR1    OR XOR1 OR NOT1;

    -- inc: όλες οι υπόλοιπες καταστάσεις (19)
    inc <= FETCH1 OR FETCH2 OR FETCH3 OR
           LDAC1  OR LDAC2  OR LDAC3  OR LDAC4  OR
           STAC1  OR STAC2  OR STAC3  OR STAC4  OR
           JUMP1  OR JUMP2  OR
           JMPZY1 OR JMPZY2 OR JMPZN1 OR
           JPNZY1 OR JPNZY2 OR JPNZN1;

    -- 5δ. Τα 27 σήματα ελέγχου mOPs(26 DOWNTO 0) του Πίνακα 2
    -- Ομάδα 0: mOPs(26 DOWNTO 17)
    mOPs(26) <= FETCH1 OR FETCH3 OR LDAC3 OR STAC3;                         -- ARLOAD
    mOPs(25) <= LDAC1  OR STAC1  OR JUMP1 OR JMPZY1 OR JPNZY1;              -- ARINC
    mOPs(24) <= JUMP3  OR JMPZY3 OR JPNZY3;                                 -- PCLOAD
    mOPs(23) <= FETCH2 OR LDAC1  OR LDAC2  OR STAC1  OR STAC2  OR
                JMPZN1 OR JMPZN2 OR JPNZN1 OR JPNZN2;                       -- PCINC
    mOPs(22) <= FETCH2 OR LDAC1  OR LDAC2  OR LDAC4  OR STAC1  OR STAC2  OR STAC4 OR
                JUMP1  OR JUMP2  OR JMPZY1 OR JMPZY2 OR JPNZY1 OR JPNZY2;   -- DRLOAD
    mOPs(21) <= LDAC2  OR STAC2  OR JUMP2  OR JMPZY2 OR JPNZY2;             -- TRLOAD
    mOPs(20) <= FETCH3;                                                     -- IRLOAD
    mOPs(19) <= MVAC1;                                                      -- RLOAD
    mOPs(18) <= LDAC5  OR MOVR1  OR ADD1   OR SUB1   OR INAC1  OR
                CLAC1  OR AND1   OR OR1    OR XOR1   OR NOT1;               -- ACLOAD
    mOPs(17) <= LDAC5  OR MOVR1  OR ADD1   OR SUB1   OR INAC1  OR
                CLAC1  OR AND1   OR OR1    OR XOR1   OR NOT1;               -- ZLOAD

    -- Ομάδα 1: mOPs(16 DOWNTO 7)
    mOPs(16) <= FETCH2 OR LDAC1  OR LDAC2  OR LDAC4  OR STAC1  OR STAC2  OR
                JUMP1  OR JUMP2  OR JMPZY1 OR JMPZY2 OR JPNZY1 OR JPNZY2;   -- READ
    mOPs(15) <= STAC5;                                                      -- WRITE
    mOPs(14) <= FETCH2 OR LDAC1  OR LDAC2  OR LDAC4  OR STAC1  OR STAC2  OR
                JUMP1  OR JUMP2  OR JMPZY1 OR JMPZY2 OR JPNZY1 OR JPNZY2;   -- MEMBUS
    mOPs(13) <= STAC5;                                                      -- BUSMEM
    mOPs(12) <= FETCH1 OR FETCH3;                                           -- PCBUS
    mOPs(11) <= LDAC2  OR LDAC3  OR LDAC5  OR STAC2  OR STAC3  OR STAC5  OR
                JUMP2  OR JUMP3  OR JMPZY2 OR JMPZY3 OR JPNZY2 OR JPNZY3;   -- DRBUS
    mOPs(10) <= LDAC3  OR STAC3  OR JUMP3  OR JMPZY3 OR JPNZY3;             -- TRBUS
    mOPs(9)  <= MOVR1  OR ADD1   OR SUB1   OR AND1   OR OR1    OR XOR1;     -- RBUS
    mOPs(8)  <= STAC4  OR MVAC1;                                            -- ACBUS
    mOPs(7)  <= AND1;                                                       -- ANDOP

    -- Ομάδα 2: mOPs(6 DOWNTO 0)
    mOPs(6)  <= OR1;                                                        -- OROP
    mOPs(5)  <= XOR1;                                                       -- XOROP
    mOPs(4)  <= NOT1;                                                       -- NOTOP
    mOPs(3)  <= INAC1;                                                      -- ACINC
    mOPs(2)  <= CLAC1;                                                      -- ACZERO
    mOPs(1)  <= ADD1;                                                       -- PLUS
    mOPs(0)  <= SUB1;                                                       -- MINUS

    -- 5ε. Έξοδος τρέχουσας κατάστασης απαριθμητή
    tstate <= cnt;

END arc;