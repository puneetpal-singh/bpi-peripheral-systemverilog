# BPI Peripheral SystemVerilog

SystemVerilog implementation of a Bus Peripheral Interface wrapper for a memory-mapped peripheral subsystem.

The design separates bus-facing control logic from peripheral-kernel logic and includes register access, FIFO buffering, interrupt/service handling, clock control, synchronization, top-level integration, and simulation testbenches.

## Modules

| File | Purpose |
| --- | --- |
| `bpi_block.sv` | Top-level integration block |
| `register_block_64.sv` | 64-bit register block |
| `fifo64.sv` | 64-bit FIFO |
| `irq_service_block.sv` | Interrupt request and service handling |
| `clock_control_clc.sv` | Clock control and divider logic |
| `sync_block.sv` | Two-stage synchronizer |
| `tb_*.sv` | Simulation testbenches |

## What It Demonstrates

- RTL decomposition for reusable bus/peripheral interfaces
- Memory-mapped register design
- FIFO and interrupt/service request logic
- Clock-control and synchronization considerations
- Testbench-driven simulation workflow

## Repository Scope

Vivado project metadata, simulation outputs, build folders, and generated logs are excluded. The repository keeps the source RTL and testbench files needed to inspect and simulate the subsystem.

## Skills Shown

`SystemVerilog` | `RTL Design` | `FIFO` | `Memory-Mapped Registers` | `Interrupt Logic` | `Vivado XSIM`
