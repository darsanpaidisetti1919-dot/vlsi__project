* dff_func.sp : functional test of the D flip-flop. Rising clock edges at 1, 3, ..., 15 ns.
* D changes while clk is high, while clk is low, and has one glitch in each clock phase.
* Expected Q after the edges: 0 1 0 0 1 1 0 1
.include ../lib/common.sp
.include ../lib/dff.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 0 1.5n 0 1.55n 1.8 4.5n 1.8 4.55n 0 5.3n 0 5.35n 1.8 5.7n 1.8 5.75n 0
+ 7.5n 0 7.55n 1.8 8.3n 1.8 8.35n 0 8.7n 0 8.75n 1.8 12.5n 1.8 12.55n 0 13.2n 0 13.25n 1.8)
Xdut d clk q vdd dff
Xload q ql vdd inv wn=10 wp=20
.tran 2p 17n 0 4p
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q3-DFF-functional"
plot v(clk)+4 v(d)+2 v(q)
.endc
.end
