entity tb_counter is

     generic (
        WIDTH : integer range 1 to 16 := 4
    );

end entity tb_counter;

architecture simulation of tb_counter is

    signal clk       : bit := '0';
    signal enable    : bit := '0';
    signal rst       : bit := '0';
    signal direction : bit := '1';
    signal count     : bit_vector(WIDTH-1 downto 0);

begin

    DUT : entity work.counter(rtl)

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
    begin

        -- Test 1: Reset

        rst <= '1';

        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;

        assert count = "0000"
            report "Reset failed"
            severity error;

        clk <= '0';

        -- Test 2: Increment

        rst <= '0';
        enable <= '1';
        direction <= '1';

        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;

        assert count = "0001"
            report "Increment failed"
            severity error;

        clk <= '0';

        -- Test 3: Second increment

        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;

        assert count = "0010"
            report "Second increment failed"
            severity error;

        clk <= '0';

        -- Test 4: Decrement

        direction <= '0';

        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;

        assert count = "0001"
            report "Decrement failed"
            severity error;

        clk <= '0';

        -- Test 5: Enable disabled

        enable <= '0';

        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;

        assert count = "0001"
            report "Enable test failed"
            severity error;

        clk <= '0';

        report "Basic tests completed"
            severity note;

        wait;

    end process;

end architecture simulation;