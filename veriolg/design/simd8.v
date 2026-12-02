`timescale 1ns/1ps
module simd8 (
input wire [7:0] a,
input wire [7:0] b,
input wire cin,
input wire simd_mode,
output wire [7:0] s,
output wire c4,
output wire c8
);
wire mode_n,cg_n,cin1;
cla4 u_cla0 (.a(a[3:0]),.b(b[3:0]),.c0(cin),.s(s[3:0]),.c4(c4));
not u_mi (mode_n,simd_mode);
nand u_cg (cg_n,c4,mode_n);
not u_ci (cin1,cg_n);
cla4 u_cla1 (.a(a[7:4]),.b(b[7:4]),.c0(cin1),.s(s[7:4]),.c4(c8));
endmodule
