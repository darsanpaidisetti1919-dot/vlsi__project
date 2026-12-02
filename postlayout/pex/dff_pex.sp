* NGSPICE file created from dff.ext - technology: scmos

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 a y 0.07fF
C1 vdd a 0.06fF
C2 vdd y 0.02fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 a y 0.07fF
C1 vdd a 0.06fF
C2 vdd y 0.02fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt tg_10_20 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
M1001 b cp a vdd CMOSP w=1.8u l=0.18u
+  ad=1.296p pd=5.04u as=1.296p ps=5.04u
C0 vdd b 0.02fF
C1 gnd b 0.07fF
C2 vdd cp 0.20fF
C3 cp b 0.11fF
C4 vdd a 0.02fF
C5 cn a 0.11fF
C6 gnd a 0.07fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.14fF
C10 a Gnd 0.14fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt tg_5_10 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.45u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 b cp a vdd CMOSP w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
C0 vdd cp 0.20fF
C1 cn a 0.11fF
C2 gnd b 0.07fF
C3 b vdd 0.02fF
C4 gnd a 0.07fF
C5 vdd a 0.02fF
C6 b cp 0.11fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt dff_pex d clk q vdd gnd
Xxck1_2 vdd gnd clk cb inv_10_20
Xxi1 vdd gnd m1 m2 inv_10_20
Xxi2 vdd gnd m2 m1f inv_5_10
Xxi3 vdd gnd s1 q inv_10_20
Xxi4 vdd gnd q s1f inv_5_10
Xxck1 vdd gnd clk cb inv_10_20
Xxck2 vdd gnd cb ci inv_10_20
Xxt3_2 vdd gnd m2 s1 ci cb tg_10_20
Xxi3_2 vdd gnd s1 q inv_10_20
Xxt1 vdd gnd d m1 cb ci tg_10_20
Xxt2 vdd gnd m1f m1 ci cb tg_5_10
Xxt3 vdd gnd m2 s1 ci cb tg_10_20
Xxt4 vdd gnd s1f s1 cb ci tg_5_10
Xxi1_2 vdd gnd m1 m2 inv_10_20
C0 m2 cb 0.29fF
C1 s1 q 0.24fF
C2 m2 m1f 0.20fF
C3 m2 vdd 1.69fF
C4 m1f cb 0.11fF
C5 q s1f 0.14fF
C6 cb vdd 2.04fF
C7 m2 ci 0.35fF
C8 ci cb 0.89fF
C9 m2 s1 0.05fF
C10 s1 cb 0.33fF
C11 m1f vdd 0.85fF
C12 d cb 0.01fF
C13 m1f ci 0.13fF
C14 m2 m1 0.32fF
C15 ci vdd 1.18fF
C16 cb s1f 0.02fF
C17 cb m1 0.52fF
C18 s1 vdd 2.67fF
C19 ci s1 0.21fF
C20 cb clk 0.24fF
C21 vdd s1f 0.48fF
C22 m1f m1 0.21fF
C23 ci d 0.01fF
C24 vdd m1 1.97fF
C25 ci s1f 0.11fF
C26 ci m1 0.26fF
C27 s1 s1f 0.16fF
C28 vdd clk 0.15fF
C29 q vdd 0.31fF
C30 m1 0 0.56fF
C31 d 0 0.09fF
C32 ci 0 0.20fF
C33 s1 0 0.53fF
C34 gnd 0 0.32fF
C35 clk 0 0.57fF
C36 vdd 0 2.07fF
C37 s1f 0 -0.51fF
C38 q 0 0.48fF
C39 m1f 0 0.34fF
C40 m2 0 -3.15fF
C41 cb 0 0.86fF
.ends

