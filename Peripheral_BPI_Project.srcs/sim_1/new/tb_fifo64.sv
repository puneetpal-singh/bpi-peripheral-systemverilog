//========================================
// File: tb_fifo_64.sv
// Description: Testbench for 64-bit FIFO
//========================================

module tb_fifo64;

    // Parameters
    parameter DEPTH = 16;

    // DUT signals
    logic clk;
    logic rst_n;
    logic wr_en, rd_en;
    logic [63:0] wr_data;
    logic [63:0] rd_data;
    logic full, empty;
    logic almost_full, almost_empty;

    // Instantiate DUT
    fifo_64 #(
        .DEPTH(DEPTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .wr_data(wr_data),
        .rd_en(rd_en),
        .rd_data(rd_data),
        .full(full),
        .empty(empty),
        .almost_full(almost_full),
        .almost_empty(almost_empty)
    );

    // Clock generation: 10ns period
    always #5 clk = ~clk;

    initial begin
        $display("Starting FIFO 64-bit Testbench");

        // Initialize
        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        wr_data = 64'd0;

        // Reset
        #10 rst_n = 1;

        // Write into FIFO
        repeat (10) begin
            @(posedge clk);
            wr_en = 1;
            wr_data = wr_data + 1;
        end

        @(posedge clk);
        wr_en = 0;

        // Read from FIFO
        repeat (10) begin
            @(posedge clk);
            rd_en = 1;
        end

        @(posedge clk);
        rd_en = 0;

        // End simulation
        #20;
        $display("Testbench completed.");
        $finish;
    end

endmodule
