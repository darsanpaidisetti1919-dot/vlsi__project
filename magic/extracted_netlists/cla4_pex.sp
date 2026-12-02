* NGSPICE file created from cla4.ext - technology: scmos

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
C0 a vdd 0.06fF
C1 b y 0.13fF
C2 a_6_44# a 0.06fF
C3 y vdd 0.05fF
C4 a_6_44# y 0.05fF
C5 c y 0.05fF
C6 b vdd 0.06fF
C7 a_6_44# b 0.06fF
C8 a_6_44# vdd 0.23fF
C9 c vdd 0.06fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
C16 a_6_44# Gnd 0.00fF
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
C0 b y 0.16fF
C1 vdd b 0.06fF
C2 vdd y 0.02fF
C3 a y 0.09fF
C4 vdd a 0.06fF
C5 y gnd 0.05fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
.ends

.subckt pg0 a b tb p pb vdd gnd xt/a_17_44# xp/a_6_44#
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 p xp/a_6_44# 0.02fF
C1 tb vdd 0.92fF
C2 a b 0.12fF
C3 p pb 0.01fF
C4 b xp/a_6_44# 0.25fF
C5 p b 0.12fF
C6 a vdd 0.14fF
C7 b xt/a_17_44# 0.01fF
C8 tb a 0.06fF
C9 tb xp/a_6_44# 0.01fF
C10 p vdd 0.18fF
C11 tb p 0.10fF
C12 b vdd 0.11fF
C13 a xp/a_6_44# 0.01fF
C14 tb b 0.22fF
C15 p a 0.01fF
C16 a xt/a_17_44# 0.02fF
C17 gnd Gnd 0.31fF
C18 tb Gnd 0.61fF
C19 b Gnd 0.60fF
C20 a Gnd 0.61fF
C21 vdd Gnd 0.57fF
C22 pb Gnd 0.09fF
C23 p Gnd 0.12fF
.ends

.subckt nand2 vdd gnd a b y
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.729p ps=3.42u
M1001 y b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=1.458p pd=6.84u as=1.134p ps=4.32u
M1002 vdd a y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0p ps=0u
C0 a y 0.06fF
C1 a vdd 0.06fF
C2 vdd y 0.09fF
C3 y b 0.13fF
C4 vdd b 0.06fF
C5 gnd Gnd 0.06fF
C6 y Gnd 0.14fF
C7 b Gnd 0.26fF
C8 a Gnd 0.23fF
C9 vdd Gnd 1.99fF
.ends

.subckt pg a b gb tb p pb vdd gnd xp/a_6_44#
Xxt_2 vdd gnd a b tb xt_2/a_17_44# nor2
Xxg_2 vdd gnd a b gb nand2
Xxg vdd gnd a b gb nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 b tb 0.44fF
C1 tb p 0.10fF
C2 b xt/a_17_44# 0.02fF
C3 tb xp/a_6_44# 0.01fF
C4 a b 0.53fF
C5 a p 0.01fF
C6 gb vdd 1.04fF
C7 a xp/a_6_44# 0.01fF
C8 b p 0.12fF
C9 tb vdd 1.54fF
C10 pb p 0.01fF
C11 a gb 0.26fF
C12 a xt_2/a_17_44# 0.02fF
C13 b xp/a_6_44# 0.21fF
C14 xp/a_6_44# p 0.02fF
C15 a vdd 0.46fF
C16 a tb 0.12fF
C17 b gb 0.47fF
C18 b xt_2/a_17_44# 0.02fF
C19 a xt/a_17_44# 0.02fF
C20 b vdd 0.72fF
C21 vdd p 0.19fF
C22 tb Gnd 0.52fF
C23 p Gnd 0.41fF
C24 pb Gnd 0.09fF
C25 gnd Gnd 0.33fF
C26 gb Gnd 0.28fF
C27 b Gnd 0.68fF
C28 a Gnd 0.68fF
C29 vdd Gnd 1.14fF
.ends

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
C0 vdd c 0.06fF
C1 b y 0.12fF
C2 vdd a 0.06fF
C3 a_17_10# a 0.06fF
C4 vdd y 0.11fF
C5 c y 0.06fF
C6 b vdd 0.06fF
C7 y a 0.13fF
C8 a_17_10# gnd 0.37fF
C9 a_17_10# y 0.09fF
C10 a_17_10# b 0.06fF
C11 gnd Gnd 0.08fF
C12 y Gnd 0.13fF
C13 c Gnd 0.23fF
C14 b Gnd 0.26fF
C15 a Gnd 0.26fF
C16 vdd Gnd 2.65fF
C17 a_17_10# Gnd 0.03fF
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
C0 gnd a 0.01fF
C1 a_49_44# vdd 0.10fF
C2 a_17_10# b 0.01fF
C3 a_17_10# a 0.01fF
C4 a_49_10# gnd 0.02fF
C5 b c 0.00fF
C6 b a 0.06fF
C7 a c 0.00fF
C8 vdd b 0.13fF
C9 y c 0.05fF
C10 a_49_44# b 0.09fF
C11 vdd c 0.06fF
C12 a_49_10# b 0.18fF
C13 y a 0.11fF
C14 vdd a 0.13fF
C15 a_49_44# a 0.09fF
C16 a_49_10# a 0.22fF
C17 b gnd 0.64fF
C18 y vdd 0.07fF
C19 gnd Gnd 0.29fF
C20 y Gnd 0.08fF
C21 c Gnd 0.26fF
C22 a Gnd 0.34fF
C23 b Gnd 0.45fF
C24 vdd Gnd 3.97fF
C25 a_49_10# Gnd 0.10fF
C26 a_49_44# Gnd 0.00fF
.ends

.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd
+ xa3/a_6_44# c4b g32 t32 xg32/a_33_44# xm/a_17_44# xt32/a_17_44# g21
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
C0 b0 a0 0.20fF
C1 tb2 xt21/a_17_44# 0.01fF
C2 gb2 c2 0.11fF
C3 vdd t21 0.24fF
C4 c1b xo2_2/a_33_44# 0.01fF
C5 c3b c3 0.18fF
C6 t21 c1 0.14fF
C7 xm/a_17_44# a0 0.01fF
C8 t21 tb1 0.06fF
C9 c4b t32 0.06fF
C10 xm/a_17_44# b0 0.02fF
C11 tb3 g32 0.17fF
C12 tb3 gb2 0.06fF
C13 t21 xa3/a_6_44# 0.02fF
C14 vdd g21 2.66fF
C15 vdd gb1 1.05fF
C16 t32 xa4/a_6_44# 0.07fF
C17 xg32/a_33_44# c2 0.01fF
C18 xm/a_49_44# c0 0.01fF
C19 xm/a_49_44# a0 0.02fF
C20 vdd c0 1.90fF
C21 g21 c2 0.28fF
C22 gb1 c2 0.30fF
C23 c1 g21 0.25fF
C24 t21 c3b 0.08fF
C25 vdd a0 0.23fF
C26 xm/a_49_44# b0 0.02fF
C27 g21 tb1 0.16fF
C28 gb1 tb1 0.14fF
C29 xo2/a_33_44# c2 0.04fF
C30 vdd b0 0.16fF
C31 g32 t32 0.21fF
C32 vdd tb2 0.34fF
C33 xo2/a_33_44# tb1 0.01fF
C34 gb2 t32 0.05fF
C35 xt21/a_17_44# tb1 0.01fF
C36 g21 xa3/a_6_44# 0.01fF
C37 tb3 xg32/a_33_44# 0.02fF
C38 tb2 c2 0.45fF
C39 tb2 tb1 0.11fF
C40 g21 c3b 0.41fF
C41 c4b xa4/a_6_44# 0.03fF
C42 gb1 c1b 0.05fF
C43 g21 c1b 0.11fF
C44 xo2/a_33_44# c1b 0.01fF
C45 c0 c1b 0.23fF
C46 c1b a0 0.21fF
C47 c4b g32 0.05fF
C48 xt32/a_17_44# tb2 0.01fF
C49 t21 xa3_2/a_6_44# 0.01fF
C50 c1b b0 0.06fF
C51 c2b c2 0.01fF
C52 tb2 c1b 0.11fF
C53 vdd c2 0.67fF
C54 vdd c1 0.70fF
C55 g32 xa4/a_6_44# 0.01fF
C56 vdd tb1 0.58fF
C57 tb2 t32 0.12fF
C58 tb1 c2 0.25fF
C59 g21 xa3_2/a_6_44# 0.01fF
C60 gb2 g32 0.18fF
C61 vdd tb3 0.13fF
C62 c1 xa3/a_6_44# 0.12fF
C63 vdd c3b 1.40fF
C64 c4b c4 0.01fF
C65 vdd c1b 1.62fF
C66 tb3 c2 0.09fF
C67 c0b c0 0.01fF
C68 xt32/a_17_44# c2 0.01fF
C69 c1 c3b 0.39fF
C70 c2 c1b 0.33fF
C71 gb1 xg21/a_33_44# 0.01fF
C72 g21 xg21/a_33_44# 0.02fF
C73 c1 c1b 0.27fF
C74 tb1 c1b 0.30fF
C75 vdd t32 1.51fF
C76 g32 xg32/a_33_44# 0.02fF
C77 c3b xa3/a_6_44# 0.07fF
C78 gb2 xg32/a_33_44# 0.01fF
C79 tb2 xo2_2/a_33_44# 0.01fF
C80 t32 c2 0.37fF
C81 tb3 xt32/a_17_44# 0.01fF
C82 xm_2/a_17_44# a0 0.02fF
C83 g21 gb2 0.07fF
C84 tb2 xg21/a_33_44# 0.02fF
C85 xm_2/a_17_44# b0 0.01fF
C86 c3b c1b 0.11fF
C87 t21 g21 0.06fF
C88 c4b c2b 0.01fF
C89 gb2 tb2 0.06fF
C90 vdd c4b 0.19fF
C91 c1 xa3_2/a_6_44# 0.29fF
C92 c4b c2 0.33fF
C93 vdd c3 0.28fF
C94 g21 gb1 0.49fF
C95 c2 xo2_2/a_33_44# 0.03fF
C96 tb1 xo2_2/a_33_44# 0.01fF
C97 xa4/a_6_44# c2 0.26fF
C98 xg21/a_33_44# c2 0.01fF
C99 c3b xa3_2/a_6_44# 0.07fF
C100 vdd g32 0.58fF
C101 c0 a0 0.19fF
C102 vdd gb2 0.59fF
C103 c0 xm_2/a_49_44# 0.01fF
C104 g21 tb2 0.18fF
C105 gb1 tb2 0.17fF
C106 c0 b0 0.06fF
C107 g32 c2 0.12fF
C108 xo2/a_33_44# tb2 0.01fF
C109 a0 Gnd 0.59fF
C110 b0 Gnd 0.45fF
C111 g32 Gnd 0.61fF
C112 gb3 Gnd 0.09fF
C113 gb2 Gnd 0.49fF
C114 tb3 Gnd 0.13fF
C115 gb1 Gnd 0.39fF
C116 t32 Gnd 0.35fF
C117 tb2 Gnd 0.60fF
C118 c2 Gnd 0.62fF
C119 c3b Gnd 0.36fF
C120 g21 Gnd 0.15fF
C121 c1 Gnd 0.68fF
C122 t21 Gnd 0.61fF
C123 gnd Gnd 0.32fF
C124 c4 Gnd 0.09fF
C125 c4b Gnd 0.29fF
C126 vdd Gnd 3.76fF
C127 c3 Gnd -0.51fF
C128 c2b Gnd 0.09fF
C129 c0 Gnd 0.31fF
C130 c0b Gnd 0.09fF
C131 c1b Gnd 0.45fF
C132 tb1 Gnd 0.88fF
.ends

.subckt aoi22 vdd gnd a b d c y a_6_44#
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=1.458p ps=6.84u
M1001 y d a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=5.184p ps=16.56u
M1002 a_6_44# b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=2.268p ps=6.12u
M1003 gnd c a_49_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1004 vdd a a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1005 a_49_10# d y Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1006 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1007 a_6_44# c y vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 b y 0.07fF
C1 vdd y 0.05fF
C2 y a_6_44# 0.09fF
C3 d y 0.12fF
C4 vdd c 0.06fF
C5 c a_6_44# 0.06fF
C6 b vdd 0.06fF
C7 b a_6_44# 0.06fF
C8 vdd a_6_44# 0.09fF
C9 vdd a 0.06fF
C10 vdd d 0.06fF
C11 a a_6_44# 0.06fF
C12 d a_6_44# 0.06fF
C13 gnd Gnd 0.12fF
C14 y Gnd 0.12fF
C15 c Gnd 0.26fF
C16 d Gnd 0.26fF
C17 b Gnd 0.26fF
C18 a Gnd 0.23fF
C19 vdd Gnd 3.31fF
C20 a_6_44# Gnd 0.00fF
.ends

.subckt sum pb cb p c s vdd gnd xx/a_6_44#
Xxx vdd gnd pb cb c p s xx/a_6_44# aoi22
C0 gnd Gnd 0.26fF
C1 s Gnd 0.09fF
C2 p Gnd 0.09fF
C3 c Gnd 0.09fF
C4 cb Gnd 0.09fF
C5 pb Gnd 0.09fF
C6 vdd Gnd 0.32fF
.ends

.subckt cla4_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
Xxpg0 a0 b0 xpg0/tb p0 pb0 vdd gnd xpg0/xt/a_17_44# xpg0/xp/a_6_44# pg0
Xxpg1 a1 b1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 a2 b2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 a3 b3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa3/a_6_44#
+ xc/c4b xc/g32 xc/t32 xc/xg32/a_33_44# xc/xm/a_17_44# xc/xt32/a_17_44# xc/xa3/c carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 c3b p3 0.05fF
C1 c0b p0 0.05fF
C2 tb3 xc/xg32/a_33_44# 0.00fF
C3 c2b c1b 0.05fF
C4 vdd a0 0.39fF
C5 gb1 gb2 0.05fF
C6 gb2 c1 0.05fF
C7 tb3 c3 0.05fF
C8 s0 c0 0.09fF
C9 tb3 gb2 0.05fF
C10 c1b tb1 0.05fF
C11 tb2 pb2 0.11fF
C12 gb1 vdd 0.07fF
C13 vdd c1 0.43fF
C14 c3 c0b 0.05fF
C15 c2 gb3 0.05fF
C16 tb3 vdd 0.24fF
C17 c3b pb3 0.11fF
C18 vdd p0 0.45fF
C19 vdd c0b 0.65fF
C20 tb3 p3 0.09fF
C21 c3 xs3/xx/a_6_44# 0.07fF
C22 gb1 pb1 0.11fF
C23 c2b tb2 0.11fF
C24 pb3 a0 0.05fF
C25 c2 gb1 0.05fF
C26 c3 vdd 0.52fF
C27 tb2 tb1 0.05fF
C28 xpg0/xp/a_6_44# p0 0.06fF
C29 c2 c1 0.05fF
C30 vdd gb2 0.07fF
C31 tb3 c2 0.05fF
C32 xs1/xx/a_6_44# pb1 0.07fF
C33 p3 b3 0.02fF
C34 c3b c0 0.05fF
C35 p3 c3 0.05fF
C36 xc/g32 gb3 0.12fF
C37 p3 xs3/xx/a_6_44# 0.07fF
C38 c3b c1b 0.55fF
C39 c0 gb3 0.05fF
C40 c2 xc/xg32/a_33_44# -0.00fF
C41 gb1 p1 0.11fF
C42 c2b tb1 0.05fF
C43 c1 p1 0.05fF
C44 gb2 pb1 0.11fF
C45 c1b gb3 0.05fF
C46 b1 p1 0.03fF
C47 p3 vdd 0.45fF
C48 a0 xpg0/xt/a_17_44# 0.00fF
C49 xpg0/tb p0 0.09fF
C50 pb0 p0 0.24fF
C51 c2 gb2 0.11fF
C52 xc/t32 gb3 0.05fF
C53 a0 c0 0.96fF
C54 vdd pb1 0.65fF
C55 c3b b0 0.05fF
C56 c1b a0 0.13fF
C57 pb3 c3 0.11fF
C58 xs1/xx/a_6_44# p1 0.07fF
C59 c2 vdd 0.42fF
C60 pb3 xs3/xx/a_6_44# 0.05fF
C61 tb3 xc/g32 0.11fF
C62 b0 gb3 0.46fF
C63 c1 xc/xa3/c 0.05fF
C64 tb3 c0 0.05fF
C65 a0 xc/xm/a_17_44# 0.00fF
C66 p3 xpg3/xp/a_6_44# 0.06fF
C67 gb1 c1b 0.05fF
C68 c1b c1 0.73fF
C69 p0 c0 0.05fF
C70 gb2 p1 0.11fF
C71 p2 b2 0.02fF
C72 pb3 vdd 0.51fF
C73 s1 c1 0.09fF
C74 tb3 c1b 0.05fF
C75 tb2 gb3 0.05fF
C76 b0 a0 0.11fF
C77 c0b c0 1.09fF
C78 c2 pb1 0.11fF
C79 tb3 xc/t32 0.05fF
C80 vdd p1 0.27fF
C81 vdd xpg0/tb -0.02fF
C82 pb0 vdd 0.51fF
C83 pb3 p3 0.21fF
C84 c1b xs1/xx/a_6_44# 0.07fF
C85 p0 xs0/xx/a_6_44# 0.07fF
C86 p2 gb2 0.11fF
C87 c3 c0 0.05fF
C88 tb3 b0 0.05fF
C89 c0b xs0/xx/a_6_44# 0.07fF
C90 c2 xs2/xx/a_6_44# 0.07fF
C91 p2 xpg2/xp/a_6_44# 0.06fF
C92 c1b c3 0.05fF
C93 p0 b0 0.02fF
C94 p2 vdd 0.45fF
C95 c1b gb2 0.05fF
C96 vdd xc/g32 -0.00fF
C97 pb1 p1 0.21fF
C98 gb1 tb2 0.94fF
C99 tb2 c1 0.05fF
C100 c0b b0 0.05fF
C101 vdd c0 0.30fF
C102 tb1 gb3 0.05fF
C103 vdd xc/xa3/c -0.02fF
C104 tb3 tb2 0.05fF
C105 c2 p1 0.11fF
C106 c1b vdd 0.26fF
C107 c3 b0 0.93fF
C108 vdd xc/t32 -0.06fF
C109 c2b gb1 0.68fF
C110 c2 s2 0.09fF
C111 c2b c1 0.05fF
C112 c2 p2 0.05fF
C113 vdd b0 0.39fF
C114 gb1 tb1 0.05fF
C115 gb2 pb2 0.11fF
C116 tb1 c1 0.05fF
C117 xc/xa3/a_6_44# c1 0.02fF
C118 p2 xs2/xx/a_6_44# 0.07fF
C119 tb2 gb2 1.35fF
C120 tb3 tb1 0.35fF
C121 c2 c1b 0.05fF
C122 s0 p0 0.01fF
C123 vdd pb2 0.65fF
C124 p3 b0 0.31fF
C125 c3b s3 0.01fF
C126 vdd tb2 0.24fF
C127 c2 xc/t32 -0.00fF
C128 s0 c0b 0.01fF
C129 c2b gb2 0.11fF
C130 c3b gb3 0.05fF
C131 c1b p1 0.12fF
C132 p2 s2 0.01fF
C133 gb2 tb1 0.05fF
C134 s1 p1 0.01fF
C135 tb2 pb1 0.11fF
C136 c2b vdd 0.65fF
C137 xpg1/xp/a_6_44# p1 0.04fF
C138 pb3 b0 0.11fF
C139 c3b a0 0.05fF
C140 pb0 xs0/xx/a_6_44# 0.07fF
C141 c2 tb2 0.16fF
C142 vdd tb1 0.05fF
C143 pb2 xs2/xx/a_6_44# 0.07fF
C144 a0 gb3 0.05fF
C145 xpg0/tb b0 0.02fF
C146 c3b c1 0.10fF
C147 c1b c0 0.11fF
C148 c2b pb1 0.11fF
C149 c2b xc/c4b 0.05fF
C150 tb3 c3b 0.05fF
C151 gb1 gb3 0.29fF
C152 c1 gb3 0.05fF
C153 s1 c1b 0.01fF
C154 tb1 pb1 0.11fF
C155 tb3 gb3 1.40fF
C156 c0 xs0/xx/a_6_44# 0.07fF
C157 tb2 p1 0.11fF
C158 c2b c2 1.12fF
C159 c3b c0b 0.05fF
C160 b0 xpg0/xt/a_17_44# 0.00fF
C161 c2b xs2/xx/a_6_44# 0.07fF
C162 c2 tb1 0.51fF
C163 b0 c0 0.05fF
C164 c0b gb3 0.05fF
C165 c3 s3 0.09fF
C166 tb3 a0 0.59fF
C167 p2 pb2 0.21fF
C168 c1b b0 0.05fF
C169 c3b c3 1.11fF
C170 xc/xt32/a_17_44# tb2 0.00fF
C171 p2 tb2 0.41fF
C172 c3b xs3/xx/a_6_44# 0.07fF
C173 gb1 c1 0.05fF
C174 c2b p1 0.11fF
C175 c3 gb3 0.05fF
C176 c0b a0 0.05fF
C177 tb3 gb1 0.05fF
C178 b0 xc/xm/a_17_44# 0.00fF
C179 tb3 c1 0.05fF
C180 gb2 gb3 0.05fF
C181 c1b tb2 0.05fF
C182 tb1 p1 0.37fF
C183 c3b vdd 0.26fF
C184 c2b s2 0.01fF
C185 xc/t32 tb2 0.10fF
C186 vdd gb3 0.42fF
C187 c3 a0 0.05fF
C188 p3 s3 0.01fF
C189 c2b p2 0.12fF
C190 xs1/xx/a_6_44# c1 0.07fF
C191 tb3 c0b 0.05fF
C192 s3 Gnd 0.09fF
C193 pb3 Gnd 0.12fF
C194 s2 Gnd 0.09fF
C195 pb2 Gnd 0.12fF
C196 s1 Gnd 0.01fF
C197 pb1 Gnd 0.32fF
C198 s0 Gnd 0.09fF
C199 c0b Gnd 0.80fF
C200 pb0 Gnd 0.12fF
C201 a0 Gnd -2.02fF
C202 b0 Gnd 0.67fF
C203 gb2 Gnd 2.36fF
C204 gb1 Gnd 2.57fF
C205 c2 Gnd 0.12fF
C206 c3b Gnd -1.78fF
C207 c1 Gnd 3.83fF
C208 gnd Gnd 0.32fF
C209 c4 Gnd 0.09fF
C210 vdd Gnd 4.15fF
C211 c3 Gnd 0.24fF
C212 c2b Gnd 2.81fF
C213 c0 Gnd 0.53fF
C214 c1b Gnd 0.12fF
C215 tb3 Gnd 0.50fF
C216 p3 Gnd 2.40fF
C217 gb3 Gnd 0.44fF
C218 b3 Gnd 0.09fF
C219 a3 Gnd 0.09fF
C220 tb2 Gnd 2.56fF
C221 p2 Gnd 2.20fF
C222 b2 Gnd 0.09fF
C223 a2 Gnd 0.09fF
C224 tb1 Gnd 3.26fF
C225 p1 Gnd 0.12fF
C226 b1 Gnd 0.09fF
C227 a1 Gnd 0.09fF
C228 p0 Gnd 1.81fF
.ends

