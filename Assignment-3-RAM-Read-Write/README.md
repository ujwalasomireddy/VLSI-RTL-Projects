# Assignment 3: 32-bit × 256-Location Dual-Port RAM Verification

## Objective
Design and verify a 32-bit × 256-location Dual-Port RAM (`mem_ctrl.v`) using a self-checking Verilog testbench (`tb_mem_ctrl.v`).

## Specifications
| Parameter | Requirement |
| :--- | :--- |
| **Data Width** | 32 bits |
| **Memory Depth** | 256 locations |
| **Address Width** | 8 bits |
| **Port A** | Synchronous Write (`i_wr_en`, `i_wr_addr`, `i_wr_data`) |
| **Port B** | Synchronous Read (`i_rd_en`, `i_rd_addr`, `o_rd_data`) |

## Files Included
* `mem_ctrl.v` – Dual-Port RAM RTL design.
* `tb_mem_ctrl.v` – Self-checking testbench that writes incremental data (`0x00000000` to `0x000000FF`) to all 256 locations, reads them back sequentially, and checks for mismatches.
* `waveform.png` – Simulation waveform output.

## Read Latency Observation (3.1)
* **Read Latency:** **1 clock cycle** (synchronous read).
* **Explanation:** In `mem_ctrl.v`, the read operation executes on the rising edge of `clk` (`posedge clk`) when `i_rd_en` is high. As seen in the waveform below, when a read address (e.g., `0xfa`) is applied before the clock edge, the corresponding data (`0x000000fa`) appears on `o_rd_data` immediately after the next rising clock edge.

## Simulation Waveform
![Simulation Waveform](waveform.png)

## Automatic Memory Test Output (3.2)
```text
Starting Memory Write...
All 256 locations written successfully.
Starting Memory Read and Verification...
       MEMORY TEST COMPLETE     
Addresses tested : 256
Errors           : 0
RESULT           : PASS
```
