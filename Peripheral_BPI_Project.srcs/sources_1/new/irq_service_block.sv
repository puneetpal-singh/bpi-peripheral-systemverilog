module irq_service_block (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic irq_event_i,       // From FIFO (e.g., almost_full)
    input  logic irq_enable_i,      // SRE
    input  logic irq_set_sw_i,      // SETR
    input  logic irq_clear_sw_i,    // CLRR
    output logic irq_flag_o         // SRR
);

  logic srr;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni)
      srr <= 1'b0;
    else if (irq_clear_sw_i)
      srr <= 1'b0;
    else if (irq_event_i || irq_set_sw_i)
      srr <= 1'b1;
  end

  assign irq_flag_o = srr && irq_enable_i;

endmodule
