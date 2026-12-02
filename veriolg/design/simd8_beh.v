`timescale 1ns/1ps
// behavioural SIMD 8-bit adder (two 4-bit CLA)
// simd_mode=0 -> one 8-bit add, simd_mode=1 -> two 4-bit adds
module simd8_beh (
input wire [7:0] a,
input wire [7:0] b,
input wire cin,
input wire simd_mode,
output wire [7:0] s,
output wire c4,
output wire c8
);
wire cin1;
assign cin1=c4 & ~simd_mode;
cla4_beh u_cla0 (.a(a[3:0]),.b(b[3:0]),.c0(cin),.s(s[3:0]),.c4(c4));
cla4_beh u_cla1 (.a(a[7:4]),.b(b[7:4]),.c0(cin1),.s(s[7:4]),.c4(c8));
endmodule
