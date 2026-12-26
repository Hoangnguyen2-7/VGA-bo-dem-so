module digit_7seg_vga (
    input  wire [9:0] px, py,      // T?a ?? ?i?m ?nh hi?n t?i
    input  wire [9:0] org_x, org_y,// T?a ?? góc trên-trái c?a ch? s?
    input  wire [3:0] digit,       // Giá tr? s? 0..9
    output wire       pixel_on     // 1 n?u ?i?m ?nh thu?c nét s?
);
    // Kích th??c s?: R?ng 60px, Cao 120px, ?? dày nét 12px
    localparam W = 60, H = 120, T = 12;

    reg [6:0] seg; // Th? t?: a, b, c, d, e, f, g
    always @(*) begin
        case (digit)
            4'd0: seg = 7'b1111110;
            4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;
            4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;
            4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;
            4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1111011;
            default: seg = 7'b0000000;
        endcase
    end

    wire in_x = (px >= org_x) && (px < org_x + W);
    wire in_y = (py >= org_y) && (py < org_y + H);

    wire seg_a = seg[6] && in_x && (py >= org_y) && (py < org_y + T);
    wire seg_g = seg[0] && in_x && (py >= org_y + H/2 - T/2) && (py < org_y + H/2 + T/2);
    wire seg_d = seg[3] && in_x && (py >= org_y + H - T) && (py < org_y + H);

    wire seg_f = seg[1] && (px >= org_x) && (px < org_x + T) && (py >= org_y) && (py < org_y + H/2);
    wire seg_b = seg[5] && (px >= org_x + W - T) && (px < org_x + W) && (py >= org_y) && (py < org_y + H/2);
    wire seg_e = seg[2] && (px >= org_x) && (px < org_x + T) && (py >= org_y + H/2) && (py < org_y + H);
    wire seg_c = seg[4] && (px >= org_x + W - T) && (px < org_x + W) && (py >= org_y + H/2) && (py < org_y + H);

    assign pixel_on = in_x && in_y && (seg_a | seg_b | seg_c | seg_d | seg_e | seg_f | seg_g);
endmodule
