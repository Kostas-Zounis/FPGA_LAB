# DE10-Lite: 50 MHz board clock and CPU clock
create_clock -name clk50 -period 20.000 [get_ports {MAX10_CLK1_50}]
# CPU clock: register output of board_clock, up to 25 MHz (40 ns)
create_clock -name cpu_clk -period 40.000 [get_registers {*clk_i|clk_r}]
derive_clock_uncertainty
# The two clocks are asynchronous
set_clock_groups -asynchronous -group {clk50} -group {cpu_clk}
# Switches, keys, LEDs and displays: static signals
set_false_path -from [get_ports {KEY[*] SW[*]}]
set_false_path -to   [get_ports {LEDR[*] HEX*}]
