`timescale 1ns/1ps

module tb_mem_ctrl;

    reg clk;
    reg i_wr_en, i_rd_en;
    reg [7:0] i_wr_addr, i_rd_addr;
    reg [31:0] i_wr_data;
    wire [31:0] o_rd_data;

    integer i;
    integer error_count;
    reg [31:0] expected_data;

    // DUT instantiation
    mem_ctrl dut (
        .clk(clk),
        .i_wr_en(i_wr_en),
        .i_wr_addr(i_wr_addr),
        .i_wr_data(i_wr_data),
        .i_rd_en(i_rd_en),
        .i_rd_addr(i_rd_addr),
        .o_rd_data(o_rd_data)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        i_wr_en = 0;
        i_rd_en = 0;
        i_wr_addr = 0;
        i_rd_addr = 0;
        i_wr_data = 0;
        error_count = 0;

        // STEP 1: WRITE ALL 256 LOCATIONS
        $display("Starting Memory Write...");

        for (i = 0; i < 256; i = i + 1) begin
            @(negedge clk);
            i_wr_en = 1;
            i_wr_addr = i;
            i_wr_data = i;
        end

        // Disable write after all locations are written
        @(negedge clk);
        i_wr_en = 0;

        $display("All 256 locations written successfully.");

        // STEP 2: READ AND CHECK ALL LOCATIONS
        $display("Starting Memory Read and Verification...");

        for (i = 0; i < 256; i = i + 1) begin
            @(negedge clk);
            i_rd_en = 1;
            i_rd_addr = i;

            @(posedge clk);
            #1;

            expected_data = i;

            // STEP 3: COMPARE EXPECTED AND ACTUAL DATA
            if (o_rd_data !== expected_data) begin
                error_count = error_count + 1;
                $display("ERROR at Address %0d", i);
                $display("Expected = %h, Received = %h", expected_data, o_rd_data);
            end
        end

        @(negedge clk);
        i_rd_en = 0;

        // FINAL REPORT
        $display("       MEMORY TEST COMPLETE     ");
        $display("Addresses tested : 256");
        $display("Errors           : %0d", error_count);

        if (error_count == 0)
            $display("RESULT           : PASS");
        else
            $display("RESULT           : FAIL");

        $finish;

    end

endmodule
