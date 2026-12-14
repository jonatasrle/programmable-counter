entity programmable_counter is

    generic (WIDTH : integer := 8);

    port(
        clk : in bit;
        enable : in bit;
        rst : in bit;
        direction: in bit;
        count : out bit_vector(WIDTH-1 downto 0)
    );
    end entity programmable_counter;

architecture rtl of programmable_counter is

    signal count_reg : bit_vector(WIDTH-1 downto 0);
    
begin

    count <= count_reg;

    process(clk)
    variable toggle: bit;

    begin
        if clk'event and clk = '1' then

            if rst = '1' then
            count_reg <= (others => '0');

            elsif enable = '1' then
            
                toggle := '1';

                for i in 0 to WIDTH-1 loop
                    
                    count_reg(i) <= count_reg(i) xor toggle;

                    if direction = '1' then
                        toggle := toggle and count_reg(i);
                    else
                        toggle := toggle and not count_reg(i);
                    end if;

                end loop;
                                
            end if;
        end if;
    end process;

end architecture rtl;