* cgate.sp : carry-gating cell alone, cin1 = c4 AND (NOT mode) = INV(NAND2(c4, INV(mode)))
* c4 mode go through 00 10 11 01 00, one every 1.5 ns. Expected cin1: 0 1 0 0 0
* cin1 drives the carry input of the second CLA4, so it is loaded with the same 20/10 inverter here
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
.include ../lib/simd.sp
Vdd vdd 0 {SUPPLY}
Vc4 c4 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0)
Vmode mode 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0)
Xg c4 mode cin1 vdd cgate
Xl cin1 l1 vdd inv wn=10 wp=20
.tran 10p 7.5n
.meas tran tpd_r trig v(c4) val=0.9 rise=1 targ v(cin1) val=0.9 rise=1
.meas tran tpd_f trig v(mode) val=0.9 rise=1 targ v(cin1) val=0.9 fall=1
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-II.2-carry-gating-cell"
plot v(c4)+4 v(mode)+2 v(cin1)
.endc
.end
