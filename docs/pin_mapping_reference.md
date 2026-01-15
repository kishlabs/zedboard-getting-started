
# Pin Mapping Reference (ZedBoard – PL)

**Author:** Kishore Kumar S  
**Repository:** Getting Started with ZedBoard

---

## Purpose of This Document

This document explains **how and why pin mapping is done** on the ZedBoard when working with
the Programmable Logic (PL).

Rather than listing pins blindly, the focus is on:
- Understanding the role of the XDC file
- Knowing where pin information comes from
- Correctly mapping RTL signals to real hardware

---

## What is Pin Mapping?

In FPGA-based systems, **RTL code alone is not sufficient**.

- Verilog defines **logical behavior**
- The board defines **physical connections**

Pin mapping is the process of **connecting these two worlds**.

This is done using an **XDC (Xilinx Design Constraints)** file.

---

## Role of the XDC File

The XDC file tells the FPGA tools:

- Which **FPGA pin** corresponds to which **Verilog port**
- What **electrical standard** (voltage, signaling) that pin uses
- How the design interfaces with real board components

Without an XDC file:
- The design may compile
- But it will not interact correctly with the board

---

## Source of Truth for Pin Information

All pin assignments used in this repository are taken from:

- **ZedBoard Hardware User Guide**
- **ZedBoard Schematics / Product Documentation**

Pins are **never guessed** or inferred.

This ensures:
- Correct functionality
- Electrical safety
- Portability across projects

---

## Switch-to-LED Mapping (Current Project)

In the initial bring-up project:

- **Slide Switches (SW0–SW7)** are used as inputs
- **User LEDs (LD0–LD7)** are used as outputs
- Both are connected directly to the **Programmable Logic (PL)**

Each switch and LED is mapped to a specific FPGA package pin using the XDC file.

---

## Conceptual Mapping Flow

The pin mapping process follows this chain:

```

User Interaction
↓
Board Peripheral (Switch / LED)
↓
PCB Trace
↓
FPGA Package Pin
↓
XDC Constraint
↓
Verilog Port

```

Only when all links in this chain are correct does the design behave as expected.

---

## Electrical Standards (IOSTANDARD)

In addition to pin locations, the XDC file specifies **IO standards**.

For ZedBoard user I/O:
- The standard used is **LVCMOS33**
- This matches the board’s 3.3V logic levels

Correct IO standards are essential to:
- Prevent unreliable behavior
- Avoid damage to the FPGA or board

---

## Common Pin Mapping Mistakes

Some frequent errors when starting out:

- Assuming default pin assignments
- Mixing up bit indices in bus signals
- Using incorrect IO voltage standards
- Copying constraints from other boards without verification

This repository avoids these by relying strictly on documentation.

---

## Why This Matters Early

Understanding pin mapping early prevents:
- Silent hardware failures
- Confusing debug sessions
- Misinterpretation of RTL behavior

It also builds correct intuition about how **HDL meets hardware**.

---

## Key Takeaway

> **RTL describes what the hardware should do.  
> XDC defines where and how it physically does it.**

Pin mapping is not a secondary task — it is a core part of FPGA design.

---

