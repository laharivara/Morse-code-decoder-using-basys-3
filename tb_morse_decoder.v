`timescale 1ns/1ps
module morse_decoder_tb;
    reg clk;
    reg sw_dot_dash;
    reg btn_enter;
    reg btn_decode;
    reg btn_clear;
    wire [6:0] seg;
    wire [3:0] an;
    morse_decoder dut (
        .clk(clk),
        .sw_dot_dash(sw_dot_dash),
        .btn_enter(btn_enter),
        .btn_decode(btn_decode),
        .btn_clear(btn_clear),
        .seg(seg),
        .an(an)
    );
    always #5 clk = ~clk;   // 100 MHz clock
    initial begin
        clk = 0;
        sw_dot_dash = 0;
        btn_enter = 0;
        btn_decode = 0;
        btn_clear = 0;
        #100;
        // Enter dot
        sw_dot_dash = 0;
        press_enter();
        // Enter dash
        sw_dot_dash = 1;
        press_enter();
        // Decode
        press_decode();
        // Clear
        press_clear();
        // Enter dot dot dot
        sw_dot_dash = 0; press_enter();
        sw_dot_dash = 0; press_enter();
        sw_dot_dash = 0; press_enter();
        // Decode again
        press_decode();
        #500;
        $stop;
    end
    task press_enter;
    begin
        btn_enter = 1;
        #20_000_000;  // 20 ms, enough for debounce to recognize
        btn_enter = 0;
        #20_000_000;
    end
    endtask
    task press_decode;
    begin
        btn_decode = 1;
        #20_000_000;
        btn_decode = 0;
        #20_000_000;
    end
    endtask
    task press_clear;
    begin
        btn_clear = 1;
        #20_000_000;
        btn_clear = 0;
        #20_000_000;
    end
    endtask
endmodule
