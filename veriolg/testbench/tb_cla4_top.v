`timescale 1ns/1ps
module tb_cla4_top;
reg clk;
reg [3:0]a,b;
reg c0;
wire [3:0] s;
wire c4;
reg [4:0] expected;
integer ia,ib,ic;
integer errors;
integer tests;
cla4_top dut (.clk(clk),.a(a),.b(b),.c0(c0),.s(s),.c4(c4));
initial clk=0;
always #5 clk=~clk;
initial begin
    errors=0;
    tests=0;
    a=0; b=0; c0=0; expected=0;
    $dumpfile("cla4_top.vcd");
    $dumpvars(0,tb_cla4_top);
    #200;
    for (ia=0; ia < 16; ia=ia + 1)
    for (ib=0; ib < 16; ib=ib + 1)
    for (ic=0; ic < 2; ic=ic + 1) begin
        @(negedge clk);
        a=ia; b=ib; c0=ic;
        @(posedge clk);
        @(posedge clk);
        #1;
        expected=ia + ib + ic;
        tests=tests + 1;
        if ({c4,s}!=expected) begin
            errors=errors + 1;
            $display("WRONG: a=%0d b=%0d c0=%0d -> got %0d, expected %0d",
                     ia,ib,ic,{c4,s},expected);
        end
    end
    $display("RESULT tb_cla4_top: tests=%0d errors=%0d %s",
             tests,errors,(errors==0) ? "PASS" : "FAIL");
    $finish;
end
endmodule
