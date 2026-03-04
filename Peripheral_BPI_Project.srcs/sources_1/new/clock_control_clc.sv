module clock_control_clc (
    input  logic        clk_bus_i,
    input  logic        rst_ni,
    input  logic [7:0]  rmc_i,       // Clock divider from register
    input  logic        disr_i,      // Disable request
    output logic        diss_o,      // Disable status
    output logic        clk_kernel_o // Divided output
);

  logic [7:0] clk_div_cntr;
  logic       clk_en;

  // Disable status logic
  always_ff @(posedge clk_bus_i or negedge rst_ni) begin
    if (!rst_ni)
      diss_o <= 1'b0;
    else
      diss_o <= disr_i;
  end

  // Simple divider (RMC=0 => disabled)
  always_ff @(posedge clk_bus_i or negedge rst_ni) begin
    if (!rst_ni || rmc_i == 0) begin
      clk_div_cntr <= 8'd0;
      clk_en <= 1'b0;
    end else begin
      if (clk_div_cntr == rmc_i - 1) begin
        clk_div_cntr <= 8'd0;
        clk_en <= ~clk_en;
      end else begin
        clk_div_cntr <= clk_div_cntr + 1;
      end
    end
  end

  assign clk_kernel_o = clk_en && !disr_i;

endmodule
