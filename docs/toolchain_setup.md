
# Toolchain Setup (Vivado)

**Author:** Kishore Kumar S  
**Repository:** Getting Started with ZedBoard

---

## Purpose of This Document

This document describes the **toolchain setup** used for working with the ZedBoard in this
repository.

The focus is not on installation screenshots, but on:
- Why specific tools were chosen
- How the project was configured
- What matters for a clean FPGA bring-up workflow

---

## Tool Used

- **Toolchain:** AMD Xilinx Vivado
- **Target Device:** Zynq-7000 SoC
- **Board:** ZedBoard

Vivado is the official design environment for:
- RTL development
- Synthesis and implementation
- Bitstream generation
- FPGA programming via JTAG

---

## Project Creation Strategy

A **plain RTL project** was used.

Key decisions:
- No block design
- No IP integrator
- No auto-generated board presets

This ensures:
- Full control over RTL and constraints
- Clear understanding of what is happening at each step
- No hidden configurations

---

## Device Selection

During project creation, the FPGA device was explicitly selected as:

```

xc7z020clg484-1

```

This information was obtained from:
- ZedBoard Product Brief
- ZedBoard Hardware User Guide

Correct device selection is critical for:
- Accurate pin mapping
- Correct IO bank voltages
- Proper clocking resources

---

## Source File Organization

The project includes:
- **RTL source files** (`.v`) for logic description
- **XDC constraint files** for pin mapping and IO standards

Auto-generated Vivado folders are **not committed** to the repository.
Only human-authored files are tracked.

---

## Design Flow Used

The standard Vivado flow was followed:

1. RTL design (Verilog)
2. Synthesis
3. Implementation
4. Bitstream generation
5. FPGA programming via JTAG

Each step was executed manually to understand its role in the flow.

---

## Programming Method

- **Programming Interface:** USB-JTAG
- **Mode:** Direct programming of FPGA configuration memory

Important behavior:
- The FPGA configuration is **volatile**
- Power cycling the board clears the design
- Reprogramming is required after power-off

This behavior is expected and useful during development.

---

## Warnings and Tool Feedback

During early bring-up:
- Some synthesis warnings are expected for simple designs
- Zero errors or critical warnings are required to proceed

Warnings were evaluated based on:
- Design intent
- Actual hardware behavior

Blindly suppressing warnings was avoided.

---

## Why This Setup Works Well for Learning

This toolchain setup:
- Avoids unnecessary abstraction
- Encourages understanding of each design stage
- Matches real-world FPGA development practices
- Scales naturally to more complex designs later

---

## Key Takeaway

> **Vivado is not just a compiler — it is a hardware realization tool.**

Understanding how and why it is used is as important as writing correct RTL.
