# Project     : Getting Started with ZedBoard
# File        : zedboard_switch_to_led.xdc
# Author      : Kishore Kumar S
# Board       : ZedBoard (Zynq-7000)
#
# Description :
#   XDC constraints file for the Switch-to-LED bring-up project.
#   This file maps Verilog ports to physical FPGA pins on the ZedBoard
#   and defines the required electrical I/O standards.
#
# Source :
#   All pin locations are taken from the official
#   ZedBoard Hardware User Guide (Avnet).
#
# Notes :
#   - All user switches and LEDs operate at 3.3V
#   - IO standard used: LVCMOS33
#   - This file defines physical reality; RTL alone is insufficient

# ============================================================
# Slide Switches (SW0–SW7) → FPGA Pins
# ============================================================

# SW0 mapped to FPGA pin F22
set_property PACKAGE_PIN F22 [get_ports {sw[0]}]

# SW1 mapped to FPGA pin G22
set_property PACKAGE_PIN G22 [get_ports {sw[1]}]

# SW2 mapped to FPGA pin H22
set_property PACKAGE_PIN H22 [get_ports {sw[2]}]

# SW3 mapped to FPGA pin F21
set_property PACKAGE_PIN F21 [get_ports {sw[3]}]

# SW4 mapped to FPGA pin H19
set_property PACKAGE_PIN H19 [get_ports {sw[4]}]

# SW5 mapped to FPGA pin H18
set_property PACKAGE_PIN H18 [get_ports {sw[5]}]

# SW6 mapped to FPGA pin H17
set_property PACKAGE_PIN H17 [get_ports {sw[6]}]

# SW7 mapped to FPGA pin M15
set_property PACKAGE_PIN M15 [get_ports {sw[7]}]

# All switch inputs use 3.3V CMOS logic
set_property IOSTANDARD LVCMOS33 [get_ports sw[*]]

# ============================================================
# User LEDs (LD0–LD7) → FPGA Pins
# ============================================================

# LD0 driven by FPGA pin T22
set_property PACKAGE_PIN T22 [get_ports {led[0]}]

# LD1 driven by FPGA pin T21
set_property PACKAGE_PIN T21 [get_ports {led[1]}]

# LD2 driven by FPGA pin U22
set_property PACKAGE_PIN U22 [get_ports {led[2]}]

# LD3 driven by FPGA pin U21
set_property PACKAGE_PIN U21 [get_ports {led[3]}]

# LD4 driven by FPGA pin V22
set_property PACKAGE_PIN V22 [get_ports {led[4]}]

# LD5 driven by FPGA pin W22
set_property PACKAGE_PIN W22 [get_ports {led[5]}]

# LD6 driven by FPGA pin U19
set_property PACKAGE_PIN U19 [get_ports {led[6]}]

# LD7 driven by FPGA pin U14
set_property PACKAGE_PIN U14 [get_ports {led[7]}]

# All LED outputs use 3.3V CMOS logic
set_property IOSTANDARD LVCMOS33 [get_ports led[*]]
