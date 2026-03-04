//========================================
// File: tb_register_block_64.sv
// Description: Testbench for BPI Register Block (64-bit)
//========================================

`timescale 1ns/1ps

module tb_register_block_64;

    logic clk;
    logic rst_n;
    logic [7:0] addr;
    logic [63:0] wdata;
    logic [63:0] rdata;
    logic we;
    logic re;

    // Instantiate the DUT
    register_block_64 dut (
        .clk(clk),
        .rst_n(rst_n),
        .addr(addr),
        .wdata(wdata),
        .rdata(rdata),
        .we(we),
        .re(re)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        $display("----- Starting BPI Register Block 64 Testbench -----");

        // Initial state
        clk = 0;
        rst_n = 0;
        addr = 8'h00;
        wdata = 64'h0;
        we = 0;
        re = 0;

        // Apply reset
        #20;
        rst_n = 1;
        #10;

        // Write to CTRL register
        addr = 8'h04;
        wdata = 64'hDEAD_BEEF_CAFE_BABE;
        we = 1;
        #10 we = 0;

        // Read from CTRL
        re = 1;
        #10 $display("CTRL = %h", rdata);
        re = 0;

        // Write to CLC register (DISR=0, RMC=01)
        addr = 8'h08;
        wdata = 64'h0000_0000_0000_0004;
        we = 1;
        #10 we = 0;

        // Read from CLC
        re = 1;
        #10 $display("CLC = %h", rdata);
        re = 0;

        // Read STATUS register
        addr = 8'h0C;
        re = 1;
        #10 $display("STATUS = %h (BUSY, IRQ_Pending)", rdata);
        re = 0;

        // Enable IRQ
        addr = 8'h10;
        wdata = 64'h0000_0000_0000_0001;
        we = 1;
        #10 we = 0;

        // Trigger IRQ by setting CTRL[0]
        addr = 8'h04;
        wdata = 64'h0000_0000_0000_0001;
        we = 1;
        #10 we = 0;

        // Read IS register
        addr = 8'h14;
        re = 1;
        #10 $display("IS = %h", rdata);
        re = 0;

        // Clear IRQ using IR register
        addr = 8'h18;
        wdata = 64'h0000_0000_0000_0001;
        we = 1;
        #10 we = 0;

        // Confirm IRQ cleared
        addr = 8'h14;
        re = 1;
        #10 $display("IS (after clear) = %h", rdata);
        re = 0;

        #20;
        $display("----- Testbench completed -----");
        $finish;
    end

endmodule
