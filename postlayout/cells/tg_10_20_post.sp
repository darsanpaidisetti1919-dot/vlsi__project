* tg_10_20_post.sp : post-layout check of tg_10_20, the DUT is its MAGIC extracted netlist (tg_10_20_pex.sp, with parasitic C)
* transmission gate a -> b: on (cn=1, cp=0) for the first 4 ns, b follows a; then off, b holds
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/tg_10_20_pex.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0 4975p 0 5025p 1.8 5975p 1.8 6025p 0 6975p 0 7025p 1.8)
Vcn cn 0 PWL(0 1.8 3975p 1.8 4025p 0)
Vcp cp 0 PWL(0 0 3975p 0 4025p 1.8)
Xdut vdd 0 a b cn cp tg_10_20_pex
Xlb b lb vdd inv wn=10 wp=20
.tran 5p 8n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-tg_10_20_post"
plot v(cn)+4 v(a)+2 v(b)
.endc
.end
