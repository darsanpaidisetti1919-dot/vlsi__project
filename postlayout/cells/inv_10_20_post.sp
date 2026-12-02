* inv_10_20_post.sp : post-layout check of inv_10_20, the DUT is its MAGIC extracted netlist (inv_10_20_pex.sp, with parasitic C)
* a toggles every 1 ns, y should be the inverse
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/inv_10_20_pex.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0)
Xdut vdd 0 a y inv_10_20_pex
Xly y ly vdd inv wn=10 wp=20
.tran 5p 5n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-inv_10_20_post"
plot v(a)+2 v(y)
.endc
.end
