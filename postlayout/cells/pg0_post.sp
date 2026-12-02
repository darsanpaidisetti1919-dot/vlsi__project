* pg0_post.sp : post-layout check of pg0, the DUT is its MAGIC extracted netlist (pg0_pex.sp, with parasitic C)
* bit 0 P/G: a b = 00 01 10 11 00; tb = not(a+b), p = a xor b, pb = not p
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/pg0_pex.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 1975p 0 2025p 1.8 3975p 1.8 4025p 0)
Vb b 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0)
Xdut a b tb p pb vdd 0 pg0_pex
Xltb tb ltb vdd inv wn=10 wp=20
Xlp p lp vdd inv wn=10 wp=20
Xlpb pb lpb vdd inv wn=10 wp=20
.tran 5p 5n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-pg0_post"
plot v(a)+6 v(b)+4 v(tb)+2 v(p)
.endc
.end
