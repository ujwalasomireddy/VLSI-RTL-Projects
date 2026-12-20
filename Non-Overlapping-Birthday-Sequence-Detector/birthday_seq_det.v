module birthday_seq_det(
    input i_clk,
    input i_rst,
    input i_seq,
    output o_detected    // 1 when 1010_10000 is detected (October_16)
);
        
    localparam S0 = 4'd0;
    localparam S1 = 4'd1;
    localparam S2 = 4'd2;
    localparam S3 = 4'd3;
    localparam S4 = 4'd4;
    localparam S5 = 4'd5;
    localparam S6 = 4'd6;
    localparam S7 = 4'd7;
    localparam S8 = 4'd8;
        
    reg [3:0] state;
    reg [3:0] next_state;
        
    // Next State Decision Logic
    always @(*) begin
        case (state) 
            S0 : next_state = (i_seq) ? S1 : S0;
            S1 : next_state = (i_seq) ? S1 : S2;
            S2 : next_state = (i_seq) ? S3 : S0;
            S3 : next_state = (i_seq) ? S1 : S4;
            S4 : next_state = (i_seq) ? S5 : S0;
            S5 : next_state = (i_seq) ? S1 : S6;
            S6 : next_state = (i_seq) ? S5 : S7;
            S7 : next_state = (i_seq) ? S1 : S8;
            S8 : next_state = (i_seq) ? S1 : S0;
            default : next_state = S0;
        endcase
    end
      
    // Next State Transition Logic
    always @(posedge i_clk) begin
        if (i_rst)
            state <= S0;
        else 
            state <= next_state;
    end

    // Driving Output (Mealy output)
    assign o_detected = (state == S8) && ~i_seq;

endmodule
