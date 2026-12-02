* dff_post.sp : post-layout check of dff, the DUT is its MAGIC extracted netlist (dff_pex.sp, with parasitic C)
* same D and clock as the schematic deck 02_spice/dff/dff_func.sp (D also changes while clk is high); Q takes D at each rising edge
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/dff_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 0 1.5n 0 1.55n 1.8 4.5n 1.8 4.55n 0 5.3n 0 5.35n 1.8 5.7n 1.8 5.75n 0
+ 7.5n 0 7.55n 1.8 8.3n 1.8 8.35n 0 8.7n 0 8.75n 1.8 12.5n 1.8 12.55n 0 13.2n 0 13.25n 1.8)
Xdut d clk q vdd 0 dff_pex
Xlq q lq vdd inv wn=10 wp=20
.tran 2p 17n 0 4p
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-dff_post"
plot v(clk)+4 v(d)+2 v(q)
.endc
.end
