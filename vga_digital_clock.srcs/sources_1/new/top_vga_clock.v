module top_vga_clock (
    input  wire       clk_100m,
    input  wire       btn_rst,
    input  wire       sw_pause,
    input  wire       sw_color,
    output wire       vga_hsync,
    output wire       vga_vsync,
    output wire [3:0] vga_r,
    output wire [3:0] vga_g,
    output wire [3:0] vga_b
);
    // Chia xung 100MHz -> 25MHz (chia 4)
    reg [1:0] clk_cnt = 0;
    always @(posedge clk_100m) clk_cnt <= clk_cnt + 1;
    wire clk_25m = clk_cnt[1];

    wire video_on;
    wire [9:0] px, py;

    vga_sync u_sync (
        .clk_25m(clk_25m), .rst(btn_rst),
        .hsync(vga_hsync), .vsync(vga_vsync),
        .video_on(video_on), .pixel_x(px), .pixel_y(py)
    );

    wire [3:0] h1, h0, m1, m0, s1, s0;
    time_counter u_time (
        .clk(clk_100m), .rst(btn_rst), .pause(sw_pause),
        .h_tens(h1), .h_ones(h0),
        .m_tens(m1), .m_ones(m0),
        .s_tens(s1), .s_ones(s0)
    );

    // Hi?n th? 6 s? l?n c?n gi?a màn hình (Y = 180)
    wire d_h1, d_h0, d_m1, d_m0, d_s1, d_s0;
    digit_7seg_vga u_d1 (.px(px), .py(py), .org_x(10'd60),  .org_y(10'd180), .digit(h1), .pixel_on(d_h1));
    digit_7seg_vga u_d2 (.px(px), .py(py), .org_x(10'd135), .org_y(10'd180), .digit(h0), .pixel_on(d_h0));
    digit_7seg_vga u_d3 (.px(px), .py(py), .org_x(10'd245), .org_y(10'd180), .digit(m1), .pixel_on(d_m1));
    digit_7seg_vga u_d4 (.px(px), .py(py), .org_x(10'd320), .org_y(10'd180), .digit(m0), .pixel_on(d_m0));
    digit_7seg_vga u_d5 (.px(px), .py(py), .org_x(10'd430), .org_y(10'd180), .digit(s1), .pixel_on(d_s1));
    digit_7seg_vga u_d6 (.px(px), .py(py), .org_x(10'd505), .org_y(10'd180), .digit(s0), .pixel_on(d_s0));

    // D?u hai ch?m ng?n cách HH : MM : SS
    wire colon1 = (px >= 212 && px < 226) && ((py >= 210 && py < 224) || (py >= 256 && py < 270));
    wire colon2 = (px >= 397 && px < 411) && ((py >= 210 && py < 224) || (py >= 256 && py < 270));

    wire fg = d_h1 | d_h0 | d_m1 | d_m0 | d_s1 | d_s0 | colon1 | colon2;

    // Xu?t màu RGB 4-bit (Xanh lá ho?c Xanh d??ng trên n?n ?en)
    assign vga_r = (!video_on) ? 4'h0 : (fg ? 4'h0 : 4'h1);
    assign vga_g = (!video_on) ? 4'h0 : (fg ? (sw_color ? 4'hF : 4'hA) : 4'h1);
    assign vga_b = (!video_on) ? 4'h0 : (fg ? (sw_color ? 4'h4 : 4'hF) : 4'h2);
endmodule
