# Pinout Sources and References

**Author:** Kishore Kumar S  
**Repository:** Getting Started with ZedBoard

---

## Purpose of This Document

This document records the **official sources** used to obtain FPGA pin information for the
ZedBoard.

Its purpose is to make pin mapping:
- Traceable
- Verifiable
- Reusable

No pin assignments in this repository are assumed or reverse-engineered.

---

## Primary Source Documents

All pin mappings used in this repository are derived from the following **official ZedBoard documentation**.

### 1. ZedBoard Hardware User Guide
**Publisher:** Avnet  
**Board:** ZedBoard (Zynq-7000)

This document provides:
- Complete FPGA pin mappings
- User I/O tables (LEDs, switches, buttons)
- Electrical characteristics
- Board-level connections to the Programmable Logic (PL)

This is the **primary source of truth** for all XDC constraints.

---

### 2. ZedBoard Product Brief
**Publisher:** Avnet

This document confirms:
- FPGA device used on the board
- Package type
- Speed grade
- Supported peripherals

It is used to validate:
- Device selection in Vivado
- High-level board capabilities

---

### 3. Zynq-7000 Device Documentation
**Vendor:** AMD Xilinx

Used for:
- Understanding FPGA package naming
- IO standard compatibility
- General device-level constraints

While pin locations come from board documentation, device documentation is used to
understand **how those pins behave electrically**.

---

## How Pin Information Is Used

Pin information flows through the project as follows:

```

ZedBoard Documentation
↓
Pin Mapping Tables
↓
XDC Constraints
↓
Vivado Implementation
↓
Physical FPGA Pins

```

Each step depends on the accuracy of the previous one.

---

## Why This Matters

Incorrect or undocumented pin usage can result in:
- Non-functional designs
- Misleading debug sessions
- Electrical reliability issues
- Board or FPGA damage

By recording sources explicitly, this repository ensures:
- Reproducibility
- Safety
- Long-term maintainability

---

## Documentation Discipline

If pin mappings are updated or extended in future projects:
- The source document will be recorded here
- The reason for the change will be documented
- No undocumented pin usage will be introduced

---

## Key Takeaway

> **Pin mapping is not a trial-and-error task.  
> It is a documentation-driven engineering step.**

This file exists to make that philosophy explicit.

---