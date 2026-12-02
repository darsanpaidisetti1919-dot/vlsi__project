* cla4_func.sp : 4-bit CLA alone, outputs loaded with 20/10 inverters
* vectors (A, B, C0), one every 1.5 ns, and expected C4 S:
* 0+0+0=0 0  F+0+1=1 0  F+1+0=1 0  5+A+0=0 F  A+5+1=1 0  7+1+0=0 8  3+4+1=0 8  9+6+0=0 F  0+0+0=0 0
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
.options interp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 0 1475p 0 1525p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 11975p 1.8 12025p 0)
Va1 a1 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 5975p 0 6025p 1.8 10475p 1.8 10525p 0)
Va2 a2 0 PWL(0 0 1475p 0 1525p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0)
Va3 a3 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 5975p 0 6025p 1.8 7475p 1.8 7525p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0)
Vb0 b0 0 PWL(0 0 2975p 0 3025p 1.8 4475p 1.8 4525p 0 5975p 0 6025p 1.8 8975p 1.8 9025p 0)
Vb1 b1 0 PWL(0 0 4475p 0 4525p 1.8 5975p 1.8 6025p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0)
Vb2 b2 0 PWL(0 0 5975p 0 6025p 1.8 7475p 1.8 7525p 0 8975p 0 9025p 1.8 11975p 1.8 12025p 0)
Vb3 b3 0 PWL(0 0 4475p 0 4525p 1.8 5975p 1.8 6025p 0)
Vc0 c0 0 PWL(0 0 1475p 0 1525p 1.8 2975p 1.8 3025p 0 5975p 0 6025p 1.8 7475p 1.8 7525p 0 8975p 0 9025p 1.8 10475p 1.8 10525p 0)
Xa a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd cla4
Xl0 s0 l0 vdd inv wn=10 wp=20
Xl1 s1 l1 vdd inv wn=10 wp=20
Xl2 s2 l2 vdd inv wn=10 wp=20
Xl3 s3 l3 vdd inv wn=10 wp=20
Xl4 c4 l4 vdd inv wn=10 wp=20
.tran 10p 13.5n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q3-CLA4-functional"
plot v(c0)+10 v(s0)+8 v(s1)+6 v(s2)+4 v(s3)+2 v(c4)
.endc
.end
