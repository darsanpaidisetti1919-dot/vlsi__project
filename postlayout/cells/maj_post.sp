* maj_post.sp : post-layout check of maj, the DUT is its MAGIC extracted netlist (maj_pex.sp, with parasitic C)
* a b c count 000 .. 111, one every 1 ns; y = not majority(a, b, c) (mirror carry gate)
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/maj_pex.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 3975p 0 4025p 1.8 7975p 1.8 8025p 0)
Vb b 0 PWL(0 0 1975p 0 2025p 1.8 3975p 1.8 4025p 0 5975p 0 6025p 1.8 7975p 1.8 8025p 0)
Vc c 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0 4975p 0 5025p 1.8 5975p 1.8 6025p 0 6975p 0 7025p 1.8 7975p 1.8 8025p 0)
Xdut vdd 0 b a c y maj_pex
Xly y ly vdd inv wn=10 wp=20
.tran 5p 9n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-maj_post"
plot v(a)+6 v(b)+4 v(c)+2 v(y)
.endc
.end
