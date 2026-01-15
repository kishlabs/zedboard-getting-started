# Learning Notes – ZedBoard Bring-Up

**Author:** Kishore Kumar S  
**Repository:** Getting Started with ZedBoard

---

## Purpose

This document captures the **key learnings and insights** gained while performing the
initial bring-up of the ZedBoard using the Programmable Logic (PL).

The focus is on **understanding hardware behavior**, not just completing a working design.

---

## From HDL to Hardware

One of the most important realizations from this project was that:

> Writing correct Verilog does not guarantee working hardware.

The design only behaved as expected after:
- Correct FPGA device selection
- Accurate pin mapping through XDC
- Matching electrical standards with the board

This reinforced the separation between **logical design** and **physical implementation**.

---

## Importance of Board Documentation

All successful steps in this project were driven by:
- ZedBoard Hardware User Guide
- ZedBoard Product Brief

Rather than treating documentation as reference material, it became a **design input**.
This approach prevented guesswork and reduced debugging effort.

---

## Understanding XDC as “Hardware Wiring”

The XDC file was initially perceived as a configuration file.
Through this project, it became clear that:

> XDC defines physical wiring and electrical intent, not optional metadata.

This understanding made pin mapping a deliberate and traceable process rather than trial-and-error.

---

## Simplicity as a Learning Tool

Using a **pure combinational design** (switch-to-LED mapping) helped isolate variables:

- No clock-related issues
- No reset behavior to debug
- No state to reason about

This made it easier to correlate RTL behavior with physical output on the board.

---

## Toolchain Feedback Matters

Vivado warnings and messages were evaluated based on **design intent**.
For a design without clocks or registers:
- Certain warnings were expected
- Errors and critical warnings were treated as blockers

This highlighted the importance of **interpreting tool feedback**, not ignoring it.

---

## Hardware Confidence

Seeing real LEDs respond to switch inputs provided confidence that:
- The FPGA was correctly configured
- The toolchain flow was understood
- The board was under full control

This confidence is essential before moving to more complex designs.

---

## How This Shapes Future Work

This project established a strong foundation for:
- Introducing clocked logic
- Designing sequential systems
- Implementing FSMs
- Exploring PS–PL interaction on Zynq

Complexity can now be added incrementally, with trusted fundamentals.

---

## Key Takeaway

> **Strong fundamentals reduce complexity later.**

This project demonstrated that careful bring-up and documentation-first thinking
lead to more reliable and scalable FPGA development.
