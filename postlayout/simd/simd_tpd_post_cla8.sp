* simd_tpd_post_cla8.sp : post-layout delay of the baseline 8-bit CLA (cla8_pex: CLA0 c4 wired straight to CLA1)
* A = FF, B = 00, Cin 0 -> 1 at 1 ns (II.4a), then Cin 1 -> 0 at 3 ns: FF,00,1 -> FF,00,0 is the worst transition (II.3)
* every output drives one 20/10 inverter
* delay = Cin 50 % -> last 50 % crossing of s7 (the carry runs through both halves)
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/cla8_pex.sp
Vdd vdd 0 {SUPPLY}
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
Vcin cin 0 PWL(0 0 975p 0 1025p 1.8 2975p 1.8 3025p 0)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd 0 cla8_pex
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
.tran 1p 5n 0 2p
.meas tran t_s7_up when v(s7)=0.9 cross=last from=1n to=2.9n
.meas tran tpd_II4a param='t_s7_up-1n'
.meas tran t_s7 when v(s7)=0.9 cross=last from=3n to=4.9n
.meas tran t_c8 when v(c8)=0.9 cross=last from=3n to=4.9n
.meas tran t_c4 when v(c4)=0.9 cross=last from=3n to=4.9n
.meas tran tpd_worst param='max(max(t_s7,t_c8),t_c4)-3n'
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-II.4-SIMD-postlayout-cla8"
plot v(cin)+6 v(c4)+4 v(s7)+2 v(c8) xlimit 0.8n 5n
.endc
.end
