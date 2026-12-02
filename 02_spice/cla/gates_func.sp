* gates_func.sp : truth tables of all gate types used in the adder (inv, nand2, nor2, aoi21, oai21, aoi22, maj)
* a b c d count through all 16 combinations, one every 1.5 ns. Each output drives a 20/10 inverter.
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
.options interp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 1475p 0 1525p 1.8 2975p 1.8 3025p 0 4475p 0 4525p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0 13475p 0 13525p 1.8 14975p 1.8 15025p 0 16475p 0 16525p 1.8 17975p 1.8 18025p 0 19475p 0 19525p 1.8 20975p 1.8 21025p 0 22475p 0 22525p 1.8)
Vb b 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0 8975p 0 9025p 1.8 11975p 1.8 12025p 0 14975p 0 15025p 1.8 17975p 1.8 18025p 0 20975p 0 21025p 1.8)
Vc c 0 PWL(0 0 5975p 0 6025p 1.8 11975p 1.8 12025p 0 17975p 0 18025p 1.8)
Vd d 0 PWL(0 0 11975p 0 12025p 1.8)
Xinv a y_inv vdd inv wn=5 wp=10
Xnand a b y_nand2 vdd nand2
Xnor a b y_nor2 vdd nor2
Xaoi21 a b c y_aoi21 vdd aoi21
Xoai21 a b c y_oai21 vdd oai21
Xaoi22 a b c d y_aoi22 vdd aoi22
Xmaj a b c y_maj vdd maj
Xload0 y_inv ld0 vdd inv wn=10 wp=20
Xload1 y_nand2 ld1 vdd inv wn=10 wp=20
Xload2 y_nor2 ld2 vdd inv wn=10 wp=20
Xload3 y_aoi21 ld3 vdd inv wn=10 wp=20
Xload4 y_oai21 ld4 vdd inv wn=10 wp=20
Xload5 y_aoi22 ld5 vdd inv wn=10 wp=20
Xload6 y_maj ld6 vdd inv wn=10 wp=20
.tran 10p 24000p
.control
run
set color0=white
set color1=black
set color7=orange
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q3-gates-functional"
plot v(a)+8 v(b)+6 v(y_inv)+4 v(y_nand2)+2 v(y_nor2)
plot v(a)+10 v(b)+8 v(c)+6 v(y_aoi21)+4 v(y_oai21)+2 v(y_maj)
plot v(a)+8 v(b)+6 v(c)+4 v(d)+2 v(y_aoi22)
.endc
.end
