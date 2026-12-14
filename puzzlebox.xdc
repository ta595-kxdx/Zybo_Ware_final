## Port names match create_bd.tcl. Fill the Pmod pins from Digilent's master XDC
## for YOUR board (Zybo / Zybo Z7-10 / Z7-20): each commented line names the Pmod pin.

## ---- On-board buttons, switches, LEDs (same on Zybo and Zybo Z7; verify vs master XDC)
set_property -dict {PACKAGE_PIN K18 IOSTANDARD LVCMOS33} [get_ports {btns_4bits[0]}]
set_property -dict {PACKAGE_PIN P16 IOSTANDARD LVCMOS33} [get_ports {btns_4bits[1]}]
set_property -dict {PACKAGE_PIN K19 IOSTANDARD LVCMOS33} [get_ports {btns_4bits[2]}]
set_property -dict {PACKAGE_PIN Y16 IOSTANDARD LVCMOS33} [get_ports {btns_4bits[3]}]
set_property -dict {PACKAGE_PIN G15 IOSTANDARD LVCMOS33} [get_ports {sws_4bits[0]}]
set_property -dict {PACKAGE_PIN P15 IOSTANDARD LVCMOS33} [get_ports {sws_4bits[1]}]
set_property -dict {PACKAGE_PIN W13 IOSTANDARD LVCMOS33} [get_ports {sws_4bits[2]}]
set_property -dict {PACKAGE_PIN T16 IOSTANDARD LVCMOS33} [get_ports {sws_4bits[3]}]
set_property -dict {PACKAGE_PIN M14 IOSTANDARD LVCMOS33} [get_ports {leds_4bits[0]}]
set_property -dict {PACKAGE_PIN M15 IOSTANDARD LVCMOS33} [get_ports {leds_4bits[1]}]
set_property -dict {PACKAGE_PIN G14 IOSTANDARD LVCMOS33} [get_ports {leds_4bits[2]}]
set_property -dict {PACKAGE_PIN D18 IOSTANDARD LVCMOS33} [get_ports {leds_4bits[3]}]

## ---- Pmod OLEDrgb (12-pin) on JB  (replace <JBx> with the package pin of that Pmod pin)
# set_property -dict {PACKAGE_PIN <JB1>  IOSTANDARD LVCMOS33} [get_ports {oled_cs[0]}]      ;# pin 1  CS
# set_property -dict {PACKAGE_PIN <JB2>  IOSTANDARD LVCMOS33} [get_ports oled_sdin]    ;# pin 2  MOSI
# set_property -dict {PACKAGE_PIN <JB4>  IOSTANDARD LVCMOS33} [get_ports oled_sclk]    ;# pin 4  SCLK
# set_property -dict {PACKAGE_PIN <JB7>  IOSTANDARD LVCMOS33} [get_ports {oled_ctl[0]}] ;# pin 7  D/C
# set_property -dict {PACKAGE_PIN <JB8>  IOSTANDARD LVCMOS33} [get_ports {oled_ctl[1]}] ;# pin 8  RES
# set_property -dict {PACKAGE_PIN <JB9>  IOSTANDARD LVCMOS33} [get_ports {oled_ctl[2]}] ;# pin 9  VCCEN
# set_property -dict {PACKAGE_PIN <JB10> IOSTANDARD LVCMOS33} [get_ports {oled_ctl[3]}] ;# pin 10 PMODEN

## ---- Pmod JSTK2 on JC (top row)
# set_property -dict {PACKAGE_PIN <JC1> IOSTANDARD LVCMOS33} [get_ports {jstk_cs[0]}]
# set_property -dict {PACKAGE_PIN <JC2> IOSTANDARD LVCMOS33} [get_ports jstk_mosi]
# set_property -dict {PACKAGE_PIN <JC3> IOSTANDARD LVCMOS33} [get_ports jstk_miso]
# set_property -dict {PACKAGE_PIN <JC4> IOSTANDARD LVCMOS33} [get_ports jstk_sck]

## ---- Pmod GYRO on JD
# set_property -dict {PACKAGE_PIN <JD1> IOSTANDARD LVCMOS33} [get_ports {gyro_cs[0]}]
# set_property -dict {PACKAGE_PIN <JD2> IOSTANDARD LVCMOS33} [get_ports gyro_mosi]
# set_property -dict {PACKAGE_PIN <JD3> IOSTANDARD LVCMOS33} [get_ports gyro_miso]
# set_property -dict {PACKAGE_PIN <JD4> IOSTANDARD LVCMOS33} [get_ports gyro_sck]
# set_property -dict {PACKAGE_PIN <JD7> IOSTANDARD LVCMOS33} [get_ports {gyro_int[0]}]
# set_property -dict {PACKAGE_PIN <JD8> IOSTANDARD LVCMOS33} [get_ports {gyro_int[1]}]

## ---- Pmod KYPD on JE : columns = pins 1-4 (out), rows = pins 7-10 (in, pulled up)
# set_property -dict {PACKAGE_PIN <JE1>  IOSTANDARD LVCMOS33} [get_ports {kypd_col[0]}]
# set_property -dict {PACKAGE_PIN <JE2>  IOSTANDARD LVCMOS33} [get_ports {kypd_col[1]}]
# set_property -dict {PACKAGE_PIN <JE3>  IOSTANDARD LVCMOS33} [get_ports {kypd_col[2]}]
# set_property -dict {PACKAGE_PIN <JE4>  IOSTANDARD LVCMOS33} [get_ports {kypd_col[3]}]
# set_property -dict {PACKAGE_PIN <JE7>  IOSTANDARD LVCMOS33 PULLUP true} [get_ports {kypd_row[0]}]
# set_property -dict {PACKAGE_PIN <JE8>  IOSTANDARD LVCMOS33 PULLUP true} [get_ports {kypd_row[1]}]
# set_property -dict {PACKAGE_PIN <JE9>  IOSTANDARD LVCMOS33 PULLUP true} [get_ports {kypd_row[2]}]
# set_property -dict {PACKAGE_PIN <JE10> IOSTANDARD LVCMOS33 PULLUP true} [get_ports {kypd_row[3]}]

## ---- Pmod SSD on JA : bits 0-6 = segments A-G (pins 1-4, 7-9), bit 7 = C (pin 10)
# set_property -dict {PACKAGE_PIN <JA1>  IOSTANDARD LVCMOS33} [get_ports {ssd_out[0]}]
# set_property -dict {PACKAGE_PIN <JA2>  IOSTANDARD LVCMOS33} [get_ports {ssd_out[1]}]
# set_property -dict {PACKAGE_PIN <JA3>  IOSTANDARD LVCMOS33} [get_ports {ssd_out[2]}]
# set_property -dict {PACKAGE_PIN <JA4>  IOSTANDARD LVCMOS33} [get_ports {ssd_out[3]}]
# set_property -dict {PACKAGE_PIN <JA7>  IOSTANDARD LVCMOS33} [get_ports {ssd_out[4]}]
# set_property -dict {PACKAGE_PIN <JA8>  IOSTANDARD LVCMOS33} [get_ports {ssd_out[5]}]
# set_property -dict {PACKAGE_PIN <JA9>  IOSTANDARD LVCMOS33} [get_ports {ssd_out[6]}]
# set_property -dict {PACKAGE_PIN <JA10> IOSTANDARD LVCMOS33} [get_ports {ssd_out[7]}]
