module time_counter (
    input  wire       clk,       // 100 MHz
    input  wire       rst,
    input  wire       pause,
    output reg  [3:0] h_tens, h_ones,
    output reg  [3:0] m_tens, m_ones,
    output reg  [3:0] s_tens, s_ones
);
    // T?o xung 1Hz t? 100MHz (??m t?i 99_999_999)
    reg [26:0] sec_cnt = 0;
    wire tick_1hz = (sec_cnt == 27'd99_999_999);

    always @(posedge clk or posedge rst) begin
        if (rst)
            sec_cnt <= 0;
        else if (!pause) begin
            if (tick_1hz) sec_cnt <= 0;
            else          sec_cnt <= sec_cnt + 1;
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            h_tens <= 0; h_ones <= 0;
            m_tens <= 0; m_ones <= 0;
            s_tens <= 0; s_ones <= 0;
        end else if (tick_1hz && !pause) begin
            if (s_ones == 9) begin
                s_ones <= 0;
                if (s_tens == 5) begin
                    s_tens <= 0;
                    if (m_ones == 9) begin
                        m_ones <= 0;
                        if (m_tens == 5) begin
                            m_tens <= 0;
                            if (h_tens == 2 && h_ones == 3) begin
                                h_tens <= 0; h_ones <= 0;
                            end else if (h_ones == 9) begin
                                h_ones <= 0; h_tens <= h_tens + 1;
                            end else begin
                                h_ones <= h_ones + 1;
                            end
                        end else m_tens <= m_tens + 1;
                    end else m_ones <= m_ones + 1;
                end else s_tens <= s_tens + 1;
            end else s_ones <= s_ones + 1;
        end
    end
endmodule
