* post_tpd_c0.sp : I.9 handout transition on the extracted full circuit (cla4_reg_pex.sp), clock period 982 ps
* A = 1111, B = 0000; C0 = 0, then 1 (clocked in at 1.982 ns), then 0 again (clocked in at 2.964 ns)
* delay = 50 % of C0 at the adder input (Q of the C0 flip-flop, xdut.cr) to the last 50 % crossing of each output
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 441p 982p)
Va0 a0 0 1.8
Va1 a1 0 1.8
Va2 a2 0 1.8
Va3 a3 0 1.8
Vb0 b0 0 0
Vb1 b1 0 0
Vb2 b2 0 0
Vb3 b3 0 0
Vc0 c0 0 PWL(0 0 1466p 0 1516p 1.8 2448p 1.8 2498p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 4.3n 0 2p
* C0 0 -> 1: s0..s3 fall (tpHL), c4 rises (tpLH)
.meas tran tq_r when v(xdut.cr)=0.9 cross=1 from=1982p to=3064p
.meas tran tl_s0_r when v(xdut.s0)=0.9 cross=last from=1982p to=3064p
.meas tran tl_s1_r when v(xdut.s1)=0.9 cross=last from=1982p to=3064p
.meas tran tl_s2_r when v(xdut.s2)=0.9 cross=last from=1982p to=3064p
.meas tran tl_s3_r when v(xdut.s3)=0.9 cross=last from=1982p to=3064p
.meas tran tl_c4_r when v(xdut.c4)=0.9 cross=last from=1982p to=3064p
.meas tran tphl_s0 param='tl_s0_r-tq_r'
.meas tran tphl_s1 param='tl_s1_r-tq_r'
.meas tran tphl_s2 param='tl_s2_r-tq_r'
.meas tran tphl_s3 param='tl_s3_r-tq_r'
.meas tran tplh_c4 param='tl_c4_r-tq_r'
* C0 1 -> 0: s0..s3 rise (tpLH), c4 falls (tpHL)
.meas tran tq_f when v(xdut.cr)=0.9 cross=1 from=2964p to=4046p
.meas tran tl_s0_f when v(xdut.s0)=0.9 cross=last from=2964p to=4046p
.meas tran tl_s1_f when v(xdut.s1)=0.9 cross=last from=2964p to=4046p
.meas tran tl_s2_f when v(xdut.s2)=0.9 cross=last from=2964p to=4046p
.meas tran tl_s3_f when v(xdut.s3)=0.9 cross=last from=2964p to=4046p
.meas tran tl_c4_f when v(xdut.c4)=0.9 cross=last from=2964p to=4046p
.meas tran tplh_s0_2 param='tl_s0_f-tq_f'
.meas tran tplh_s1_2 param='tl_s1_f-tq_f'
.meas tran tplh_s2_2 param='tl_s2_f-tq_f'
.meas tran tplh_s3_2 param='tl_s3_f-tq_f'
.meas tran tphl_c4_2 param='tl_c4_f-tq_f'
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-I.9-postlayout-C0-transition"
plot v(clk)+6 v(xdut.cr)+4 v(xdut.s3)+2 v(xdut.c4) xlimit 1.9n 4.1n
.endc
.end
