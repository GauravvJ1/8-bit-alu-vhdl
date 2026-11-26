
# 8-Bit ALU and Digital Display System

## Project Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using VHDL and Quartus II. The system combines arithmetic and bitwise operations with registers, decoders, a finite-state machine (FSM), and seven-segment display logic.

The project was developed as part of my Digital Systems course (COE328) at Toronto Metropolitan University.

The main objective was to understand how individual digital logic components can be combined into a larger functional system.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| VHDL | Hardware description and digital logic design |
| Quartus II 13.0 SP1 | Circuit design, compilation, and integration |
| Quartus Waveform Editor | Functional simulation and testing |
| Cyclone II | Target FPGA architecture |
| GitHub | Version control and project documentation |

## ALU Operations

The ALU takes two 8-bit unsigned inputs, A and B, and performs an operation based on a 16-bit one-hot operation selection signal.

| Operation | Function | OP (Hex) |
|---|---|---|
| ADD | A + B | 0001 |
| SUB | A - B | 0002 |
| NOT | NOT A | 0004 |
| NAND | NOT (A AND B) | 0008 |
| NOR | NOT (A OR B) | 0010 |
| AND | A AND B | 0020 |
| XOR | A XOR B | 0040 |
| OR | A OR B | 0080 |
| XNOR | A XNOR B | 0100 |

The result is updated on the rising edge of the clock and separated into two 4-bit outputs for hexadecimal display.

For subtraction, if B is greater than A, the ALU calculates the magnitude of the difference and activates a separate negative-sign output.

Arithmetic results are limited to 8 bits.

## System Architecture

The system consists of several digital logic components that are integrated using a top-level Quartus block diagram.

```mermaid
flowchart TD
    A["8-bit Input A"] --> C["Input Registers"]
    B["8-bit Input B"] --> C
    C --> D["8-bit ALU"]

    E["Moore FSM"] --> F["State Output"]
    F --> G["4-to-16 Decoder"]
    G --> D

    D --> H["Upper 4 Bits"]
    D --> I["Lower 4 Bits"]
    D --> J["Negative Flag"]

    H --> K["Seven-Segment Decoder"]
    I --> L["Seven-Segment Decoder"]
    J --> M["Sign Display"]
```

## Main Components

### Arithmetic Logic Unit

The ALU implements nine arithmetic and bitwise operations. A CASE statement determines which operation is performed based on the operation selection input.

The output consists of an 8-bit result divided into two 4-bit values and a separate negative flag.

### 8-Bit Registers

The registers store input values on the rising edge of the clock and include an active-low reset.

This introduces sequential logic into the system rather than relying entirely on combinational circuits.

### Finite-State Machine

The system includes a nine-state Moore FSM implemented in VHDL.

The FSM advances between states based on a control input and includes a reset signal that returns it to its initial state.

The state outputs are used as part of the operation selection system. The FSM also generates a predefined sequence of decimal digits.

### Decoders

The project includes:

- 3-to-8 decoder with an enable input
- 4-to-16 decoder implemented using a block diagram

The decoders convert binary selection inputs into individual active output signals.

### Seven-Segment Display

The seven-segment decoder converts 4-bit inputs into display signals representing hexadecimal values from 0 to F.

A separate display output indicates whether a subtraction result is negative.

## Project Files

| File | Description |
|---|---|
| ALU.vhd | Main arithmetic and logic operations |
| Lab6fsm.vhd | Nine-state Moore finite-state machine |
| Latch1.vhd | Clocked 8-bit register with reset |
| decod3to8.vhd | 3-to-8 decoder |
| decorder4to16.bdf | 4-to-16 decoder block diagram |
| sseg.vhd | Seven-segment display decoder |
| FinalALU.bdf | Integrated top-level circuit |
| Lab6.qpf | Quartus project file |
| Lab6.qsf | Project configuration |
| .bsf files | Block symbols for circuit integration |
| .vwf files | Functional simulation waveforms |

## Running the Project

1. Open Quartus II 13.0 SP1.
2. Open Lab6.qpf.
3. Confirm that FinalALU is configured as the top-level entity.
4. Select Processing > Start Compilation.
5. Open the included waveform files to examine the simulation inputs and outputs.

The project targets the Cyclone II EP2C35F672C6 device.

## Testing and Verification

Individual waveform files are included for testing the registers, decoders, finite-state machine, ALU, and integrated system.

The integrated design has successfully compiled in Quartus II. However, successful compilation does not guarantee that all circuit operations function as intended.

Full functional verification is still in progress.

## Skills Developed

- VHDL programming
- Arithmetic and logic circuit design
- Combinational and sequential logic
- Moore finite-state machines
- Clocked registers and reset logic
- Binary and hexadecimal number representation
- Decoder and seven-segment display design
- Circuit integration using block diagrams
- Functional simulation and debugging

## Project Status

In Progress

The main digital components have been implemented and integrated. Further simulation, debugging, and functional verification are required before the project is considered complete.
