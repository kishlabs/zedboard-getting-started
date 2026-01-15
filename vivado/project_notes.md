# Project Notes – Switch to LED Bring-Up

**Author:** Kishore Kumar S  
**Repository:** Getting Started with ZedBoard  
**Board:** ZedBoard (Zynq-7000 SoC)

---

## Objective

The objective of this project was to perform a **basic but correct hardware bring-up**
of the ZedBoard using the Programmable Logic (PL).

The goal was not complexity, but **confidence**:
- Confirm FPGA configuration
- Verify pin mapping
- Observe real hardware behavior

---

## Initial Design Choice

The design intentionally uses:
- Pure combinational logic
- No clock
- No reset
- No PS involvement

This removes unnecessary variables and allows direct observation of
input-to-output behavior.

Switch-to-LED mapping was chosen because it provides:
- Immediate visual feedback
- Clear correlation between RTL and hardware
- Minimal debugging surface

---

## Toolchain Observations

- Vivado synthesis completed with minor warnings, which were expected
  due to the absence of clocks and sequential elements.
- Zero errors and zero critical warnings were treated as a hard requirement
  before proceeding to implementation.
- Implementation and routing completed cleanly, confirming correct
  device selection and pin constraints.

This reinforced the idea that **tool warnings must be interpreted in context,
not ignored blindly**.

---

## Hardware Behavior Observed

- Each slide switch reliably controlled its corresponding LED.
- LED response was immediate, confirming combinational behavior.
- No unexpected behavior was observed during repeated programming cycles.

This confirmed:
- Correct XDC pin mapping
- Correct IO standards
- Reliable FPGA configuration via JTAG

---

## Key Realizations

- FPGA bring-up is primarily a **hardware validation task**, not a coding task.
- Correct RTL without correct constraints results in non-functional hardware.
- Board documentation is essential and non-negotiable.
- Simple designs reveal misunderstandings faster than complex ones.

---

## What This Project Validated

- End-to-end Vivado flow: RTL → hardware
- Confidence in using XDC files
- Understanding of PL-only operation on Zynq
- Ability to debug hardware issues methodically

---

## Lessons for Future Projects

Before increasing design complexity:
- Always validate pin mapping early
- Keep first experiments simple and observable
- Treat warnings as signals, not noise
- Build trust in the board and toolchain first

This project forms a stable base for introducing:
- Clocked logic
- Registers and resets
- FSMs
- PS–PL communication

---

## Closing Note

This project demonstrated that **correct fundamentals scale**.
Once hardware behavior is trusted, complexity can be added safely and incrementally.
