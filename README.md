# BPI Peripheral SystemVerilog

SystemVerilog implementation of a Bus Peripheral Interface wrapper for a memory-mapped peripheral subsystem.

## Contents

- `bpi_block.sv`: top-level integration block
- `register_block_64.sv`: 64-bit register block
- `fifo64.sv`: 64-bit FIFO
- `irq_service_block.sv`: interrupt request handling
- `clock_control_clc.sv`: clock control and divider logic
- `sync_block.sv`: two-stage synchronizer
- `tb_*.sv`: simulation testbenches

Vivado project metadata and generated simulation/build output are excluded.
