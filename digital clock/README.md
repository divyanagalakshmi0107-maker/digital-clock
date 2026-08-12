# Digital Clock Using Verilog

## 📌 Project Description

This project implements a simple **Digital Clock using Verilog HDL**.

The clock displays time in **HH:MM:SS format** and updates every second.

## ✨ Features

* 24-hour digital clock
* Hours: 00–23
* Minutes: 00–59
* Seconds: 00–59
* Synchronous reset
* Designed using Verilog HDL
* Simulated using a Verilog simulator

## 🧩 Design

The digital clock consists of:

* Seconds counter
* Minutes counter
* Hours counter
* Reset logic
* Clock divider

## 📁 Files

| File                      | Description               |
| ------------------------- | ------------------------- |
| `digital_clock.v`         | Main digital clock design |
| `digital_clock_tb.v`      | Testbench                 |
| `simulation/waveform.png` | Simulation waveform       |
| `README.md`               | Project documentation     |

## ⚙️ Working

The input clock is divided to generate a 1-second timing signal.

The counters work as follows:

```text
Seconds: 00 → 59 → 00
Minutes: 00 → 59 → 00
Hours:   00 → 23 → 00
```

When seconds reach 59, seconds become 00 and minutes increase by 1.

When minutes reach 59, minutes become 00 and hours increase by 1.

When hours reach 23, the next hour becomes 00.

## 🔌 Inputs

* `clk` – System clock
* `reset` – Resets the clock to 00:00:00

## 🔌 Outputs

* `hours`
* `minutes`
* `seconds`

## 🧪 Simulation

The testbench verifies:

* Reset operation
* Seconds counting
* Minute rollover
* Hour rollover

### Expected Output

```text
Time = 00:00:00
Time = 00:00:01
Time = 00:00:02
...
Time = 00:00:59
Time = 00:01:00
...
Time = 23:59:59
Time = 00:00:00
```

## 🛠 Tools

* Verilog HDL
* Icarus Verilog / ModelSim / Vivado
* GTKWave

## 🎯 Applications

* Digital watches
* Electronic clocks
* FPGA-based clock systems
* Embedded systems

## 👨‍💻 Author

Digital Clock – Verilog HDL Project