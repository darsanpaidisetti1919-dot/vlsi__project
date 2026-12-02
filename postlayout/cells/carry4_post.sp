* carry4_post.sp : post-layout check of carry4, the DUT is its MAGIC extracted netlist (carry4_pex.sp, with parasitic C)
* vectors (A, B, C0), one every 1.5 ns:
* 0,0,0  F,0,1 (carry runs through all bits)  F,0,0  1,1,0  7,1,0  8,8,0  F,1,0  0,0,0
* expected c1 c2 c3 c4: 0000 1111 0000 1000 1110 0001 1111 0000
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/carry4_pex.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 0 1475p 0 1525p 1.8 7475p 1.8 7525p 0 8975p 0 9025p 1.8 10475p 1.8 10525p 0)
Vb0 b0 0 PWL(0 0 4475p 0 4525p 1.8 7475p 1.8 7525p 0 8975p 0 9025p 1.8 10475p 1.8 10525p 0)
Vc0 c0 0 PWL(0 0 1475p 0 1525p 1.8 2975p 1.8 3025p 0)
Vgb1 gb1 0 1.8
Vtb1 tb1 0 PWL(0 1.8 1475p 1.8 1525p 0 4475p 0 4525p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8)
Vgb2 gb2 0 1.8
Vtb2 tb2 0 PWL(0 1.8 1475p 1.8 1525p 0 4475p 0 4525p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8)
Vgb3 gb3 0 PWL(0 1.8 7475p 1.8 7525p 0 8975p 0 9025p 1.8)
Vtb3 tb3 0 PWL(0 1.8 1475p 1.8 1525p 0 4475p 0 4525p 1.8 7475p 1.8 7525p 0 10475p 0 10525p 1.8)
Xdut a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd 0 carry4_pex
Xlc1 c1 lc1 vdd inv wn=10 wp=20
Xlc2 c2 lc2 vdd inv wn=10 wp=20
Xlc3 c3 lc3 vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
.tran 10p 12n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-carry4_post"
plot v(c0)+8 v(c1)+6 v(c2)+4 v(c3)+2 v(c4)
.endc
.end
