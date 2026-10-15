# Digital Design & FPGA Implementation

Repository containing RTL designs, verification testbenches,
and FPGA implementation flows developed using Verilog HDL,
Siemens QuestaSim, and Xilinx Vivado.

---

## Tools & Workflows
* **Language:** Verilog HDL
* **Simulation:** Siemens QuestaSim (Tcl automated)
* **Linting:** Siemens QuestaLint
* **Synthesis & Implementation:** Xilinx Vivado
* **On-Board Debugging:** Vivado Integrated Logic Analyzer (ILA)
* **Target Hardware:** Xilinx FPGAs (Basys 3, Artix-7)

---

## Projects Overview

### Project 1: Spartan-6 DSP48A1 Slice Architecture

#### Overview
RTL design, simulation, and hardware implementation
of the Xilinx Spartan-6 DSP48A1 processing block.

#### Key Features
* **Parameterized Pipeline:**
  Custom `pipe_reg` module with configurable stages
  and synchronous/asynchronous reset modes.
* **Arithmetic Operations:**
  18x18 Multiplier, 18-bit Pre-Adder/Subtracter,
  and 48-bit Post-Adder/Subtracter.
* **Dynamic Control:**
  8-bit `OPMODE` routing for dynamic operation switching.
* **Cascading Support:**
  Full support for `BCIN`/`BCOUT` and `PCIN`/`PCOUT`.

#### Verification & FPGA Flow
* Functional testbench run via QuestaSim `.do` scripts.
* Zero linting errors reported by QuestaLint.
* Vivado synthesis & implementation at 100 MHz.
* Met all timing constraints with zero critical warnings.

---

### Project 2: SPI Slave with Single-Port RAM

#### Overview
Design and hardware verification of an SPI Slave controller
interfaced with an internal Single-Port RAM.

#### Key Features
* **FSM State Encodings:**
  Tested with Sequential, Gray, and One-Hot encodings.
* **Timing & Frequency Optimization:**
  Evaluated encodings to achieve the best setup/hold slack
  and maximize operating clock frequency.
* **Hardware Interfacing:**
  Mapped `rst_n`, `SS_n`, and `MOSI` to FPGA switches,
  and `MISO` to an onboard LED.

#### Verification & FPGA Flow
* Behavioral testbench verified via QuestaSim `.do` scripts.
* Passed QuestaLint static checks with no errors.
* Integrated Vivado ILA Debug Core for real-time signal analysis
  (`MISO`, `MOSI`, `SS_n`, `rst_n`, `clk`).
* Complete implementation and bitstream generation.
