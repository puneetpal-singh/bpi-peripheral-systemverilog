`timescale 1ns/1ps

module tb_bpi_top;

  logic clk_bus;
  logic rst_n;

  logic [7:0]  rmc;
  logic        disr;
  logic        sre, setr, clrr;
  logic        fifo_irq;
  logic        irq_out;
  logic        clk_kernel;

  // Clock
  always #5 clk_bus = ~clk_bus;

  // DUT
  bpi_block dut (
    .clk_bus_i(clk_bus),
    .rst_ni(rst_n),
    .rmc_reg_i(rmc),
    .disr_reg_i(disr),
    .sre_reg_i(sre),
    .setr_reg_i(setr),
    .clrr_reg_i(clrr),
    .fifo_irq_i(fifo_irq),
    .irq_o(irq_out),
    .clk_kernel_o(clk_kernel)
  );

  initial begin
    // Init
    clk_bus = 0;
    rst_n   = 0;
    rmc     = 8'd2;
    disr    = 0;
    sre     = 0;
    setr    = 0;
    clrr    = 0;
    fifo_irq= 0;

    #20 rst_n = 1;

    // Enable kernel clock
    disr = 0;     // DISR low = enable
    rmc  = 8'd2;  // Divide by 2 (simulate kernel clock)

    // Enable interrupt
    sre = 1;

    // Simulate FIFO event
    #30 fifo_irq = 1;

    // Hold event, then clear
    #20 fifo_irq = 0;

    // IRQ should be set
    #10 $display("IRQ Flag = %0b", irq_out);
    assert(irq_out == 1);

    // Clear IRQ
    clrr = 1;
    #10 clrr = 0;

    // IRQ should now be cleared
    #10 $display("IRQ Cleared = %0b", irq_out);
    assert(irq_out == 0);

    #30 $finish;
  end

endmodule
