* simd_tpd_post_m1.sp : post-layout delay of the SIMD adder in mode 1 (simd8_pex, two 4-bit adders, carry stopped by the gating cell)
* A = FF, B = 00, Cin 0 -> 1 at 1 ns (II.4a); then 07,0A,0 at 3 ns and FB,03,1 at 5 ns: the worst mode-1 transition (II.3)
* every output drives one 20/10 inverter
* mode 1: the carry must stop at the gate, so s7 stays 1 (F+0) and c8 stays 0; the slowest output is c4 of the low half
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/simd8_pex.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 1.8
Vb0 b0 0 PWL(0 0 4975p 0 5025p 1.8)
Va1 a1 0 1.8
Vb1 b1 0 PWL(0 0 2975p 0 3025p 1.8)
Va2 a2 0 PWL(0 1.8 4975p 1.8 5025p 0)
Vb2 b2 0 0
Va3 a3 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8)
Vb3 b3 0 PWL(0 0 2975p 0 3025p 1.8 4975p 1.8 5025p 0)
Va4 a4 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8)
Vb4 b4 0 0
Va5 a5 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8)
Vb5 b5 0 0
Va6 a6 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8)
Vb6 b6 0 0
Va7 a7 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8)
Vb7 b7 0 0
Vcin cin 0 PWL(0 0 975p 0 1025p 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin vdd s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd 0 simd8_pex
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
.tran 1p 7n 0 2p
.meas tran tpd_cin_c4 trig v(cin) val=0.9 rise=1 targ v(c4) val=0.9 cross=1
.meas tran t_s1 when v(s1)=0.9 cross=last from=5n to=6.9n
.meas tran t_s2 when v(s2)=0.9 cross=last from=5n to=6.9n
.meas tran t_s3 when v(s3)=0.9 cross=last from=5n to=6.9n
.meas tran t_c4 when v(c4)=0.9 cross=last from=5n to=6.9n
.meas tran t_s4 when v(s4)=0.9 cross=last from=5n to=6.9n
.meas tran t_s5 when v(s5)=0.9 cross=last from=5n to=6.9n
.meas tran t_s6 when v(s6)=0.9 cross=last from=5n to=6.9n
.meas tran t_s7 when v(s7)=0.9 cross=last from=5n to=6.9n
.meas tran tpd_worst param='max(max(max(t_s1,t_s2),max(t_s3,t_c4)),max(max(t_s4,t_s5),max(t_s6,t_s7)))-5n'
.meas tran s7_end find v(s7) at=2.5n
.meas tran c8_end find v(c8) at=2.5n
.meas tran s_end find v(s3) at=6.9n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-II.4-SIMD-postlayout-m1"
plot v(cin)+6 v(c4)+4 v(s3)+2 v(s7) xlimit 0.8n 7n
.endc
.end
