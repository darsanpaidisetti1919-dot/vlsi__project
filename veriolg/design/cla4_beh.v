`timescale 1ns/1ps
// behavioural 4-bit carry look ahead adder
module cla4_beh (
input wire [3:0] a,
input wire [3:0] b,
input wire c0,
output reg [3:0] s,
output reg c4
);
reg [3:0] p,g;
reg [4:0] c;
always @(*) begin
    p=a ^ b;
    g=a & b;
    c[0]=c0;
    c[1]=g[0] | (p[0] & c0);
    c[2]=g[1] | (p[1] & g[0]) | (p[1] & p[0] & c0);
    c[3]=g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c0);
    c[4]=g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
         | (p[3] & p[2] & p[1] & p[0] & c0);
    s=p ^ c[3:0];
    c4=c[4];
end
endmodule
