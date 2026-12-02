* aoi22_post.sp : post-layout check of aoi22, the DUT is its MAGIC extracted netlist (aoi22_pex.sp, with parasitic C)
* a b c d count 0000 .. 1111, one every 1 ns; y = not(a.b + c.d)
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/aoi22_pex.sp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 7975p 0 8025p 1.8 15975p 1.8 16025p 0)
Vb b 0 PWL(0 0 3975p 0 4025p 1.8 7975p 1.8 8025p 0 11975p 0 12025p 1.8 15975p 1.8 16025p 0)
Vc c 0 PWL(0 0 1975p 0 2025p 1.8 3975p 1.8 4025p 0 5975p 0 6025p 1.8 7975p 1.8 8025p 0 9975p 0 10025p 1.8 11975p 1.8 12025p 0 13975p 0 14025p 1.8 15975p 1.8 16025p 0)
Vd d 0 PWL(0 0 975p 0 1025p 1.8 1975p 1.8 2025p 0 2975p 0 3025p 1.8 3975p 1.8 4025p 0 4975p 0 5025p 1.8 5975p 1.8 6025p 0 6975p 0 7025p 1.8 7975p 1.8 8025p 0 8975p 0 9025p 1.8 9975p 1.8 10025p 0 10975p 0 11025p 1.8 11975p 1.8 12025p 0 12975p 0 13025p 1.8 13975p 1.8 14025p 0 14975p 0 15025p 1.8 15975p 1.8 16025p 0)
Xdut vdd 0 a b d c y aoi22_pex
Xly y ly vdd inv wn=10 wp=20
.tran 5p 17n
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-postlayout-aoi22_post"
plot v(a)+8 v(b)+6 v(c)+4 v(d)+2 v(y)
.endc
.end
