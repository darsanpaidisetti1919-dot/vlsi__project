* cgate_post.sp : post-layout check of cgate, the DUT is its MAGIC extracted netlist (cgate_pex.sp, with parasitic C)
* carry-gating cell: c4 mode = 00 10 11 01 00, one every 1.5 ns; cin1 = c4 and not(mode): 0 1 0 0 0
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/cgate_pex.sp
Vdd vdd 0 {SUPPLY}
Vc4 c4 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0)
Vmode mode 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0)
Xdut c4 mode cin1 vdd 0 cgate_pex
Xlcin1 cin1 lcin1 vdd inv wn=10 wp=20
.tran 10p 7.5n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-cgate_post"
plot v(c4)+4 v(mode)+2 v(cin1)
.endc
.end
