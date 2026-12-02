* nand2_post.sp : post-layout check of nand2, the DUT is its MAGIC extracted netlist (nand2_pex.sp, with parasitic C)
* a b = 00 01 10 11 00, one every 1 ns; y = not(a.b)
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/nand2_pex.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 1975p 0 2025p 1.8 3975p 1.8 4025p 0)
Vb b 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0)
Xdut vdd 0 a b y nand2_pex
Xly y ly vdd inv wn=10 wp=20
.tran 5p 5n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-nand2_post"
plot v(a)+4 v(b)+2 v(y)
.endc
.end
