`timescale 1ns / 1ps
module tb_vga_clock;
    reg clk_100m = 0;
    reg btn_rst = 1;
    reg sw_pause = 0;
    reg sw_color = 0;
    wire vga_hsync, vga_vsync;
    wire [3:0] vga_r, vga_g, vga_b;

    top_vga_clock uut (
        .clk_100m(clk_100m), .btn_rst(btn_rst),
        .sw_pause(sw_pause), .sw_color(sw_color),
        .vga_hsync(vga_hsync), .vga_vsync(vga_vsync),
        .vga_r(vga_r), .vga_g(vga_g), .vga_b(vga_b)
    );

    always #5 clk_100m = ~clk_100m; // Chu k? 10ns = 100MHz

    initial begin
        #100 btn_rst = 0;
        #20_000_000; // Ch?y mô ph?ng kho?ng 20ms (h?n 1 khung hình VGA 16.67ms)
        $stop;
    end
endmodule
