//========================================
// File: fifo_64.sv
// Description: 64-bit Synchronous FIFO with AFULL/AEMPTY flags
//========================================

module fifo_64 #(
    parameter DEPTH = 16,                // FIFO depth (must be power of 2)
    parameter ALMOST_FULL_THRESH = 12,
    parameter ALMOST_EMPTY_THRESH = 4
)(
    input  logic        clk,
    input  logic        rst_n,

    input  logic        wr_en,           // Write enable
    input  logic [63:0] wr_data,         // Write data

    input  logic        rd_en,           // Read enable
    output logic [63:0] rd_data,         // Read data

    output logic        full,            // FIFO full
    output logic        empty,           // FIFO empty
    output logic        almost_full,     // Almost full
    output logic        almost_empty     // Almost empty
);

    localparam ADDR_WIDTH = $clog2(DEPTH);

    logic [63:0] mem [0:DEPTH-1];        // FIFO memory
    logic [ADDR_WIDTH-1:0] wr_ptr, rd_ptr;
    logic [ADDR_WIDTH:0] count;          // To track occupancy

    // Write logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr <= 0;
        end else if (wr_en && !full) begin
            mem[wr_ptr] <= wr_data;
            wr_ptr <= wr_ptr + 1;
        end
    end

    // Read logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_ptr <= 0;
        end else if (rd_en && !empty) begin
            rd_ptr <= rd_ptr + 1;
        end
    end

    // Output data
    assign rd_data = mem[rd_ptr];

    // Count logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= 0;
        end else begin
            case ({wr_en && !full, rd_en && !empty})
                2'b10: count <= count + 1;
                2'b01: count <= count - 1;
                default: count <= count;
            endcase
        end
    end

    // Flags
    assign full         = (count == DEPTH);
    assign empty        = (count == 0);
    assign almost_full  = (count >= ALMOST_FULL_THRESH);
    assign almost_empty = (count <= ALMOST_EMPTY_THRESH);

endmodule
