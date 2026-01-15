# ZedBoard Overview

**Author:** Kishore Kumar S  
**Repository:** Getting Started with ZedBoard

---

## Purpose of This Document

This document provides a **concise board-level overview** of the ZedBoard, focused on what is
**necessary to start working with real hardware**, not a full datasheet rewrite.

The goal is to understand:
- What the ZedBoard contains
- How its major components are organized
- Why certain design decisions are made during bring-up

---

## What is the ZedBoard?

The ZedBoard is a development board built around the **Zynq-7000 SoC**, which tightly integrates:

- A **Processing System (PS)** — ARM-based processor subsystem
- A **Programmable Logic (PL)** — FPGA fabric

This combination allows both **software and hardware** to coexist on a single chip.

---

## High-Level Architecture

At a system level, the ZedBoard can be viewed as two domains:

### Processing System (PS)
- Dual-core ARM Cortex-A9
- Runs software such as bare-metal programs or Linux
- Has access to DDR memory, peripherals, and boot devices

### Programmable Logic (PL)
- FPGA fabric for custom hardware logic
- Directly connected to LEDs, switches, buttons, and expansion headers
- Ideal for learning digital design and hardware control

These two domains can operate independently or communicate through well-defined interfaces.

---

## Why Start with Programmable Logic (PL)?

For initial bring-up and learning, this repository intentionally focuses on **PL-only designs**.

Reasons:
- LEDs and switches are directly connected to PL
- No bootloaders or OS are required
- Behavior is immediate and observable
- Debugging is simpler and more intuitive

This approach builds confidence in:
- RTL design
- Pin mapping
- Constraints
- Toolchain correctness

---

## User I/O on the ZedBoard

The ZedBoard provides several user-accessible peripherals connected to the PL, including:

- Slide switches (SW0–SW7)
- User LEDs (LD0–LD7)
- Push buttons
- Expansion connectors

In the initial project, **slide switches and LEDs** are used to validate:
- Input handling
- Output driving
- Correct FPGA pin mapping

---

## FPGA Device on the Board

The ZedBoard uses the following FPGA device:

- **Device:** `xc7z020clg484-1`
- **Family:** Zynq-7000
- **Package:** CLG484
- **Speed Grade:** -1

This information is taken directly from the official ZedBoard documentation and is critical for
correct project configuration in Vivado.

---

## Clocking and Power (Conceptual)

- The board provides a fixed-frequency clock source to the FPGA fabric
- Power rails and IO standards are predefined on the PCB
- Correct IO standards must be matched in the XDC file

Understanding these constraints is essential for reliable hardware behavior.

---

## Key Takeaway

The ZedBoard is not just a “Linux board” or an “FPGA board” — it is a **hardware platform**
designed to teach how software and hardware coexist.

This repository starts with the **hardware fundamentals** before moving toward more complex
Zynq-based systems.

---
