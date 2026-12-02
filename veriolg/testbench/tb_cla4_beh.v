`timescale 1ns/1ps
module tb_cla4_beh;
reg [3:0] a,b;
reg c0;
wire [3:0] s;
wire c4;
reg [4:0] expected;
integer ia,ib,ic;
integer errors;
integer tests;
cla4_beh dut (.a(a),.b(b),.c0(c0),.s(s),.c4(c4));
initial begin
    errors=0;
    tests=0;
    $dumpfile("cla4_beh.vcd");
    $dumpvars(0,tb_cla4_beh);
    for (ia=0; ia < 16; ia=ia + 1)
    for (ib=0; ib < 16; ib=ib + 1)
    for (ic=0; ic < 2; ic=ic + 1) begin
        a=ia; b=ib; c0=ic;
        expected=ia + ib + ic;
        #5;
        tests=tests + 1;
        if ({c4,s}!=expected) begin
            errors=errors + 1;
            $display("WRONG: a=%0d b=%0d c0=%0d -> got %0d, expected %0d",
                     ia,ib,ic,{c4,s},expected);
        end
        #5;
    end
    $display("RESULT tb_cla4_beh: tests=%0d errors=%0d %s",
             tests,errors,(errors==0) ? "PASS" : "FAIL");
    $finish;
end
endmodule
