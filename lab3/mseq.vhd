LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;       -- για το "+ 1" στο plus1
LIBRARY lpm;
USE lpm.lpm_components.all;
USE work.mseqlib.all;                  -- components: mseq_rom, regnbit, mux4

ENTITY mseq IS
  PORT (ir           : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);    -- 4 LSB του καταχωρητή εντολών (opcode)
        clock, reset : IN  STD_LOGIC;                       -- ρολόι, reset ενεργό στο '0'
        z            : IN  STD_LOGIC;                       -- σημαία μηδενός (για JMPZ / JPNZ)
        code         : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);   -- ολόκληρη η μικροεντολή (για debugging)
        mOPs         : OUT STD_LOGIC_VECTOR(26 DOWNTO 0));  -- τα 27 σήματα ελέγχου της ΚΜΕ
END mseq;

ARCHITECTURE arc OF mseq IS

SIGNAL rom_q      : STD_LOGIC_VECTOR(35 DOWNTO 0);  -- έξοδος ROM: η τρέχουσα μικροεντολή (SEL | mOPs | ADDR)

SIGNAL addr,                                        -- πεδίο ADDR της μικροεντολής (διεύθυνση άλματος)
       map_addr,                                    -- MAP: ir & "00" = αρχή της εντολής (ir x 4)
       cur_addr,                                    -- τρέχουσα διεύθυνση (έξοδος του Register)
       plus1,                                       -- τρέχουσα διεύθυνση + 1 (επόμενη στη σειρά)
       next_addr,                                   -- επόμενη διεύθυνση (έξοδος του μεγάλου mux)
       zeros      : STD_LOGIC_VECTOR(5 DOWNTO 0);   -- σταθερά 0 για την αχρησιμοποίητη είσοδο 3

SIGNAL cond,                                        -- πεδίο Cond (COND1 COND2) της μικροεντολής
       sel        : STD_LOGIC_VECTOR(1 DOWNTO 0);   -- S1 S0: επιλογή του μεγάλου mux

SIGNAL bt,                                          -- πεδίο BT της μικροεντολής (= S1)
       cond_out   : STD_LOGIC;                      -- έξοδος του μικρού mux (1, z, z', 0)

BEGIN

-- Σπάσιμο της μικροεντολής σε πεδία (Σχήμα 2)
cond     <= rom_q(35 DOWNTO 34);   -- COND1 COND2
bt       <= rom_q(33);             -- BT
addr     <= rom_q(5 DOWNTO 0);     -- ADDR

-- Οι τρεις υποψήφιες επόμενες διευθύνσεις
map_addr <= ir & "00";             -- αποκωδικοποίηση εντολής (π.χ. LDAC 0001 -> 4)
plus1    <= cur_addr + 1;          -- συνέχεια στην επόμενη μικροεντολή
zeros    <= (OTHERS => '0');       -- είσοδος 3: δεν επιλέγεται ποτέ

-- Λογική S1, S0 (δεξί μέρος του Σχήματος 1)
sel      <= bt & (NOT cond_out);   -- S1 = BT, S0 = αντιστροφή του μικρού mux

-- Έξοδοι
code     <= rom_q;                 -- ολόκληρη η μικροεντολή
mOPs     <= rom_q(32 DOWNTO 6);    -- μόνο το πεδίο των σημάτων ελέγχου

-- Μικρός mux συνθήκης: επιλέγει 1 / z / z' / 0 ανάλογα με το Cond
WITH cond SELECT
  cond_out <= '1'    WHEN "00",    -- πάντα: χωρίς άλμα (ή MAP αν BT = 1)
              z      WHEN "01",    -- JMPZ: συνέχεια αν z = 1, αλλιώς ADDR
              NOT z  WHEN "10",    -- JPNZ: συνέχεια αν z = 0, αλλιώς ADDR
              '0'    WHEN OTHERS;  -- πάντα άλμα στο ADDR

-- Register: κρατά την τρέχουσα διεύθυνση για το +1
addr_reg : regnbit GENERIC MAP (n => 6)
                   PORT MAP (din  => next_addr,  -- φορτώνει την επόμενη διεύθυνση
                             dout => cur_addr,   -- τρέχουσα διεύθυνση
                             clk  => clock,
                             rst  => reset,      -- reset ενεργό στο '0'
                             ld   => '1',        -- φόρτωση σε κάθε παλμό
                             inc  => '0');       -- δεν χρησιμοποιείται (το +1 το κάνει το plus1)

-- ROM μικροκώδικα: καταχωρεί εσωτερικά τη διεύθυνση, γι' αυτό παίρνει την ΕΠΟΜΕΝΗ διεύθυνση
rom : mseq_rom PORT MAP (address => next_addr,
                         clock   => clock,
                         q       => rom_q);

-- Μεγάλος mux: επιλογή επόμενης διεύθυνσης
next_mux : mux4 GENERIC MAP (N => 6)
                PORT MAP (sel    => sel,
                          A      => plus1,      -- 0: +1
                          B      => addr,       -- 1: ADDR (άλμα)
                          C      => map_addr,   -- 2: MAP (αποκωδικοποίηση)
                          D      => zeros,      -- 3: δεν χρησιμοποιείται
                          output => next_addr);

END arc;

