* pg_func.sp : P/G block of the CLA (pg for bits 1-3, pg0 for bit 0)
* gb = not(a.b), tb = not(a+b), p = a xor b, pb = not p
* a b changes every 1.5 ns: 00 10 10 01 01 11 11 00 ...
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 11975p 0 12025p 1.8)
Vb b 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0)
Xpg a b gb tb p pb vdd pg
Xpg0 a b tb0 p0 pb0 vdd pg0
* each output loaded with an inverter
Xl1 gb l1 vdd inv wn=10 wp=20
Xl2 tb l2 vdd inv wn=10 wp=20
Xl3 p l3 vdd inv wn=10 wp=20
Xl4 pb l4 vdd inv wn=10 wp=20
Xl5 p0 l5 vdd inv wn=10 wp=20
.tran 10p 13.5n
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q3-PG-functional"
plot v(a)+8 v(b)+6 v(gb)+4 v(tb)+2 v(p)
.endc
.end
