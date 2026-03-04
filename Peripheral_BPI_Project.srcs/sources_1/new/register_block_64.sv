//========================================
// File: register_block_64.sv
// Description: 64-bit BPI-Compliant Register Block for RISC-V
//========================================

module register_block_64 (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [7:0]  addr,
    input  logic [63:0] wdata,
    output logic [63:0] rdata,
    input  logic        we,
    input  logic        re
);

    // Internal 64-bit Registers
    logic [63:0] ID     = 64'h0000_C0FF_EE00_0001; // Peripheral ID (read-only)
    logic [63:0] CTRL;     // Control Register
    logic [63:0] STATUS;   // Status Register
    logic [63:0] CLC;      // Clock Control Register

    // IRQ-related registers
    logic [63:0] IE;       // Interrupt Enable
    logic [63:0] IS;       // Interrupt Status
    logic [63:0] IR;       // Interrupt Request (write 1 to clear)

    // Derived signal bits
    wire DISR = CLC[0];
    wire DISS = CLC[1];
    wire [1:0] RMC = CLC[3:2];

    // Busy signal simulation (example flag)
    logic BUSY;

    // Write and Interrupt Logic (single always_ff block)
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            CTRL   <= 64'h0000_0000_0000_0000;
            CLC    <= 64'h0000_0000_0000_0003;
            IE     <= 64'h0000_0000_0000_0000;
            IS     <= 64'h0000_0000_0000_0000;
            IR     <= 64'h0000_0000_0000_0000;
        end else begin
            IR <= 64'h0; // Reset IR after every clock (mirror behavior)

            if (we) begin
                case (addr)
                    8'h04: CTRL <= wdata;
                    8'h08: CLC  <= wdata;
                    8'h10: IE   <= wdata;
                    8'h18: begin
                        IR <= wdata;
                        IS <= IS & ~wdata; // Clear IS bits
                    end
                endcase
            end

            // Simulated IRQ Trigger (e.g., CTRL[0] as trigger)
            if (CTRL[0] && IE[0])
                IS[0] <= 1'b1;
        end
    end

    // STATUS register logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            STATUS <= 64'h0;
        end else begin
            STATUS[0] <= BUSY;           // Bit 0 = BUSY
            STATUS[1] <= |(IS & IE);     // Bit 1 = IRQ pending
        end
    end

    // READ logic
    always_comb begin
        rdata = 64'h0;
        if (re) begin
            case (addr)
                8'h00: rdata = ID;
                8'h04: rdata = CTRL;
                8'h08: rdata = CLC;
                8'h0C: rdata = STATUS;
                8'h10: rdata = IE;
                8'h14: rdata = IS;
                8'h18: rdata = IR; // Return IR value if needed
            endcase
        end
    end

endmodule
