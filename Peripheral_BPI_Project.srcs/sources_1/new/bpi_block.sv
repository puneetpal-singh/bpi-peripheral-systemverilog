module bpi_block (
  input  logic        clk_bus_i,
  input  logic        rst_ni,
  input  logic [7:0]  rmc_reg_i,
  input  logic        disr_reg_i,
  input  logic        sre_reg_i,
  input  logic        setr_reg_i,
  input  logic        clrr_reg_i,
  input  logic        fifo_irq_i,
  output logic        irq_o,
  output logic        clk_kernel_o
);

  logic irq_flag;

  // Clock control
  clock_control_clc u_clk_ctrl (
    .clk_bus_i(clk_bus_i),
    .rst_ni(rst_ni),
    .rmc_i(rmc_reg_i),
    .disr_i(disr_reg_i),
    .diss_o(),  // Can connect to status register
    .clk_kernel_o(clk_kernel_o)
  );

  // IRQ controller
  irq_service_block u_irq (
    .clk_i(clk_bus_i),
    .rst_ni(rst_ni),
    .irq_event_i(fifo_irq_i),
    .irq_enable_i(sre_reg_i),
    .irq_set_sw_i(setr_reg_i),
    .irq_clear_sw_i(clrr_reg_i),
    .irq_flag_o(irq_o)
  );

endmodule
