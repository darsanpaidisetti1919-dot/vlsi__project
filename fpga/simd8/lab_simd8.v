// Board test wrapper for the Part II circuit (simd8_top, unchanged) on the
// RealDigital Boolean board. Everything runs on the 100 MHz board clock.
// btn3 steps through four scenarios (led13..12), btn2 clears the error flag.
// A built-in checker compares the registered outputs of simd8_top with the
// expected result of the vector applied two clocks earlier and latches any
// mismatch on led15. Expected: mode 0 {c8, s} = a + b + cin, c4 = carry out
// of a[3:0] + b[3:0] + cin; mode 1 {c4, s[3:0]} = a[3:0] + b[3:0] + cin and
// {c8, s[7:4]} = a[7:4] + b[7:4] (carry into the upper half forced to 0).
//   0 manual       a = sw7..0, b = sw15..8, cin = btn0, simd_mode = btn1 (held)
//   1 carry toggle a, b from the switches (set A = FF, B = 00); cin is a square
//                  wave of period 2 x 2^STEP_LOG2 clocks (2.56 us) and
//                  simd_mode a square wave of twice that period, so one scope
//                  screen shows the carry rippling into s7/c8 in mode 0 and
//                  being blocked in mode 1
//   2 exhaustive   all 2^18 (a, b, cin, simd_mode) in counter order, one new
//                  vector every clock (100 MHz), cin = counter bit 0
//   3 random       24-bit LFSR, one new vector every clock (100 MHz)
// In scenarios 2 and 3, holding btn0 inverts s0 as seen by the checker
// (fault injection: led15 must light).
// Scope (Pmod JD pins 1..4): jd0 = cin, jd1 = simd_mode (both into simd8_top),
// jd2 = s7, jd3 = c8.
`timescale 1ns/1ps
module lab_simd8 #(parameter STEP_LOG2 = 7, DEB_LOG2 = 20) (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [3:0]  btn,
    output wire [15:0] led,
    output wire [3:0]  jd
);
    wire [15:0] sw_s;
    wire [3:0]  btn_s;
    sync2 #(16) u_ssw (.clk(clk), .d(sw),  .q(sw_s));
    sync2 #(4)  u_sbt (.clk(clk), .d(btn), .q(btn_s));
    wire next_p, clr_p;
    btn_pulse #(DEB_LOG2) u_b3 (.clk(clk), .btn(btn_s[3]), .press(next_p));
    btn_pulse #(DEB_LOG2) u_b2 (.clk(clk), .btn(btn_s[2]), .press(clr_p));

    reg [1:0]  scen;
    reg [26:0] cnt;
    reg [17:0] ex;            // exhaustive counter {simd_mode, b, a, cin}
    reg [23:0] lfsr;
    reg        cin_sq, mode_sq;
    initial begin scen = 0; cnt = 0; ex = 0; lfsr = 24'h5A3C9F; cin_sq = 0; mode_sq = 0; end
    wire tick = (cnt[STEP_LOG2-1:0] == {STEP_LOG2{1'b1}});
    always @(posedge clk) begin
        cnt <= cnt + 1'b1;
        if (next_p) scen <= scen + 1'b1;
        ex   <= ex + 1'b1;
        lfsr <= {lfsr[22:0], lfsr[23] ^ lfsr[22] ^ lfsr[21] ^ lfsr[16]};
        if (tick) begin
            cin_sq <= ~cin_sq;
            if (cin_sq) mode_sq <= ~mode_sq;
        end
    end

    reg [7:0] va, vb;
    reg       vc, vm;
    initial begin va = 0; vb = 0; vc = 0; vm = 0; end
    always @(posedge clk) begin
        case (scen)
            2'd0: begin va <= sw_s[7:0]; vb <= sw_s[15:8]; vc <= btn_s[0]; vm <= btn_s[1]; end
            2'd1: begin va <= sw_s[7:0]; vb <= sw_s[15:8]; vc <= cin_sq;   vm <= mode_sq;  end
            2'd2: begin va <= ex[8:1];   vb <= ex[16:9];   vc <= ex[0];    vm <= ex[17];   end
            default: begin va <= lfsr[7:0]; vb <= lfsr[15:8]; vc <= lfsr[16]; vm <= lfsr[17]; end
        endcase
    end

    wire [7:0] s;
    wire       c4, c8;
    simd8_top u_dut (.clk(clk), .a(va), .b(vb), .cin(vc), .simd_mode(vm),
                     .s(s), .c4(c4), .c8(c8));

    // reference model
    wire [4:0] lo = va[3:0] + vb[3:0] + vc;
    wire [4:0] hi = va[7:4] + vb[7:4] + (vm ? 1'b0 : lo[4]);
    reg  [9:0] exp1, exp2;    // {c8, c4, s}
    reg  [2:0] valid;
    reg  [1:0] scen_d;
    reg        err;
    initial begin exp1 = 0; exp2 = 0; valid = 0; scen_d = 0; err = 0; end
    wire inject = scen[1] & btn_s[0];
    wire [9:0] got = {c8, c4, s[7:1], s[0] ^ inject};
    always @(posedge clk) begin
        exp1   <= {hi[4], lo[4], hi[3:0], lo[3:0]};
        exp2   <= exp1;
        scen_d <= scen;
        if (scen != scen_d) valid <= 0;
        else if (valid != 3'd3) valid <= valid + 1'b1;
        if (clr_p || scen != scen_d) err <= 1'b0;
        else if (valid == 3'd3 && got != exp2) err <= 1'b1;
    end

    // simd_mode as applied, delayed like the outputs, so led10 belongs to the result shown
    reg vm1, vm2;
    initial begin vm1 = 0; vm2 = 0; end
    always @(posedge clk) begin vm1 <= vm; vm2 <= vm1; end

    assign led = {err, cnt[26], scen, 1'b0, vm2, c8, c4, s};
    assign jd  = {c8, s[7], vm, vc};
endmodule
