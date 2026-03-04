module sync_block (
    input  logic clk_dest,
    input  logic rst_ni,
    input  logic signal_src_i,
    output logic signal_sync_o
);

  logic s1, s2;

  always_ff @(posedge clk_dest or negedge rst_ni) begin
    if (!rst_ni) begin
      s1 <= 0;
      s2 <= 0;
    end else begin
      s1 <= signal_src_i;
      s2 <= s1;
    end
  end

  assign signal_sync_o = s2;

endmodule
