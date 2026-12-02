* sum_func.sp : sum block s = p xor c (pb, cb from inverters)
* p c changes every 1.5 ns: 00 10 11 01 01 11 ...
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
.options interp
Vdd vdd 0 {SUPPLY}
Vp p 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 11975p 0 12025p 1.8)
Vc c 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0)
Xip p pb vdd inv wn=5 wp=10
Xic c cb vdd inv wn=5 wp=10
Xs pb cb p c s vdd sum
Xload0 s ld0 vdd inv wn=10 wp=20
.tran 10p 13500p
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q3-Sum-functional"
plot v(p)+4 v(c)+2 v(s)
.endc
.end
