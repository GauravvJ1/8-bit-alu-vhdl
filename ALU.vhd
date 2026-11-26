
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.ALL;
USE ieee.numeric_std.ALL;

ENTITY ALU IS
PORT (
    Clock : IN STD_LOGIC;
    A, B : IN UNSIGNED(7 DOWNTO 0);
    student_id : IN UNSIGNED(3 DOWNTO 0);
    OP : IN UNSIGNED(15 DOWNTO 0);
    Neg : OUT STD_LOGIC;
    R1 : OUT UNSIGNED(3 DOWNTO 0);
    R2 : OUT UNSIGNED(3 DOWNTO 0)
);
END ALU;

ARCHITECTURE calculation OF ALU IS

    SIGNAL Reg1, Reg2, Result : UNSIGNED(7 DOWNTO 0) := (OTHERS => '0');
    SIGNAL Negative : STD_LOGIC := '0';

BEGIN

    Reg1 <= A;
    Reg2 <= B;

    PROCESS(Clock, OP)
    BEGIN
        IF rising_edge(Clock) THEN

            Negative <= '0';

            CASE OP IS

                WHEN "0000000000000001" =>
                    Result <= Reg1 + Reg2;

                WHEN "0000000000000010" =>
                    IF Reg1 < Reg2 THEN
                        Result <= Reg2 - Reg1;
                        Negative <= '1';
                    ELSE
                        Result <= Reg1 - Reg2;
                    END IF;

                WHEN "0000000000000100" =>
                    Result <= NOT Reg1;

                WHEN "0000000000001000" =>
                    Result <= NOT (Reg1 AND Reg2);

                WHEN "0000000000010000" =>
                    Result <= NOT (Reg1 OR Reg2);

                WHEN "0000000000100000" =>
                    Result <= Reg1 AND Reg2;

                WHEN "0000000001000000" =>
                    Result <= Reg1 XOR Reg2;

                WHEN "0000000010000000" =>
                    Result <= Reg1 OR Reg2;

                WHEN "0000000100000000" =>
                    Result <= Reg1 XNOR Reg2;

                WHEN OTHERS =>
                    Result <= (OTHERS => '0');

            END CASE;
        END IF;
    END PROCESS;

    R1 <= Result(3 DOWNTO 0);
    R2 <= Result(7 DOWNTO 4);
    Neg <= Negative;

END calculation;
