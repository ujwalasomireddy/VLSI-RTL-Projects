module mem_ctrl #(
    parameter MEM_DEPTH = 256,
    parameter MEM_WIDTH = 32,
    parameter ADDR_WIDTH = $clog2(MEM_DEPTH)
)(
    input clk,

    // Port A - Write
    input i_wr_en,
    input [ADDR_WIDTH-1:0] i_wr_addr,
    input [MEM_WIDTH-1:0] i_wr_data,

    // Port B - Read
    input i_rd_en,
    input [ADDR_WIDTH-1:0] i_rd_addr,
    output reg [MEM_WIDTH-1:0] o_rd_data
);

    reg [MEM_WIDTH-1:0] mem [0:MEM_DEPTH-1];

    // Write operation
    always @(posedge clk) begin
        if (i_wr_en)
            mem[i_wr_addr] <= i_wr_data;
    end

    // Read operation
    always @(posedge clk) begin
        if (i_rd_en)
            o_rd_data <= mem[i_rd_addr];
    end

endmodule
