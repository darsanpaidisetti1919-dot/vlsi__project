* sum_post.sp : post-layout check of sum, the DUT is its MAGIC extracted netlist (sum_pex.sp, with parasitic C)
* sum cell: p c = 00 01 10 11 00 (pb, cb are their inverses); s = p xor c
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/sum_pex.sp
Vdd vdd 0 {SUPPLY}
Vp p 0 PWL(0 0 1975p 0 2025p 1.8 3975p 1.8 4025p 0)
Vc c 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0)
Vpb pb 0 PWL(0 1.8 1975p 1.8 2025p 0 3975p 0 4025p 1.8)
Vcb cb 0 PWL(0 1.8 975p 1.8 1025p 0 1975p 0 2025p 1.8 2975p 1.8 3025p 0 3975p 0 4025p 1.8)
Xdut pb cb p c s vdd 0 sum_pex
Xls s ls vdd inv wn=10 wp=20
.tran 5p 5n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-sum_post"
plot v(p)+4 v(c)+2 v(s)
.endc
.end
