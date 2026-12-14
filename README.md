# Zybo Puzzlebox – block design, software, and build steps

Games flow: TITLE → 1 KEYPAD code → 2 SWITCH pattern → 3 JOYSTICK sequence → 4 GYRO 90° turn → WIN.
99 s timer (SSD + OLED bar), −5 s per mistake, any state → LOSE at 0 s, BTN3 = reset.

> The proposal PDF lists a 128×32 mono OLED. This design uses the **Pmod OLEDrgb** (96×64, 16-bit colour,
> SSD1331 controller, 12-pin) instead, so it needs a full 12-pin Pmod port and an SPI + 4 control lines.
> The PDF also says the PL "dictates the FSM"; here the FSM runs as bare-metal C on the Zynq PS and the PL
> provides the peripheral interfaces. Same behaviour, far less HDL.

## 1. Block design

Clock: `FCLK_CLK0` = 100 MHz → all AXI slaves and the SPI `ext_spi_clk`. One `Processor System Reset`.
One AXI Interconnect (`ps7_0_axi_periph`) fans `M_AXI_GP0` out to 9 slaves.

| Cell (instance name)   | IP              | Config                                   | External ports (to XDC)                                  |
|------------------------|-----------------|------------------------------------------|----------------------------------------------------------|
| processing_system7_0   | ZYNQ7 PS        | board preset, M_AXI_GP0 on, FCLK0 100 MHz| DDR, FIXED_IO                                            |
| rst_ps7_0_100M         | Proc Sys Reset  | default                                  | –                                                        |
| axi_gpio_0             | AXI GPIO (dual) | ch1 4-in, ch2 4-in                       | `btns_4bits[3:0]`, `sws_4bits[3:0]`                      |
| axi_gpio_1             | AXI GPIO        | 4-out                                    | `leds_4bits[3:0]`                                        |
| axi_gpio_kypd          | AXI GPIO (dual) | ch1 4-out, ch2 4-in                      | `kypd_col[3:0]`, `kypd_row[3:0]`                         |
| axi_gpio_ssd           | AXI GPIO        | 8-out                                    | `ssd_out[7:0]`                                           |
| axi_gpio_oled          | AXI GPIO        | 4-out                                    | `oled_ctl[3:0]` = D/C, RES, VCCEN, PMODEN                |
| axi_gpio_gyro          | AXI GPIO        | 2-in (optional)                          | `gyro_int[1:0]`                                          |
| axi_quad_spi_oled      | AXI Quad SPI    | Standard, SCK ratio 16 (6.25 MHz), MISO tied low | `oled_sclk`, `oled_sdin`, `oled_cs[0]`           |
| axi_quad_spi_jstk      | AXI Quad SPI    | Standard, ratio 128 (≈0.78 MHz)          | `jstk_sck`, `jstk_mosi`, `jstk_miso`, `jstk_cs[0]`       |
| axi_quad_spi_gyro      | AXI Quad SPI    | Standard, ratio 16 (6.25 MHz)            | `gyro_sck`, `gyro_mosi`, `gyro_miso`, `gyro_cs[0]`       |

Your "1st block design" screenshot (PS + 2 GPIOs for buttons and LEDs) is the starting point; this extends it
with the switches on GPIO 0 ch2 and the Pmod blocks above. SPI modes (JSTK2 = mode 0, OLED and GYRO = mode 3)
are set in software, not in the IP.

Pmod → port mapping used in `puzzlebox.xdc`: SSD→JA, OLEDrgb→JB (12-pin), JSTK2→JC, GYRO→JD, KYPD→JE.
Take the package pins from Digilent's master XDC for your exact board and uncomment the lines.

## 2. Vivado

1. New RTL project, pick your part (Zybo: xc7z010clg400-1, Zybo Z7-10: xc7z010clg400-1, Z7-20: xc7z020clg400-1) or the Digilent board file.
   Board files must be installed for `apply_board_preset` in the Tcl to configure DDR/MIO correctly.
2. Tcl console: `source create_bd.tcl`. It is untested here, so if a step fails, finish it by hand from the table above
   (Run Connection Automation does the AXI/clock/reset wiring).
3. Check **Address Editor** (all 9 slaves assigned) and run **Validate Design** (F6).
4. Sources → right-click the BD → **Create HDL Wrapper** (let Vivado manage it).
5. Add `puzzlebox.xdc` as a constraint file, with your pins filled in. Keep `PULLUP true` on `kypd_row`.
6. **Generate Bitstream**, then **File → Export → Export Hardware**, *Include bitstream* → `puzzlebox.xsa`.

## 3. Vitis (Unified IDE)

1. Create a **Platform Component** from `puzzlebox.xsa` (OS: standalone, processor: ps7_cortexa9_0), then Build it.
2. Create an **Application Component** on that platform, template **Empty Application (C)**.
3. Copy all `.c`/`.h` files into the app's `src`. Build.
4. Open `xparameters.h` in the platform BSP and confirm these exist; if you renamed cells, edit `pb_hw.h` to match:
   `XPAR_AXI_GPIO_0_BASEADDR … XPAR_AXI_GPIO_GYRO_BASEADDR`, `XPAR_AXI_QUAD_SPI_{OLED,JSTK,GYRO}_BASEADDR`.
5. Board: JP5 jumper on JTAG, power on, USB-micro connected. Serial terminal 115200 8N1 on the board's UART.
6. Run the application. This programs the bitstream and then runs the ELF.

If your Vitis version is the classic Eclipse one, the equivalent is: Create Platform Project from XSA → New Application
Project → Empty Application, then paste the sources.

## 4. Source files

| File | Role |
|---|---|
| main.c | FSM, timer, penalties, LEDs, OLED refresh at 10 Hz |
| pb_hw.h | base addresses, GPIO + timer helpers |
| spi_pl.c/.h | polled AXI Quad SPI driver (manual CS, 16-byte FIFO bursts) |
| oled.c/.h | SSD1331 init, 5×7 text rows, time bar |
| ssd.c/.h | 2-digit multiplexed countdown |
| kypd.c/.h | keypad scan + debounce |
| jstk2.c/.h | joystick read + RGB LED |
| gyro.c/.h | L3G4200D init, bias calibration, rate read |

Puzzle answers live at the top of `main.c` (`KEY_CODE`, `SW_TARGET`, `JOY_SEQ`, `GYRO_TARGET_MDEG`).

## 5. Bring-up order (matches the PDF's weekly plan)

1. Buttons/LEDs/switches only (comment out the others in `main()`), confirm LEDs follow stages.
2. OLED: expect the title screen. If the image is mirrored or flipped, change the `0xA0` argument in `oled_init`.
3. Add KYPD (type the code), SSD (counts down), JSTK2 (directions), GYRO (watch the serial log for "Gyro found").
4. Tune the puzzle constants and penalties.

## 6. Things I could not verify without hardware

- The Tcl script and the XDC pin names (compile-checked C only, against stub headers, not run on a board).
- Orientation details: SSD tens/ones digit select (`SSD_TENS_WHEN_C` in ssd.c), keypad mirroring (kypd.c), and joystick
  axis signs (`JSTK_INVERT_X/Y` in jstk2.c). Each is a one-line flip if it comes out reversed.
- The gyro rotation axis (Z) depends on how you mount the Pmod in the box.
