# 32×8 RAM Design using 8×8 Memory Modules in Verilog

## Overview

This project implements a **32×8 RAM (Random Access Memory)** using **four 8×8 RAM modules** in **Verilog HDL**. The design demonstrates **memory expansion**, **address decoding**, and **chip select logic** to create a larger memory system from smaller memory blocks.

The project supports **read and write operations** using a **shared bidirectional data bus (`inout`)** and includes waveform-based verification through simulation.

---

## Features

* 32 memory locations with 8-bit data width
* Built using **four 8×8 RAM blocks**
* **Address decoding** for RAM selection
* **Chip Select (CS)** based memory activation
* Supports **Read and Write operations**
* **Tri-state bidirectional data bus**
* Verilog simulation using waveform (`VCD`) file

---

## Memory Organization

### Total Memory Size

```text
32 × 8 RAM
```

### Internal Structure

```text
4 × (8 × 8 RAM)
=
32 × 8 RAM
```

### Address Distribution

The memory uses a **5-bit address** because:

```text
2^5 = 32 locations
```

The address is divided into two parts:

```text
Address[4:3] → RAM Selection
Address[2:0] → Internal Address
```

#### RAM Selection Table

| Address[4:3] | Selected RAM |
| ------------ | ------------ |
| 00           | RAM1         |
| 01           | RAM2         |
| 10           | RAM3         |
| 11           | RAM4         |

Example:

```text
Address = 10001
```

Split into:

```text
10 | 001
↑     ↑
RAM3  Internal Address
```

This means **RAM3** is selected and data is stored/read from **location 1**.

---

## Working Principle

### Write Operation

When:

```text
WE = 1
CS = 1
```

Data is written into memory at the positive edge of the clock.

Example:

```text
Address = 10001
Data = C3
```

Stored as:

```text
RAM3[1] = C3
```

---

### Read Operation

When:

```text
WE = 0
OE = 1
CS = 1
```

Stored data is read from memory and placed onto the data bus.

The project uses a **tri-state buffer** so only the selected RAM drives the bus while others remain in **high impedance (Z)** state.

---

## Technologies Used

* **Verilog HDL**
* **Digital Logic Design**
* **Memory Expansion**
* **Address Decoder Logic**
* **Waveform Simulation (VCD)**

---

## Simulation

The design is verified through simulation using a **testbench**.

### Test Cases

1. Reset Memory
2. Write Data into Selected RAM
3. Read Data from Memory
4. Verify Output using Waveform

---

## Applications

* Memory organization in processors
* FPGA-based memory systems
* Embedded systems
* Cache memory design
* Digital storage systems

---

## Learning Outcomes

Through this project, the following concepts were explored:

* RAM architecture
* Memory expansion techniques
* Address decoding
* Chip select generation
* Read/Write memory operations
* Tri-state data bus handling
* Verilog HDL design and simulation

---

## Author

Aniket Singha

M.Tech Student | VLSI / Digital Design Enthusiast
