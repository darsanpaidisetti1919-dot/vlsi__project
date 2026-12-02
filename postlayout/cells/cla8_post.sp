* cla8_post.sp : post-layout check of cla8, the DUT is its MAGIC extracted netlist (cla8_pex.sp, with parasitic C)
* vectors (A, B, Cin), one every 1.5 ns, and expected C8 S:
* 00+00+0=0 00  FF+00+1=1 00  FF+00+0=0 FF  0F+01+0=0 10  0F+00+0=0 0F  88+88+0=1 10  00+00+0=0 00
* baseline 8-bit CLA: same vectors as simd8 mode 0, results must be the same
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/cla8_pex.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 0 1475p 0 1525p 1.8 7475p 1.8 7525p 0)
Va1 a1 0 PWL(0 0 1475p 0 1525p 1.8 7475p 1.8 7525p 0)
Va2 a2 0 PWL(0 0 1475p 0 1525p 1.8 7475p 1.8 7525p 0)
Va3 a3 0 PWL(0 0 1475p 0 1525p 1.8 8975p 1.8 9025p 0)
Va4 a4 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0)
Va5 a5 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0)
Va6 a6 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0)
Va7 a7 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0)
Vb0 b0 0 PWL(0 0 4475p 0 4525p 1.8 5975p 1.8 6025p 0)
Vb1 b1 0 0
Vb2 b2 0 0
Vb3 b3 0 PWL(0 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0)
Vb4 b4 0 0
Vb5 b5 0 0
Vb6 b6 0 0
Vb7 b7 0 PWL(0 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0)
Vcin cin 0 PWL(0 0 1475p 0 1525p 1.8 2975p 1.8 3025p 0)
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
.tran 10p 10.5n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-cla8_post"
plot v(cin)+8 v(c4)+6 v(s4)+4 v(s7)+2 v(c8)
.endc
.end
