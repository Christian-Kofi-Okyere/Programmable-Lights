# Lights — Small VHDL Moore Machine (CS232 Project)

Author: Christian Okyere

This repository contains a small VHDL project that implements an 8-bit "lights" register machine driven by a ROM of 3-bit instructions. The design is written for Quartus II / Altera flows but is portable and easy to simulate with open-source tools like GHDL + GTKWave or commercial simulators (ModelSim/Questa).

## Overview

The design implements a two-state Moore machine (fetch / execute) that reads short opcodes from a ROM (`lightrom.vhd`) and performs simple operations on an 8-bit light register (LR). The LR is exposed as `lightsig[7..0]` and is intended to drive LEDs or an 8-bit output bus.

Conceptually:
- A program counter (PC) indexes the ROM.
- On each fetch the ROM provides a 3-bit opcode.
- In the execute state the opcode is applied to the LR (shift, rotate, add/sub, invert, load zeros, etc.).
- A slow clock divider is used to make the state transitions visible (implemented with a wide counter).

## Files

- `lights.vhd` — Top-level Moore state machine. Inputs: `clk`, `reset`. Output: `lightsig : out std_logic_vector(7 downto 0)`.
  - Signals inside: `PC` (4-bit unsigned), `LR` (8-bit unsigned), `ROMvalue` (3-bit std_logic_vector). The design instantiates `lightrom`.
- `lightrom.vhd` — ROM containing a sequence of 3-bit opcodes indexed by `addr` (4-bit). The ROM is implemented via a combinational data assignment using when/else chains and contains commented alternate datasets and an extension stub.
- `lightsbench.vhd` — Simple VHDL testbench. Generates a clock and reset and exercises the design for a fixed number of cycles.
- `lightsdiagram.bdf` — Block diagram file exported by Quartus Block Editor; documents the top-level ports and wiring used for FPGA integration.
- (Extras) `*.mp4` and a PDF report are present with demonstration footage/documentation from the original project.

## Instruction set (brief)

The ROM encodes operations as 3-bit opcodes. The active `lights.vhd` implementation maps opcodes to operations as follows (from `lights.vhd`):

- "000": LR <= 0 (clear)
- "001": shift LR right (fill left with '0')
- "010": shift LR left (fill right with '0')
- "011": LR <= LR + 1 (increment)
- "100": LR <= LR - 1 (decrement)
- "101": LR <= NOT LR (bitwise invert)
- "110": rotate LR right by 1 (LSB -> MSB)
- others: rotate LR left by 1 (MSB -> LSB)

Note: The ROM `data` encodings and commented alternate datasets in `lightrom.vhd` provide several different sequences and an extension with 4-bit opcodes; examine and edit that file to change the behavior or test new programs.

## Simulation (recommended: GHDL + GTKWave)

These steps assume you have GHDL (v2 recommended) and GTKWave installed on your system.

1. Analyze (compile) the VHDL files:

```sh
cd /path/to/Project4
ghdl -a lightrom.vhd lights.vhd lightsbench.vhd
```

2. Elaborate the testbench:

```sh
ghdl -e lightsbench
```

3. Run the simulation and write a VCD/GTKWAVE file:

```sh
ghdl -r lightsbench --vcd=lights.vcd
gtkwave lights.vcd
```

4. Inside GTKWave open signals `lightsig`, `PC`, `LR` and the slow `counter` bits to observe operation.

Timing notes: the testbench toggles the clock every 5 ns (10 ns period). The design uses a 25-bit counter and selects `counter(23)` as `slowclock`, so LR updates occur at much slower visible rates in simulation.

## Simulation (ModelSim / Questa)

If you prefer ModelSim / Questa:

1. Compile (VHDL):

```sh
vcom lightrom.vhd
vcom lights.vhd
vcom lightsbench.vhd
```

2. Run (command-line mode) and record simulation:

```sh
# start vsim in batch mode and run 800 ns (adjust) then quit
vsim -c work.lightsbench -do "run 800 ns; quit"
```

3. Or run the GUI and add `lights.vcd`/`wave` signals.

## Quartus / FPGA notes

- The included `lightsdiagram.bdf` is a Quartus Block Diagram File that shows the top-level symbol ports and wiring.
- To target an FPGA in Quartus, create a new Quartus project, add the `.vhd` files and the `.bdf` if you want the block editor layout. Assign pins for `lightsig[7..0]`, `clk`, and `reset` and compile.

## How to extend / experiment

- Modify `lightrom.vhd` to change the sequence of opcodes (this is the easiest way to implement new behaviors/programs).
- Increase the ROM width (see commented extension in `lightrom.vhd`) to implement a larger instruction set — note `lights.vhd` contains commented alternate logic for a 4-bit/3-bit mix; adapt `lights.vhd` accordingly.
- Add more testcases to `lightsbench.vhd` or write directed tests that drive `reset`/`clk` and assert `lightsig` values to create automated tests.

## Quick contract (behavioral)

- Inputs: `clk` (std_logic), `reset` (std_logic)
- Output: `lightsig` (std_logic_vector(7 downto 0)) — current LR contents
- Success criteria: with `reset` asserted and clocked, the LR follows the instruction sequence stored in `lightrom.vhd` and outputs the expected pattern on `lightsig`.

## Edge cases & considerations

- Reset polarity: the design treats `reset = '0'` as the asserted reset (active-low), matching the testbench which sets `reset <= '0', '1' after 5 ns;` — be careful when wiring to external board reset signals.
- PC wraps naturally (4-bit PC). If you expand the ROM, update PC width and ROM addressing consistently.
- Arithmetic on LR uses unsigned semantics for increment/decrement; wrap-around will occur naturally (mod 256).

