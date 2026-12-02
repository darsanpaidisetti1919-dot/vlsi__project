* NGSPICE file created from carry4.ext - technology: scmos

.subckt oai21 vdd gnd c a b y a_33_44#
M1000 a_17_10# c gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.863p pd=7.74u as=0.729p ps=3.42u
M1001 y b a_33_44# vdd CMOSP w=1.8u l=0.18u
+  ad=2.187p pd=8.64u as=2.268p ps=6.12u
M1002 a_33_44# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=1.863p ps=6.12u
M1003 vdd c y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1004 a_17_10# b y Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1005 y a a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 y vdd 0.11fF
C1 y c 0.06fF
C2 a_17_10# a 0.06fF
C3 a_17_10# b 0.06fF
C4 y a 0.13fF
C5 y a_17_10# 0.09fF
C6 y b 0.12fF
C7 c vdd 0.06fF
C8 vdd a 0.06fF
C9 b vdd 0.06fF
C10 gnd a_17_10# 0.37fF
C11 a_17_10# Gnd 0.03fF
C12 gnd Gnd 0.08fF
C13 y Gnd 0.13fF
C14 c Gnd 0.23fF
C15 b Gnd 0.26fF
C16 a Gnd 0.26fF
C17 vdd Gnd 2.65fF
.ends

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 y a 0.07fF
C1 y vdd 0.02fF
C2 vdd a 0.06fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt aoi21 vdd gnd a b c y a_6_44#
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=1.0935p ps=5.94u
M1001 gnd c y Gnd CMOSN w=0.45u l=0.18u
+  ad=0p pd=0u as=0.9315p ps=4.32u
M1002 vdd c a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=3.726p ps=11.34u
M1003 a_6_44# b y vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=2.268p ps=6.12u
M1004 y a a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1005 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 b a_6_44# 0.06fF
C1 a vdd 0.06fF
C2 y c 0.05fF
C3 y a_6_44# 0.05fF
C4 a a_6_44# 0.06fF
C5 b vdd 0.06fF
C6 vdd c 0.06fF
C7 y vdd 0.05fF
C8 b y 0.13fF
C9 a_6_44# vdd 0.23fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
C16 a_6_44# Gnd 0.00fF
.ends

.subckt maj vdd gnd b a c y a_17_44# a_49_44#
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
C0 gnd b 0.64fF
C1 c vdd 0.06fF
C2 c a 0.00fF
C3 a_49_44# a 0.09fF
C4 vdd a_49_44# 0.10fF
C5 vdd a 0.13fF
C6 a_49_10# a 0.22fF
C7 gnd a 0.01fF
C8 gnd a_49_10# 0.02fF
C9 c y 0.05fF
C10 b a_17_10# 0.01fF
C11 y a 0.11fF
C12 vdd y 0.07fF
C13 b c 0.00fF
C14 b a_49_44# 0.09fF
C15 b a 0.06fF
C16 b vdd 0.13fF
C17 b a_49_10# 0.18fF
C18 a_17_10# a 0.01fF
C19 a_49_10# Gnd 0.10fF
C20 gnd Gnd 0.29fF
C21 y Gnd 0.08fF
C22 c Gnd 0.26fF
C23 a Gnd 0.34fF
C24 b Gnd 0.45fF
C25 vdd Gnd 3.97fF
C26 a_49_44# Gnd 0.00fF
.ends

.subckt nor2 vdd gnd a b y a_17_44#
M1000 y b gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.729p pd=5.04u as=0.567p ps=3.42u
M1001 y b a_17_44# vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=2.268p ps=6.12u
M1002 gnd a y Gnd CMOSN w=0.45u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 a_17_44# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=1.458p ps=5.22u
C0 a y 0.09fF
C1 y vdd 0.02fF
C2 b vdd 0.06fF
C3 a vdd 0.06fF
C4 y gnd 0.05fF
C5 b y 0.16fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
.ends

.subckt carry4_pex a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd
Xxo2 vdd gnd gb1 tb1 c1b c2 xo2/a_33_44# oai21
Xxi0 vdd gnd c0 c0b inv_5_10
Xxa3_2 vdd gnd t21 c1 g21 c3b xa3_2/a_6_44# aoi21
Xxi1 vdd gnd c1b c1 inv_5_10
Xxm_2 vdd gnd b0 a0 c0 c1b xm_2/a_17_44# xm_2/a_49_44# maj
Xxi2 vdd gnd c2 c2b inv_5_10
Xxi3 vdd gnd c3b c3 inv_5_10
Xxi4 vdd gnd c4b c4 inv_5_10
Xxa3 vdd gnd t21 c1 g21 c3b xa3/a_6_44# aoi21
Xxo2_2 vdd gnd gb1 tb1 c1b c2 xo2_2/a_33_44# oai21
Xxa4 vdd gnd t32 c2 g32 c4b xa4/a_6_44# aoi21
Xxt21 vdd gnd tb2 tb1 t21 xt21/a_17_44# nor2
Xxt32 vdd gnd tb3 tb2 t32 xt32/a_17_44# nor2
Xxg21 vdd gnd gb2 tb2 gb1 g21 xg21/a_33_44# oai21
Xxg32 vdd gnd gb3 tb3 gb2 g32 xg32/a_33_44# oai21
Xxm vdd gnd b0 a0 c0 c1b xm/a_17_44# xm/a_49_44# maj
Xxi3_2 vdd gnd c3b c3 inv_5_10
Xxi1_2 vdd gnd c1b c1 inv_5_10
C0 xm_2/a_17_44# b0 0.01fF
C1 c1 t21 0.14fF
C2 tb3 xt32/a_17_44# 0.01fF
C3 tb1 vdd 0.58fF
C4 c2 tb1 0.25fF
C5 g21 xa3_2/a_6_44# 0.01fF
C6 xg32/a_33_44# c2 0.01fF
C7 c0 vdd 1.90fF
C8 c2 xo2/a_33_44# 0.04fF
C9 xa3_2/a_6_44# c3b 0.07fF
C10 c2b c4b 0.01fF
C11 c1b b0 0.06fF
C12 tb2 tb1 0.11fF
C13 t21 xa3/a_6_44# 0.02fF
C14 tb2 xo2/a_33_44# 0.01fF
C15 c2 xa4/a_6_44# 0.26fF
C16 t32 c4b 0.06fF
C17 g32 xg32/a_33_44# 0.02fF
C18 g32 xa4/a_6_44# 0.01fF
C19 b0 vdd 0.16fF
C20 xt32/a_17_44# c2 0.01fF
C21 c0 xm/a_49_44# 0.01fF
C22 g21 t21 0.06fF
C23 c3b t21 0.08fF
C24 tb2 xt32/a_17_44# 0.01fF
C25 xg21/a_33_44# gb1 0.01fF
C26 t21 vdd 0.24fF
C27 xo2/a_33_44# tb1 0.01fF
C28 c4b vdd 0.19fF
C29 c4b c2 0.33fF
C30 c4b c4 0.01fF
C31 b0 xm/a_49_44# 0.02fF
C32 xm_2/a_17_44# a0 0.02fF
C33 c1b gb1 0.05fF
C34 g32 c4b 0.05fF
C35 xt21/a_17_44# tb2 0.01fF
C36 c1 xa3/a_6_44# 0.12fF
C37 g21 gb1 0.49fF
C38 c1b a0 0.21fF
C39 c0 b0 0.06fF
C40 c0 xm_2/a_49_44# 0.01fF
C41 gb1 vdd 1.05fF
C42 gb1 c2 0.30fF
C43 c1b c1 0.27fF
C44 t32 gb2 0.05fF
C45 tb3 gb2 0.06fF
C46 tb2 gb1 0.17fF
C47 a0 vdd 0.23fF
C48 b0 xm/a_17_44# 0.02fF
C49 t21 tb1 0.06fF
C50 c1 g21 0.25fF
C51 c1 c3b 0.39fF
C52 xa3_2/a_6_44# t21 0.01fF
C53 xt21/a_17_44# tb1 0.01fF
C54 c1 vdd 0.70fF
C55 c1b xo2_2/a_33_44# 0.01fF
C56 c2b c2 0.01fF
C57 c0 c0b 0.01fF
C58 xg21/a_33_44# g21 0.02fF
C59 g21 xa3/a_6_44# 0.01fF
C60 c4b xa4/a_6_44# 0.03fF
C61 c3b xa3/a_6_44# 0.07fF
C62 t32 vdd 1.51fF
C63 t32 c2 0.37fF
C64 g21 gb2 0.07fF
C65 tb3 vdd 0.13fF
C66 tb3 c2 0.09fF
C67 xg21/a_33_44# c2 0.01fF
C68 a0 xm/a_49_44# 0.02fF
C69 tb2 t32 0.12fF
C70 xo2_2/a_33_44# c2 0.03fF
C71 c3 c3b 0.18fF
C72 gb2 vdd 0.59fF
C73 gb1 tb1 0.14fF
C74 gb2 c2 0.11fF
C75 c1b g21 0.11fF
C76 g32 t32 0.21fF
C77 xg21/a_33_44# tb2 0.02fF
C78 tb3 g32 0.17fF
C79 c3 vdd 0.28fF
C80 c1b c3b 0.11fF
C81 tb2 xo2_2/a_33_44# 0.01fF
C82 tb2 gb2 0.06fF
C83 c1b vdd 1.62fF
C84 c1b c2 0.33fF
C85 g32 gb2 0.18fF
C86 c0 a0 0.19fF
C87 g21 c3b 0.41fF
C88 g21 vdd 2.66fF
C89 g21 c2 0.28fF
C90 c1b tb2 0.11fF
C91 c3b vdd 1.40fF
C92 tb2 g21 0.18fF
C93 c2 vdd 0.67fF
C94 xm/a_17_44# a0 0.01fF
C95 c1 xa3_2/a_6_44# 0.29fF
C96 b0 a0 0.20fF
C97 tb2 vdd 0.34fF
C98 tb2 c2 0.45fF
C99 tb3 xg32/a_33_44# 0.02fF
C100 g32 vdd 0.58fF
C101 g32 c2 0.12fF
C102 xo2_2/a_33_44# tb1 0.01fF
C103 t32 xa4/a_6_44# 0.07fF
C104 gb2 xg32/a_33_44# 0.01fF
C105 c1b tb1 0.30fF
C106 c1b xo2/a_33_44# 0.01fF
C107 c1b c0 0.23fF
C108 g21 tb1 0.16fF
C109 c0 0 0.31fF
C110 a0 0 0.59fF
C111 b0 0 0.45fF
C112 g32 0 0.61fF
C113 gb3 0 0.09fF
C114 gb2 0 0.49fF
C115 tb3 0 0.13fF
C116 gb1 0 0.39fF
C117 t32 0 0.35fF
C118 tb2 0 0.60fF
C119 c4b 0 0.29fF
C120 c3b 0 0.36fF
C121 g21 0 0.15fF
C122 c1 0 0.68fF
C123 t21 0 0.61fF
C124 gnd 0 0.32fF
C125 c4 0 0.09fF
C126 vdd 0 3.76fF
C127 c3 0 -0.51fF
C128 c2b 0 0.09fF
C129 c2 0 0.62fF
C130 c0b 0 0.09fF
C131 c1b 0 0.45fF
C132 tb1 0 0.88fF
.ends

