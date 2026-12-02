`timescale 1ns/1ps
module tb_simd8_top;
reg clk;
reg [7:0] a,b;
reg cin,simd_mode;
wire [7:0] s;
wire c4,c8;
reg [7:0] exp_s;
reg exp_c4,exp_c8;
integer lo,hi,total;
integer im,ia,ib,ic;
integer errors;
integer tests;
simd8_top dut (.clk(clk),.a(a),.b(b),.cin(cin),.simd_mode(simd_mode),
               .s(s),.c4(c4),.c8(c8));
initial clk=0;
always #5 clk=~clk;
initial begin
    errors=0;
    tests=0;
    a=0; b=0; cin=0; simd_mode=0;
    exp_s=0; exp_c4=0; exp_c8=0;
    #200;
    for (ia=0; ia < 256; ia=ia + 1)
    for (ib=0; ib < 256; ib=ib + 1)
    for (im=0; im < 2; im=im + 1)
    for (ic=0; ic < 2; ic=ic + 1) begin
        // waveform only for the last cases (a=FF, b=FC..FF, both modes)
        if (ia==255 && ib==252 && im==0 && ic==0) begin
            $dumpfile("simd8_top.vcd");
            $dumpvars(1,tb_simd8_top);
        end
        @(negedge clk);
        a=ia; b=ib; cin=ic; simd_mode=im;
        @(posedge clk);
        @(posedge clk);
        #1;
        lo=(ia % 16) + (ib % 16) + ic;
        if (im==0) begin
            total=ia + ib + ic;
            exp_s=total % 256;
            exp_c4=lo / 16;
            exp_c8=total / 256;
        end else begin
            hi=(ia / 16) + (ib / 16);
            exp_s=(hi % 16) * 16 + (lo % 16);
            exp_c4=lo / 16;
            exp_c8=hi / 16;
        end
        tests=tests + 1;
        if (s!=exp_s || c4!=exp_c4 || c8!=exp_c8) begin
            errors=errors + 1;
            $display("WRONG: mode=%0d a=%0d b=%0d cin=%0d -> got s=%0d c4=%0d c8=%0d, expected s=%0d c4=%0d c8=%0d",
                     im,ia,ib,ic,s,c4,c8,exp_s,exp_c4,exp_c8);
        end
    end
    $display("RESULT tb_simd8_top: tests=%0d errors=%0d %s",
             tests,errors,(errors==0) ? "PASS" : "FAIL");
    $finish;
end
endmodule
