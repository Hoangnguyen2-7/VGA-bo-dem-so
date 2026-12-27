# VGA-bo-dem-so — Đồng hồ số / Bộ đếm số lớn trên FPGA Arty A7-35T

Thiết kế mạch đồng hồ số / bộ đếm số lớn xuất hình ảnh chuẩn VGA `640x480@60Hz` bằng Verilog trên Xilinx Vivado cho board **Digilent Arty A7-35T** (`xc7a35ticsg324-1L`), tận dụng xung clock 100 MHz, nút nhấn `BTN0` (reset), công tắc `SW0` (`sw_pause`), `SW1` (`sw_color`) và ngõ ra Pmod VGA.

## 1. Liên kết nộp bài
- **Video thực hành và báo cáo (Google Drive):** `(https://drive.google.com/drive/folders/1qpBq_MBFEpY_lx1MFulGQmt-yOiUV5I7?usp=drive_link)`

## 2. Kiến trúc hệ thống
- `vga_sync`: Tạo xung đồng bộ ngang/dọc (`hsync`, `vsync`), vùng hiển thị hợp lệ (`video_on`) và tọa độ điểm ảnh `(pixel_x, pixel_y)`.
- `time_counter`: Đếm thời gian `HH:MM:SS` từ xung 100 MHz, hỗ trợ reset và tạm dừng theo `sw_pause`.
- `digit_7seg_vga`: Vẽ các chữ số kích thước lớn kiểu nét 7 đoạn theo tọa độ điểm ảnh.
- `top_vga_clock`: Ghép nối các khối, chia xung 25 MHz cho VGA và xuất tín hiệu màu RGB 4-bit theo `sw_color`.

## 3. Cấu trúc thư mục
- `vga_digital_clock.xpr`: Dự án Vivado.
- `vga_digital_clock.srcs/`: Mã nguồn RTL Verilog, testbench và file ràng buộc chân (`.xdc`).
- `tb_vga_clock_behav.wcfg`: Cấu hình dạng sóng mô phỏng.
- `Vga.bit`: File bitstream đã tổng hợp sẵn để nạp lên kit.

## 4. Hướng dẫn chạy kiểm thử
### Mô phỏng RTL (Vivado)
1. Mở `vga_digital_clock.xpr` trên Vivado.
2. Chạy **Run Simulation** -> **Run Behavioral Simulation**, mở `tb_vga_clock_behav.wcfg` và kiểm tra chu kỳ `vga_hsync`, `vga_vsync` cùng tín hiệu RGB.

### Nạp thực tế trên kit Arty A7-35T
1. Cắm cáp USB JTAG, nối Pmod VGA và màn hình.
2. Mở **Hardware Manager** -> **Auto connect** -> **Program Device** chọn `Vga.bit`.
3. Kiểm tra `BTN0` (reset), `SW0` (tạm dừng/chạy tiếp) và `SW1` (đổi màu hiển thị).

## 5. Video demo kết quả và báo cáo 
Xem video quay mô phỏng và thao tác thực tế tại liên kết Google Drive :https://drive.google.com/drive/folders/1qpBq_MBFEpY_lx1MFulGQmt-yOiUV5I7?usp=drive_link.
