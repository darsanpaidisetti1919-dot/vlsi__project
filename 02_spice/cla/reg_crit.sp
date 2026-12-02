* reg_crit.sp : critical path of the registered CLA4, clock period 752 ps
* worst transition found in the screening: (A, B, C0) = 7,A,0 -> B,3,1
* the new vector is clocked into the input flip-flops at the 1.752 ns edge, the sum is caught at 2.504 ns
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 326p 752p)
Va0 a0 0 1.8
Va1 a1 0 1.8
Va2 a2 0 PWL(0 1.8 1351p 1.8 1401p 0 2103p 0 2153p 1.8)
Va3 a3 0 PWL(0 0 1351p 0 1401p 1.8 2103p 1.8 2153p 0)
Vb0 b0 0 PWL(0 0 1351p 0 1401p 1.8 2103p 1.8 2153p 0)
Vb1 b1 0 1.8
Vb2 b2 0 0
Vb3 b3 0 PWL(0 1.8 1351p 1.8 1401p 0 2103p 0 2153p 1.8)
Vc0 c0 0 PWL(0 0 1351p 0 1401p 1.8 2103p 1.8 2153p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 3.4n 0 2p
* clock edge -> input flip-flop output (ar2), and ar2 -> s3 at the adder output (tpd of the adder)
.meas tran tcq_in trig v(clk) val=0.9 rise=2 targ v(xdut.ar2) val=0.9 cross=1 td=1.7n
.meas tran tpd trig v(xdut.ar2) val=0.9 cross=1 td=1.7n targ v(xdut.s3) val=0.9 rise=1 td=1.9n
.meas tran qs3_new find v(qs3) at=3.2n
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q6-CLA4-critical-path"
plot v(clk)+6 v(xdut.ar2)+4 v(xdut.xadd.c3)+2 v(xdut.s3) xlimit 1.6n 2.7n
.endc
.end
