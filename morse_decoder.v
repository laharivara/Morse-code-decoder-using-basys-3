module morse_decoder(
    input clk,
    input sw_dot_dash,     // 0 = dot, 1 = dash
    input btn_enter,
    input btn_decode,
    input btn_clear,
    output reg [6:0] seg,
    output reg [3:0] an
);
 
    reg [19:0] cnt_enter = 0, cnt_decode = 0, cnt_clear = 0;
    reg enter_clean = 0, decode_clean = 0, clear_clean = 0;
    reg last_enter = 0, last_decode = 0, last_clear = 0;
 
    reg [3:0] sequence = 0;
    reg [2:0] seq_length = 0;
 
    initial begin
        an = 4'b1110;
        seg = 7'b1111111;
    end
 
    always @(posedge clk) begin
        an <= 4'b1110;
 
        if (btn_enter != enter_clean) begin
            cnt_enter <= cnt_enter + 1;
            if (cnt_enter == 500000) begin
                enter_clean <= btn_enter;
                cnt_enter <= 0;
            end
        end else begin
            cnt_enter <= 0;
        end
 
        if (btn_decode != decode_clean) begin
            cnt_decode <= cnt_decode + 1;
            if (cnt_decode == 500000) begin
                decode_clean <= btn_decode;
                cnt_decode <= 0;
            end
        end else begin
            cnt_decode <= 0;
        end
 
        if (btn_clear != clear_clean) begin
            cnt_clear <= cnt_clear + 1;
            if (cnt_clear == 500000) begin
                clear_clean <= btn_clear;
                cnt_clear <= 0;
            end
        end else begin
            cnt_clear <= 0;
        end
 
        if (enter_clean && !last_enter) begin
            if (seq_length < 4) begin
                sequence <={sequence[2:0], sw_dot_dash};
                seq_length <= seq_length + 1;
            end
        end
 
        if (clear_clean && !last_clear) begin
            sequence <= 0;
            seq_length <= 0;
            seg <= 7'b1111111;
        end
 
        if (decode_clean && !last_decode) begin
            case (seq_length)
1: begin
    case (sequence[0])
        1'b0: seg <= 7'b0000110; // E
        1'b1: seg <= 7'b0000111; // T
    endcase
end
 
2: begin
    case (sequence[1:0])
        2'b01: seg <= 7'b0001000; // A
        2'b10: seg <= 7'b0101011; // N
        2'b00: seg <= 7'b1001111; // I
        2'b11: seg <= 7'b0101010; // M
    endcase
end
 
3: begin
    case (sequence[2:0])
        3'b000: seg <= 7'b0010010; // S
        3'b001: seg <= 7'b1000000; // D-
        3'b010: seg <= 7'b0101111; // R
        3'b011: seg <= 7'b1000010; // G-
        3'b100: seg <= 7'b1000001; // U
        3'b101: seg <= 7'b0000111; // K
        3'b110: seg <= 7'b1100011; // W
        3'b111: seg <= 7'b1000000; // O-
    endcase
end
 
4: begin
    case (sequence)
        4'b0000: seg <= 7'b0001001; // H
        4'b1000: seg <= 7'b0000011; // B-
        4'b0100: seg <= 7'b1000111; // L
        4'b0011: seg <= 7'b0100100; // Z
        4'b0111: seg <= 7'b0001100; // P
        4'b1010: seg <= 7'b1000110; // C-
        4'b1101: seg <= 7'b0001001; // X
        4'b0110: seg <= 7'b0011000; // Q-
        4'b1110: seg <= 7'b1110001; // J-
        4'b1001: seg <= 7'b0010001; // Y-
        default:  seg <= 7'b1111111;
    endcase
end
 
                default: seg <= 7'b1111111;
            endcase
        end
 
        last_enter  <= enter_clean;
        last_decode <= decode_clean;
        last_clear  <= clear_clean;
    end
 
endmodule