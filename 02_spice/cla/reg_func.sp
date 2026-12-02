* reg_func.sp : CLA4 with input and output flip-flops (cla4_reg), clock period 752 ps
* handout vector then random vectors. Vectors (A, B, C0):
* F00 F01 F00 F01 861 6A1 A00 EE1 3E1 5F0 670 111 E90 001 7A1 1A1 6A1 4B0 DF1 1B0
.include ../lib/common.sp
.include ../lib/dff.sp
.include ../lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 326p 752p)
Va0 a0 0 PWL(0 1.8 3607p 1.8 3657p 0 6615p 0 6665p 1.8 8119p 1.8 8169p 0 8871p 0 8921p 1.8 9623p 1.8 9673p 0 11127p 0 11177p 1.8 12631p 1.8 12681p 0 14135p 0 14185p 1.8)
Va1 a1 0 PWL(0 1.8 3607p 1.8 3657p 0 4359p 0 4409p 1.8 7367p 1.8 7417p 0 8119p 0 8169p 1.8 8871p 1.8 8921p 0 9623p 0 9673p 1.8 10375p 1.8 10425p 0 11127p 0 11177p 1.8 11879p 1.8 11929p 0 12631p 0 12681p 1.8 13383p 1.8 13433p 0)
Va2 a2 0 PWL(0 1.8 3607p 1.8 3657p 0 4359p 0 4409p 1.8 5111p 1.8 5161p 0 5863p 0 5913p 1.8 6615p 1.8 6665p 0 7367p 0 7417p 1.8 8871p 1.8 8921p 0 9623p 0 9673p 1.8 10375p 1.8 10425p 0 11127p 0 11177p 1.8 11879p 1.8 11929p 0 12631p 0 12681p 1.8 14887p 1.8 14937p 0)
Va3 a3 0 PWL(0 1.8 4359p 1.8 4409p 0 5111p 0 5161p 1.8 6615p 1.8 6665p 0 9623p 0 9673p 1.8 10375p 1.8 10425p 0 14135p 0 14185p 1.8 14887p 1.8 14937p 0)
Vb0 b0 0 PWL(0 0 7367p 0 7417p 1.8 10375p 1.8 10425p 0 13383p 0 13433p 1.8)
Vb1 b1 0 PWL(0 0 3607p 0 3657p 1.8 5111p 1.8 5161p 0 5863p 0 5913p 1.8 8871p 1.8 8921p 0 11127p 0 11177p 1.8)
Vb2 b2 0 PWL(0 0 3607p 0 3657p 1.8 4359p 1.8 4409p 0 5863p 0 5913p 1.8 8871p 1.8 8921p 0 14135p 0 14185p 1.8 14887p 1.8 14937p 0)
Vb3 b3 0 PWL(0 0 4359p 0 4409p 1.8 5111p 1.8 5161p 0 5863p 0 5913p 1.8 8119p 1.8 8169p 0 9623p 0 9673p 1.8 10375p 1.8 10425p 0 11127p 0 11177p 1.8)
Vc0 c0 0 PWL(0 0 1351p 0 1401p 1.8 2103p 1.8 2153p 0 2855p 0 2905p 1.8 5111p 1.8 5161p 0 5863p 0 5913p 1.8 7367p 1.8 7417p 0 8871p 0 8921p 1.8 9623p 1.8 9673p 0 10375p 0 10425p 1.8 13383p 1.8 13433p 0 14135p 0 14185p 1.8 14887p 1.8 14937p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 16792p 0 2p
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q6-CLA4-registered-functional"
plot v(clk)+6 v(c0)+4 v(qs3)+2 v(qc4) xlimit 0.5n 5.5n
.endc
.end
