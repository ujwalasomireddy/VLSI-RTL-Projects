# Assignment 4: Birthday Sequence Detector (FSM)

## Problem Statement
Design a sequence detector in Verilog to detect your Date of Birth (DoB) in an incoming serial bitstream using either an FSM or a SIPO architecture.
- **Month (4-bit binary):** October (10) → `1010`
- **Day (5-bit binary):** 16 → `10000`
- **Target Sequence:** `1010_10000`

## Design Overview
This design implements a **9-state Mealy Finite State Machine (FSM)** (`S0` to `S8`) in `birthday_seq_det.v`:
- **Synchronous Reset:** Active-high `i_rst` resets the FSM to `S0` on the rising edge of `i_clk`.
- **Overlapping Detection:** State transitions reuse valid prefixes (for example, `S6` transitions to `S5` on `1` instead of `S0`).
- **Output Logic:** `o_detected` is asserted high (`1`) when the FSM is in state `S8` and `i_seq == 0`.

## Files Included
- [`birthday_seq_det.v`](./birthday_seq_det.v) — FSM RTL design
- [`tb_birthday_seq_det.v`](./tb_birthday_seq_det.v) — Verification testbench
- [`simulation_waveform.png`](./simulation_waveform.png) — Vivado behavioral simulation waveform
- [`schematic.pdf`](./schematic.pdf) — Synthesized RTL schematic

## Simulation Verification
Two test sequences are applied in `tb_birthday_seq_det.v`:
1. **`1010_10000` (Valid DoB):** `o_detected` goes high (`1`) for one full clock cycle upon receiving the final `0`.
2. **`1010_10001` (Invalid sequence):** `o_detected` remains low (`0`).

### Simulation Waveform
![Simulation Waveform](./simulation_waveform.png)

### RTL Schematic
View the full RTL schematic here: [`schematic.pdf`](./schematic.pdf)
