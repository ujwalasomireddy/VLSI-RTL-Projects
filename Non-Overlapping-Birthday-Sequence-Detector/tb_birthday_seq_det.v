`timescale 1ns/1ps

module tb_birthday_seq_det;

    reg  i_clk;
    reg  i_rst;
    reg  i_seq;
    wire o_detected;

    birthday_seq_det dut (
        .i_clk      (i_clk),
        .i_rst      (i_rst),
        .i_seq      (i_seq),
        .o_detected (o_detected)
    );

    initial i_clk = 0;
    always #5 i_clk = ~i_clk;

    initial begin
        i_rst = 1; i_seq = 0;
        @(posedge i_clk);
        i_rst <= 0;

        // Sequence 1: 1010_10000 (detect)
        @(posedge i_clk) i_seq <= 1;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 1;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 1;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 0; // o_detected = 1 for this full clock cycle

        // Sequence 2: 1010_10001 (no detect)
        @(posedge i_clk) i_seq <= 1;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 1;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 1;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 0;
        @(posedge i_clk) i_seq <= 1; // o_detected = 0

        #20 $finish;
    end

endmodule
