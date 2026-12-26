module vga_sync (
    input  wire       clk_25m,
    input  wire       rst,
    output wire       hsync,
    output wire       vsync,
    output wire       video_on,
    output wire [9:0] pixel_x,
    output wire [9:0] pixel_y
);
    // Thông s? chu?n VGA 640x480 @ 60Hz
    localparam HD = 640, HF = 16, HS = 96, HB = 48; // T?ng = 800
    localparam VD = 480, VF = 10, VS = 2,  VB = 33; // T?ng = 525

    reg [9:0] h_cnt = 0;
    reg [9:0] v_cnt = 0;

    always @(posedge clk_25m or posedge rst) begin
        if (rst) begin
            h_cnt <= 0;
            v_cnt <= 0;
        end else begin
            if (h_cnt == HD + HF + HS + HB - 1) begin
                h_cnt <= 0;
                if (v_cnt == VD + VF + VS + VB - 1)
                    v_cnt <= 0;
                else
                    v_cnt <= v_cnt + 1;
            end else begin
                h_cnt <= h_cnt + 1;
            end
        end
    end

    assign hsync    = ~((h_cnt >= HD + HF) && (h_cnt < HD + HF + HS));
    assign vsync    = ~((v_cnt >= VD + VF) && (v_cnt < VD + VF + VS));
    assign video_on = (h_cnt < HD) && (v_cnt < VD);
    assign pixel_x  = h_cnt;
    assign pixel_y  = v_cnt;
endmodule
