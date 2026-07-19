# Parameterized Barrel Shifter in Verilog

## Overview

This project implements a **parameterized combinational Barrel Shifter** in Verilog. A barrel shifter can shift data by any number of bit positions in a **single clock cycle** (combinational delay), making it much faster than a traditional shift register.

The design supports:

- Logical Left Shift
- Logical Right Shift
- Arithmetic Right Shift

The design is fully parameterized and verified using Icarus Verilog and GTKWave.

---

## Features

- Parameterized data width
- Combinational implementation
- Logical Left Shift
- Logical Right Shift
- Arithmetic Right Shift
- Synthesizable RTL
- Parameterized shift amount using `$clog2(WIDTH)`

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Git
- GitHub

---

## Directory Structure

```
BARREL_SHIFTER/
│
├── rtl/
│   └── barrel_shifter.v
│
├── tb/
│   └── barrel_shifter_tb.v
│
├── screenshots/
│   └── barrel_shifter_waveform.png
│
├── README.md
└── .gitignore
```

---

## Module Interface

| Signal | Direction | Description |
|---------|-----------|-------------|
| data_in | Input | Input data |
| shift_amount | Input | Number of bits to shift |
| direction | Input | 0 = Left, 1 = Right |
| shift_type | Input | 0 = Logical, 1 = Arithmetic |
| data_out | Output | Shifted result |

---

## Operations Supported

| Direction | Shift Type | Operation |
|-----------|------------|-----------|
| 0 | X | Logical Left Shift |
| 1 | 0 | Logical Right Shift |
| 1 | 1 | Arithmetic Right Shift |

> Note: Arithmetic Left Shift and Logical Left Shift produce identical results, so only one left shift operation is implemented.

---

## Hardware Architecture

The barrel shifter is implemented as a **combinational circuit**.

Unlike a shift register, which shifts one bit per clock cycle using flip-flops, a barrel shifter uses a network of multiplexers to shift multiple bits in a single operation.

---

## Simulation

### Compile

```bash
iverilog -o barrel_shifter_sim rtl/barrel_shifter.v tb/barrel_shifter_tb.v
```

### Run

```bash
vvp barrel_shifter_sim
```

### View Waveform

```bash
gtkwave barrel_shifter.vcd
```

---

## Test Cases Verified

### Logical Left Shift

- Shift by 0
- Shift by 1
- Shift by 3
- Shift by 7

### Logical Right Shift

- Shift by 0
- Shift by 1
- Shift by 3
- Shift by 7

### Arithmetic Right Shift

- Shift by 0
- Shift by 1
- Shift by 3
- Shift by 7

### Edge Case

- Right Shift by 5

---

## Waveform

![GTKWave Output](screenshots/barrel_shifter_waveform.png)

---

## Concepts Demonstrated

- Combinational Logic
- Barrel Shifter Architecture
- Logical vs Arithmetic Shift
- Left vs Right Shift
- Parameterization
- `$clog2`
- Multiplexer-Based Hardware
- RTL Design
- Functional Verification
- GTKWave Analysis

---

## Future Improvements

- Rotate Left
- Rotate Right
- Generate Block Implementation
- Self-checking Testbench
- SystemVerilog Assertions

---

## Author

**Deepthi Dharmendra**

Aspiring RTL Design Engineer | FPGA | ASIC | Digital Design
