* NGSPICE file created from maj.ext - technology: scmos

.subckt maj_pex vdd gnd b a c y
M1000 a_17_10# b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=1.863p ps=7.74u
M1001 a_49_44# c y vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=2.268p ps=6.12u
M1002 a_49_10# b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.863p pd=7.74u as=0p ps=0u
M1003 y a a_17_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=2.268p ps=6.12u
M1004 gnd a a_49_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1005 a_17_44# b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=3.726p ps=11.34u
M1006 a_49_10# c y Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1007 a_49_44# b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1008 y a a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1009 vdd a a_49_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 a a_49_44# 0.09fF
C1 b a 0.06fF
C2 a_49_10# a 0.22fF
C3 a gnd 0.01fF
C4 a a_17_10# 0.01fF
C5 c a 0.00fF
C6 vdd a_49_44# 0.10fF
C7 vdd b 0.13fF
C8 c y 0.05fF
C9 vdd c 0.06fF
C10 a y 0.11fF
C11 b a_49_44# 0.09fF
C12 vdd a 0.13fF
C13 a_49_10# b 0.18fF
C14 b gnd 0.64fF
C15 a_49_10# gnd 0.02fF
C16 b a_17_10# 0.01fF
C17 vdd y 0.07fF
C18 c b 0.00fF
C19 a_49_10# Gnd 0.10fF
C20 a_49_44# Gnd 0.00fF
C21 gnd Gnd 0.29fF
C22 y Gnd 0.08fF
C23 c Gnd 0.26fF
C24 a Gnd 0.34fF
C25 b Gnd 0.45fF
C26 vdd Gnd 3.97fF
.ends

