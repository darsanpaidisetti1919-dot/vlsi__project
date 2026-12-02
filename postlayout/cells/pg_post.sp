* pg_post.sp : post-layout check of pg, the DUT is its MAGIC extracted netlist (pg_pex.sp, with parasitic C)
* a b = 00 01 10 11 00; gb = not(a.b), tb = not(a+b), p = a xor b, pb = not p
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/pg_pex.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 1975p 0 2025p 1.8 3975p 1.8 4025p 0)
Vb b 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0)
Xdut a b gb tb p pb vdd 0 pg_pex
Xlgb gb lgb vdd inv wn=10 wp=20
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
set curplottitle="P.Saidarsan-2025102047-postlayout-pg_post"
plot v(a)+8 v(b)+6 v(gb)+4 v(tb)+2 v(p)
.endc
.end
