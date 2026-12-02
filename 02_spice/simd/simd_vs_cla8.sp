* simd_vs_cla8.sp : SIMD adder (mode 0) against the baseline 8-bit CLA (CLA0 c4 wired straight to CLA1)
* same inputs to both: A = FF, B = 00, Cin 1 -> 0 at 1 ns (worst mode-0 transition, carry ripples through both halves)
* delay = Cin 50 % -> last 50 % crossing of s7
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
.include ../lib/simd.sp
Vdd vdd 0 {SUPPLY}
Vmode mode 0 0
Va0 a0 0 1.8
Vb0 b0 0 0
Va1 a1 0 1.8
Vb1 b1 0 0
Va2 a2 0 1.8
Vb2 b2 0 0
Va3 a3 0 1.8
Vb3 b3 0 0
Va4 a4 0 1.8
Vb4 b4 0 0
Va5 a5 0 1.8
Vb5 b5 0 0
Va6 a6 0 1.8
Vb6 b6 0 0
Va7 a7 0 1.8
Vb7 b7 0 0
Vcin cin 0 PWL(0 1.8 975p 1.8 1025p 0)
Xs a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd simd8
Xb a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin bs0 bs1 bs2 bs3 bs4 bs5 bs6 bs7 bc4 bc8 vdd cla8
Xls0 s0 ls0 vdd inv wn=10 wp=20
Xls1 s1 ls1 vdd inv wn=10 wp=20
Xls2 s2 ls2 vdd inv wn=10 wp=20
Xls3 s3 ls3 vdd inv wn=10 wp=20
Xls4 s4 ls4 vdd inv wn=10 wp=20
Xls5 s5 ls5 vdd inv wn=10 wp=20
Xls6 s6 ls6 vdd inv wn=10 wp=20
Xls7 s7 ls7 vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
Xlc8 c8 lc8 vdd inv wn=10 wp=20
Xlbs0 bs0 lbs0 vdd inv wn=10 wp=20
Xlbs1 bs1 lbs1 vdd inv wn=10 wp=20
Xlbs2 bs2 lbs2 vdd inv wn=10 wp=20
Xlbs3 bs3 lbs3 vdd inv wn=10 wp=20
Xlbs4 bs4 lbs4 vdd inv wn=10 wp=20
Xlbs5 bs5 lbs5 vdd inv wn=10 wp=20
Xlbs6 bs6 lbs6 vdd inv wn=10 wp=20
Xlbs7 bs7 lbs7 vdd inv wn=10 wp=20
Xlbc4 bc4 lbc4 vdd inv wn=10 wp=20
Xlbc8 bc8 lbc8 vdd inv wn=10 wp=20
.tran 1p 2.5n 0 2p
.meas tran t_simd trig v(cin) val=0.9 fall=1 targ v(s7) val=0.9 cross=last
.meas tran t_cla8 trig v(cin) val=0.9 fall=1 targ v(bs7) val=0.9 cross=last
.meas tran penalty param='t_simd-t_cla8'
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-II.4-SIMD-vs-CLA8"
plot v(cin)+4 v(c4)+2 v(s7) v(bs7) xlimit 0.8n 2.5n
.endc
.end
