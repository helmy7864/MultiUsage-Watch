# Multi-Usage Digital Watch (SystemVerilog)

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-FPGA-blue)
![License](https://img.shields.io/badge/license-MIT-green)

A four-digit digital watch for an FPGA board with a 50 MHz clock, written in SystemVerilog and simulated in ModelSim. It works as a **timer**, a **stopwatch** and a **clock**, shows the digits on a multiplexed seven-segment display, blinks to report input errors, and switches to a **saver mode** animation after 30 seconds without input.

## Features

- **Timer and stopwatch:** the mode input chooses counting up or down from a number the user sets digit by digit.
- **Clock (watch mode):** hours and minutes, with the hours counting to 24 (the bonus part of the project).
- **Input checking:** setting a digit above its limit (above 9, or above 5 for the tens of seconds and minutes) makes the display blink three times (error 1). Changing the mode while counting makes it blink once (error 2).
- **Saver mode:** after 30 seconds with the switch off and no button pressed, two cyclic shifters (0.5 s and 3.5 s) animate the display.
- **Display:** a 1 Hz clock is divided from the 50 MHz board clock, and the four digits are multiplexed onto one seven-segment driver. Two LEDs blink every second.

## Top-level ports (`finalmodule`)

| Port | Direction | Meaning |
|---|---|---|
| `clk` | in | 50 MHz board clock |
| `switch` | in | start / stop counting |
| `set` | in | load the number on `SN` into the selected digit |
| `inmode` | in | timer (count down) or stopwatch (count up) |
| `reset` | in | clear to 0 (stopwatch) or to the set number (timer) |
| `button` | in | user activity, used by saver mode |
| `watch` | in | clock mode |
| `SN[3:0]` | in | number entered by the user |
| `enable_out[3:0]` | out | which seven-segment digit is on |
| `digit_out[6:0]` | out | seven-segment pattern |
| `LED1`, `LED2` | out | 1 Hz blink |

## Structure

```mermaid
flowchart LR
    CLK[50 MHz clock] --> DIV[clkdiv<br/>1 Hz]
    IN[switch, set, mode,<br/>reset, SN] --> MODE[Mode_Module<br/>error 2]
    IN --> B1[block1<br/>digit entry, error 1]
    DIV --> BCD[Block_BCD<br/>4 cascaded BCD counters]
    B1 --> BCD
    MODE --> BCD
    DIV --> SAVER[savermode]
    BCD --> DISP[Block3Module<br/>watch, blinking, mux,<br/>seven-segment decoder]
    SAVER --> DISP
    DISP --> OUT[enable_out,<br/>digit_out]
```

All sources are in `rtl/`, one module per file, and each file is named after its module. The design report with block diagrams and ModelSim waveforms is [`docs/report.pdf`](docs/report.pdf).

## Building it

Add every file in `rtl/` to a Quartus (or Vivado) project, set `finalmodule` as the top-level entity, assign the pins for your board, and compile. For simulation, compile `rtl/*.sv` in ModelSim or Questa and drive the `finalmodule` ports.

## Changes in this version

- Extracted the sources from the `.rar` archive so they can be read on GitHub.
- Renamed each file to match its module (for example `ckdiv0.5sec.sv` is now `clkdiv05.sv`, and `mux2 (1).sv` is now `mux2Mode.sv`).
- Declared the `clk2` and `clk4` wires that were created implicitly.
- Moved the report to `docs/`.

The design compiles without errors in the [slang](https://github.com/MikePopoloski/slang) SystemVerilog front end. Some `case` statements have no `default` branch, so synthesis may infer latches there.

## Team

Ramy Mohsen, Mohamed Helmy ElMalkh and Youssef Mahmoud. Released under the [MIT license](LICENSE).
