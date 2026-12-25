entity tb_counter is

    generic (
        WIDTH : integer range 1 to 16 := 4
    );

end entity tb_counter;

architecture simulation of tb_counter is

    constant MAX_VALUE : integer := 2**WIDTH-1;

    signal clk       : bit := '0';
    signal enable    : bit := '0';
    signal rst       : bit := '0';
    signal direction : bit := '1';

    signal count : bit_vector(WIDTH-1 downto 0);

    -- Integer to bit_vector conversion
    function to_bits(value : integer) return bit_vector is

        variable result : bit_vector(WIDTH-1 downto 0);
        variable remaining : integer := value;

    begin

        for i in 0 to WIDTH-1 loop

            if remaining mod 2 = 1 then
                result(i) := '1';
            else
                result(i) := '0';
            end if;

            remaining := remaining / 2;

        end loop;

        return result;

    end function;

begin

    DUT : entity work.programmable_counter(rtl)

        generic map (
            WIDTH => WIDTH
        )

        port map (
            clk       => clk,
            enable    => enable,
            rst       => rst,
            direction => direction,
            count     => count
        );

    stimulus : process

        procedure tick(
            reset_value  : bit;
            enable_value : bit;
            dir_value    : bit;
            expected     : integer;
            test_name    : string
        ) is

            variable previous : bit_vector(WIDTH-1 downto 0);

        begin

            previous := count;

            rst       <= reset_value;
            enable    <= enable_value;
            direction <= dir_value;

            wait for 5 ns;

            -- Verify synchronous behavior
            assert count = previous
                report test_name & ": Unexpected change before rising edge"
                severity error;

            clk <= '1';

            wait for 5 ns;

            -- Verify expected result
            assert count = to_bits(expected)
                report test_name & ": Expected " &
                       integer'image(expected)
                severity error;

            clk <= '0';

            wait for 1 ns;

            -- Verify falling edge behavior
            assert count = to_bits(expected)
                report test_name & ": Unexpected change on falling edge"
                severity error;

        end procedure;

    begin

        -- Test 1: Initial reset
        tick('1', '0', '1', 0, "Initial reset");

        -- Test 2: Reset priority
        tick('1', '1', '1', 0, "Reset priority");

        -- Test 3: Exhaustive increment and enable tests
        for value in 0 to MAX_VALUE loop

            tick('0', '0', '1', value, "Hold UP");
            tick('0', '0', '0', value, "Hold DOWN");

            tick(
                '0', '1', '1',
                (value + 1) mod (MAX_VALUE + 1),
                "Increment"
            );

        end loop;

        -- Test 4: Exhaustive decrement
        for value in MAX_VALUE downto 0 loop

            tick('0', '1', '0', value, "Decrement");

        end loop;

        -- Test 5: Reset from nonzero state
        tick('0', '1', '1', 1, "Increment");

        tick('1', '0', '1', 0, "Reset with enable disabled");

        -- Test 6: Synchronous reset with enable active
        tick('0', '1', '1', 1, "Increment");

        tick('1', '1', '1', 0, "Reset with enable active");

        report "All tests passed. WIDTH = " &
               integer'image(WIDTH)
            severity note;

        wait;

    end process;

end architecture simulation;