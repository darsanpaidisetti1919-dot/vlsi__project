// Helpers for the board test wrappers (Part III.2): input synchroniser and
// button pulse (synchronised, debounced by sampling every 2^DEB_LOG2 clocks,
// one clock-wide pulse on each press).
`timescale 1ns/1ps
module sync2 #(parameter W = 1) (
    input  wire         clk,
    input  wire [W-1:0] d,
    output reg  [W-1:0] q
);
    reg [W-1:0] m;
    initial begin m = 0; q = 0; end
    always @(posedge clk) begin m <= d; q <= m; end
endmodule

module btn_pulse #(parameter DEB_LOG2 = 20) (
    input  wire clk,
    input  wire btn,      // already synchronised
    output reg  press
);
    reg [DEB_LOG2-1:0] cnt;
    reg s, s_old;
    initial begin cnt = 0; s = 0; s_old = 0; press = 0; end
    always @(posedge clk) begin
        cnt   <= cnt + 1'b1;
        press <= 1'b0;
        if (cnt == 0) begin
            s     <= btn;
            s_old <= s;
            press <= s & ~s_old;
        end
    end
endmodule
