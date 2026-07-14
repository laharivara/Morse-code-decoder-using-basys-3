## CLOCK
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]
## SWITCH (dot/dash)
set_property PACKAGE_PIN V17 [get_ports sw_dot_dash]
set_property IOSTANDARD LVCMOS33 [get_ports sw_dot_dash]
## BUTTONS
set_property PACKAGE_PIN T18 [get_ports btn_enter]   ;# BTNU
set_property IOSTANDARD LVCMOS33 [get_ports btn_enter]
set_property PACKAGE_PIN U17 [get_ports btn_decode]  ;# BTNC
set_property IOSTANDARD LVCMOS33 [get_ports btn_decode]
set_property PACKAGE_PIN T17 [get_ports btn_clear]   ;# BTND
set_property IOSTANDARD LVCMOS33 [get_ports btn_clear]
## 7-SEGMENT (segments)
set_property PACKAGE_PIN W7 [get_ports {seg[0]}]
set_property PACKAGE_PIN W6 [get_ports {seg[1]}]
set_property PACKAGE_PIN U8 [get_ports {seg[2]}]
set_property PACKAGE_PIN V8 [get_ports {seg[3]}]
set_property PACKAGE_PIN U5 [get_ports {seg[4]}]
set_property PACKAGE_PIN V5 [get_ports {seg[5]}]
set_property PACKAGE_PIN U7 [get_ports {seg[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports seg[*]]
## ANODE (digit select)
set_property PACKAGE_PIN U2 [get_ports {an[0]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]
set_property PACKAGE_PIN W4 [get_ports {an[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports an[*]]
