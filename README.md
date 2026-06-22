# Memory Management Unit (MMU) Design using Verilog HDL

## Overview

This project implements a simplified Memory Management Unit (MMU)
using Verilog HDL.

Features:

- Virtual to Physical Address Translation
- Page Table Lookup
- Translation Lookaside Buffer (TLB)
- Page Fault Generation
- Protection Fault Detection
- Execute Permission Checking
- Verilog Testbench
- Waveform Verification
- Yosys Synthesis

## Address Format

Virtual Address

31-------------12 | 11-----0
VPN              | OFFSET

Physical Address

31-------------12 | 11-----0
PPN              | OFFSET

## Tools

- Icarus Verilog
- GTKWave
- Vivado
- Yosys

## Run

iverilog -o mmu_sim rtl/*.v tb/mmu_tb.v
vvp mmu_sim
gtkwave mmu.vcd