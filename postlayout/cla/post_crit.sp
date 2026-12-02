* post_crit.sp : post-layout critical path of cla4_reg (extracted layout), clock period 982 ps (fmax = 1018 MHz)
* worst post-layout transition found in the screening: (A, B, C0) = 7,A,0 -> B,3,1  (sum 11 -> 0F)
* new vector is clocked into the input flip-flops at 1.982 ns, the sum is caught at 2.964 ns
* tpd = last change of the adder outputs (s1, s2, s3, c4) - first change of the input flip-flops
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 441p 982p)
Va0 a0 0 1.8
Va1 a1 0 1.8
Va2 a2 0 PWL(0 1.8 1466p 1.8 1516p 0 2448p 0 2498p 1.8)
Va3 a3 0 PWL(0 0 1466p 0 1516p 1.8 2448p 1.8 2498p 0)
Vb0 b0 0 PWL(0 0 1466p 0 1516p 1.8 2448p 1.8 2498p 0)
Vb1 b1 0 1.8
Vb2 b2 0 0
Vb3 b3 0 PWL(0 1.8 1466p 1.8 1516p 0 2448p 0 2498p 1.8)
Vc0 c0 0 PWL(0 0 1466p 0 1516p 1.8 2448p 1.8 2498p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 4.2n 0 2p
.meas tran tq_ar2 when v(xdut.ar2)=0.9 cross=1 from=1982p to=3064p
.meas tran tq_ar3 when v(xdut.ar3)=0.9 cross=1 from=1982p to=3064p
.meas tran tq_br0 when v(xdut.br0)=0.9 cross=1 from=1982p to=3064p
.meas tran tq_br3 when v(xdut.br3)=0.9 cross=1 from=1982p to=3064p
.meas tran tq_cr when v(xdut.cr)=0.9 cross=1 from=1982p to=3064p
.meas tran tl_s1 when v(xdut.s1)=0.9 cross=last from=1982p to=3064p
.meas tran tl_s2 when v(xdut.s2)=0.9 cross=last from=1982p to=3064p
.meas tran tl_s3 when v(xdut.s3)=0.9 cross=last from=1982p to=3064p
.meas tran tl_c4 when v(xdut.c4)=0.9 cross=last from=1982p to=3064p
.meas tran tq_first param='min(min(min(tq_ar2,tq_ar3),min(tq_br0,tq_br3)),tq_cr)'
.meas tran tl_last param='max(max(tl_s1,tl_s2),max(tl_s3,tl_c4))'
.meas tran tcq param='tq_first-1.982n'
.meas tran tpd param='tl_last-tq_first'
.meas tran qs2_new find v(qs2) at=3.9n
.meas tran qs3_new find v(qs3) at=3.9n
.meas tran qc4_new find v(qc4) at=3.9n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-I-postlayout-critical-path"
plot v(clk)+6 v(xdut.cr)+4 v(xdut.s3)+2 v(xdut.c4) xlimit 1.9n 3.2n
.endc
.end
