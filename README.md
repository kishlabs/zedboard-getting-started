

# Getting Started with ZedBoard

### Hardware-First Introduction to Zynq-7000 Programmable Logic

**Author:** Kishore Kumar S
**Domain:** Electronics & Communication Engineering (ECE)
**Board:** ZedBoard (Zynq-7000 SoC)

---

> This repository that documents my first hands-on bring-up of the **ZedBoard**, focused on understanding FPGA hardware reality, constraints, and the Vivado design flow — before moving to complex Zynq systems.

---

## Purpose

This repository exists to build **correct fundamentals**.

Instead of starting with Linux, AXI, or demo projects, the focus here is on:

* Understanding the board
* Trusting the toolchain
* Making RTL interact with **real hardware**

---

## Current Focus

**Programmable Logic (PL) bring-up using a Switch → LED mapping**

* 8 slide switches mapped to 8 user LEDs
* Pure combinational logic
* No clock, no reset, no software layers

This experiment validates:

* Device selection
* Pin mapping via XDC
* RTL-to-hardware flow
* Physical behavior on the board

---

![ZedBoard Switch-to-LED Mapping – Hardware Validation](docs/images/switch_to_led_working.jpg)

*Hardware validation: 3 slide switches ON and 5 OFF, with corresponding LEDs reflecting the FPGA-controlled state in real time.*


## What I Learned

* FPGA development is **hardware-driven**, not code-driven
* RTL describes behavior, **XDC defines reality**
* Board documentation is the single source of truth
* Simple designs are the best way to build deep intuition
* End-to-end Vivado flow matters more than complexity

This project established a solid base for moving into clocked logic, FSMs, and PS–PL interaction.

---

## Board & Toolchain

**Hardware**

* ZedBoard – Zynq-7000
* FPGA Device: `xc7z020clg484-1`
* Domain used: Programmable Logic (PL)

**Toolchain**

* AMD Xilinx Vivado
* Flow:
  `RTL → Synthesis → Implementation → Bitstream → FPGA`

---

## Repository Structure

```text
.
├── README.md
├── docs/
│   ├── board_overview.md
│   ├── pin_mapping_reference.md
│   └── images/
│       └── zedboard_overview.jpg
├── hardware/
│   └── zedboard_switch_to_led.xdc
├── src/
│   └── switch_to_led.v
└── vivado/
    └── project_notes.md
```

Each folder has a single responsibility:
**concepts, logic, hardware reality, and toolflow** are kept separate.

---

## Roadmap

* Clocked LED registers
* Reset strategies
* FSM-based control
* Counters and timing intuition
* PS–PL interaction (AXI)

Progression is intentional — no skipped fundamentals.

---

## Final Note

> *If you can confidently bring up LEDs and switches on real hardware,
> you already understand the most important part of FPGA engineering.*

---

**Kishore Kumar S**

---
