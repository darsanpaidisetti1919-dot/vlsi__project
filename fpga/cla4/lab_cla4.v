// Board test wrapper for the Part I circuit (cla4_top, unchanged) on the
// RealDigital Boolean board. Everything runs on the 100 MHz board clock.
// btn3 steps through four scenarios (shown on led13..12), btn2 clears the
// error flag. A built-in checker compares the registered outputs of
// cla4_top with a + b + c0 of the vector applied two clocks earlier
// (input flip-flop + output flip-flop) and latches any mismatch on led15.
//   0 manual       a = sw3..0, b = sw7..4, c0 = sw8; result on led4..0
//   1 c0 toggle    a, b from the switches (set A = 1111, B = 0000), c0 is a
//                  square wave of period 2 x 2^STEP_LOG2 clocks (2.56 us):
//                  the handout's worst-case carry vector, for the scope
//   2 exhaustive   all 512 (a, b, c0) in counter order, one new vector every
//                  clock (100 MHz), c0 = counter bit 0, so it toggles at 50 MHz
//   3 random       16-bit LFSR, one new vector every clock (100 MHz)
// sw15 = fault injection: inverts s0 as seen by the checker, so led15 must
// light (shows that the checker can fail).
// Scope (Pmod JD pins 1..4): jd0 = c0 into cla4_top, jd1 = s0, jd2 = s3, jd3 = c4.
`timescale 1ns/1ps
module lab_cla4 #(parameter STEP_LOG2 = 7, DEB_LOG2 = 20) (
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
    reg [8:0]  ex;            // exhaustive counter {b, a, c0}
    reg [15:0] lfsr;
    reg        c0_sq;
    initial begin scen = 0; cnt = 0; ex = 0; lfsr = 16'hACE1; c0_sq = 0; end
    wire tick = (cnt[STEP_LOG2-1:0] == {STEP_LOG2{1'b1}});
    always @(posedge clk) begin
        cnt <= cnt + 1'b1;
        if (next_p) scen <= scen + 1'b1;
        ex   <= ex + 1'b1;
        lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};
        if (tick) c0_sq <= ~c0_sq;
    end

    // vector applied to the D pins of cla4_top's input flip-flops
    reg [3:0] va, vb;
    reg       vc;
    initial begin va = 0; vb = 0; vc = 0; end
    always @(posedge clk) begin
        case (scen)
            2'd0: begin va <= sw_s[3:0]; vb <= sw_s[7:4]; vc <= sw_s[8]; end
            2'd1: begin va <= sw_s[3:0]; vb <= sw_s[7:4]; vc <= c0_sq;   end
            2'd2: begin va <= ex[4:1];   vb <= ex[8:5];   vc <= ex[0];   end
            default: begin va <= lfsr[3:0]; vb <= lfsr[7:4]; vc <= lfsr[8]; end
        endcase
    end

    wire [3:0] s;
    wire       c4;
    cla4_top u_dut (.clk(clk), .a(va), .b(vb), .c0(vc), .s(s), .c4(c4));

    // checker: expected result delayed by the two flip-flop stages of cla4_top
    reg [4:0] exp1, exp2;
    reg [2:0] valid;          // counts 3 clocks after a scenario change
    reg [1:0] scen_d;
    reg       err;
    initial begin exp1 = 0; exp2 = 0; valid = 0; scen_d = 0; err = 0; end
    wire [4:0] got = {c4, s[3:1], s[0] ^ sw_s[15]};
    always @(posedge clk) begin
        exp1   <= va + vb + vc;
        exp2   <= exp1;
        scen_d <= scen;
        if (scen != scen_d) valid <= 0;
        else if (valid != 3'd3) valid <= valid + 1'b1;
        if (clr_p || scen != scen_d) err <= 1'b0;
        else if (valid == 3'd3 && got != exp2) err <= 1'b1;
    end

    assign led = {err, cnt[26], scen, 7'd0, c4, s};
    assign jd  = {c4, s[3], s[0], vc};
endmodule
