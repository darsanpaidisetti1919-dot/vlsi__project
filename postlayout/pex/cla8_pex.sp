* NGSPICE file created from cla8.ext - technology: scmos

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 vdd a 0.06fF
C1 a y 0.07fF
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
C0 b vdd 0.06fF
C1 c vdd 0.06fF
C2 a_6_44# y 0.05fF
C3 y vdd 0.05fF
C4 y b 0.13fF
C5 c y 0.05fF
C6 a_6_44# a 0.06fF
C7 a_6_44# vdd 0.23fF
C8 a vdd 0.06fF
C9 a_6_44# b 0.06fF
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
C0 a vdd 0.06fF
C1 b vdd 0.06fF
C2 y vdd 0.02fF
C3 y a 0.09fF
C4 y b 0.16fF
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
C0 p vdd 0.18fF
C1 b p 0.12fF
C2 b xt/a_17_44# 0.01fF
C3 tb vdd 0.92fF
C4 tb b 0.22fF
C5 b xp/a_6_44# 0.25fF
C6 a vdd 0.14fF
C7 a b 0.12fF
C8 tb p 0.10fF
C9 p xp/a_6_44# 0.02fF
C10 a p 0.01fF
C11 tb xp/a_6_44# 0.01fF
C12 b vdd 0.11fF
C13 a xt/a_17_44# 0.02fF
C14 pb p 0.01fF
C15 tb a 0.06fF
C16 a xp/a_6_44# 0.01fF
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
C0 b y 0.13fF
C1 vdd a 0.06fF
C2 y a 0.06fF
C3 vdd y 0.09fF
C4 b vdd 0.06fF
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
C0 pb p 0.01fF
C1 xt_2/a_17_44# b 0.02fF
C2 xt_2/a_17_44# a 0.02fF
C3 xp/a_6_44# p 0.02fF
C4 tb p 0.10fF
C5 b a 0.53fF
C6 b gb 0.47fF
C7 p vdd 0.19fF
C8 gb a 0.26fF
C9 xp/a_6_44# b 0.21fF
C10 b xt/a_17_44# 0.02fF
C11 tb b 0.44fF
C12 xp/a_6_44# a 0.01fF
C13 a xt/a_17_44# 0.02fF
C14 tb a 0.12fF
C15 tb xp/a_6_44# 0.01fF
C16 b vdd 0.72fF
C17 a vdd 0.46fF
C18 gb vdd 1.04fF
C19 p b 0.12fF
C20 tb vdd 1.54fF
C21 p a 0.01fF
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
C0 y a_17_10# 0.09fF
C1 y vdd 0.11fF
C2 a_17_10# a 0.06fF
C3 y a 0.13fF
C4 a vdd 0.06fF
C5 gnd a_17_10# 0.37fF
C6 a_17_10# b 0.06fF
C7 y b 0.12fF
C8 b vdd 0.06fF
C9 c y 0.06fF
C10 c vdd 0.06fF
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
C0 a_17_10# b 0.01fF
C1 y a 0.11fF
C2 b gnd 0.64fF
C3 a_49_10# gnd 0.02fF
C4 c vdd 0.06fF
C5 a_17_10# a 0.01fF
C6 a_49_44# vdd 0.10fF
C7 vdd b 0.13fF
C8 a gnd 0.01fF
C9 c b 0.00fF
C10 vdd y 0.07fF
C11 a_49_44# b 0.09fF
C12 a_49_10# b 0.18fF
C13 vdd a 0.13fF
C14 c y 0.05fF
C15 c a 0.00fF
C16 a_49_44# a 0.09fF
C17 b a 0.06fF
C18 a_49_10# a 0.22fF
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
C0 c0 c0b 0.01fF
C1 xm/a_17_44# b0 0.02fF
C2 xo2/a_33_44# c1b 0.01fF
C3 xm_2/a_17_44# a0 0.02fF
C4 tb2 tb1 0.11fF
C5 c0 xm/a_49_44# 0.01fF
C6 b0 xm/a_49_44# 0.02fF
C7 tb2 c2 0.45fF
C8 xo2_2/a_33_44# c1b 0.01fF
C9 c3b xa3/a_6_44# 0.07fF
C10 vdd gb2 0.59fF
C11 vdd g21 2.66fF
C12 c1 xa3/a_6_44# 0.12fF
C13 a0 c1b 0.21fF
C14 t32 c4b 0.06fF
C15 xg32/a_33_44# gb2 0.01fF
C16 xt32/a_17_44# c2 0.01fF
C17 vdd c1b 1.62fF
C18 xt32/a_17_44# tb3 0.01fF
C19 t32 xa4/a_6_44# 0.07fF
C20 vdd t21 0.24fF
C21 gb1 xg21/a_33_44# 0.01fF
C22 t32 vdd 1.51fF
C23 g21 c3b 0.41fF
C24 tb1 xt21/a_17_44# 0.01fF
C25 xa4/a_6_44# c4b 0.03fF
C26 c1 g21 0.25fF
C27 g21 gb1 0.49fF
C28 vdd c4b 0.19fF
C29 xg21/a_33_44# c2 0.01fF
C30 c3b c1b 0.11fF
C31 tb1 g21 0.16fF
C32 gb2 c2 0.11fF
C33 g32 gb2 0.18fF
C34 vdd a0 0.23fF
C35 tb2 xt32/a_17_44# 0.01fF
C36 tb3 gb2 0.06fF
C37 g21 c2 0.28fF
C38 t21 c3b 0.08fF
C39 c1 c1b 0.27fF
C40 gb1 c1b 0.05fF
C41 c1 t21 0.14fF
C42 tb1 c1b 0.30fF
C43 c0 b0 0.06fF
C44 c2b c4b 0.01fF
C45 c1b c2 0.33fF
C46 c0 xm_2/a_49_44# 0.01fF
C47 tb1 t21 0.06fF
C48 xm/a_17_44# a0 0.01fF
C49 tb2 xt21/a_17_44# 0.01fF
C50 tb1 xo2/a_33_44# 0.01fF
C51 tb2 xg21/a_33_44# 0.02fF
C52 a0 xm/a_49_44# 0.02fF
C53 xo2/a_33_44# c2 0.04fF
C54 t32 c2 0.37fF
C55 g32 t32 0.21fF
C56 tb2 gb2 0.06fF
C57 xa3_2/a_6_44# g21 0.01fF
C58 tb2 g21 0.18fF
C59 tb1 xo2_2/a_33_44# 0.01fF
C60 vdd c3b 1.40fF
C61 xo2_2/a_33_44# c2 0.03fF
C62 c4b c2 0.33fF
C63 g32 c4b 0.05fF
C64 c1 vdd 0.70fF
C65 vdd gb1 1.05fF
C66 tb2 c1b 0.11fF
C67 xm_2/a_17_44# b0 0.01fF
C68 t21 xa3_2/a_6_44# 0.01fF
C69 xa4/a_6_44# c2 0.26fF
C70 vdd tb1 0.58fF
C71 g32 xa4/a_6_44# 0.01fF
C72 c4b c4 0.01fF
C73 tb2 xo2/a_33_44# 0.01fF
C74 tb2 t32 0.12fF
C75 vdd c2 0.67fF
C76 g21 xa3/a_6_44# 0.01fF
C77 g32 vdd 0.58fF
C78 vdd tb3 0.13fF
C79 c0 c1b 0.23fF
C80 b0 c1b 0.06fF
C81 tb2 xo2_2/a_33_44# 0.01fF
C82 c1 c3b 0.39fF
C83 xg32/a_33_44# c2 0.01fF
C84 g32 xg32/a_33_44# 0.02fF
C85 xg32/a_33_44# tb3 0.02fF
C86 t21 xa3/a_6_44# 0.02fF
C87 g21 xg21/a_33_44# 0.02fF
C88 c2b c2 0.01fF
C89 tb1 gb1 0.14fF
C90 vdd c3 0.28fF
C91 g21 gb2 0.07fF
C92 tb2 vdd 0.34fF
C93 gb1 c2 0.30fF
C94 c0 a0 0.19fF
C95 b0 a0 0.20fF
C96 tb1 c2 0.25fF
C97 g21 c1b 0.11fF
C98 g32 c2 0.12fF
C99 vdd c0 1.90fF
C100 tb3 c2 0.09fF
C101 g32 tb3 0.17fF
C102 vdd b0 0.16fF
C103 xa3_2/a_6_44# c3b 0.07fF
C104 t21 g21 0.06fF
C105 t32 gb2 0.05fF
C106 c3b c3 0.18fF
C107 c1 xa3_2/a_6_44# 0.29fF
C108 tb2 gb1 0.17fF
C109 a0 Gnd 0.59fF
C110 b0 Gnd 0.45fF
C111 g32 Gnd 0.61fF
C112 gb3 Gnd 0.09fF
C113 gb2 Gnd 0.49fF
C114 tb3 Gnd 0.13fF
C115 gb1 Gnd 0.39fF
C116 t32 Gnd 0.35fF
C117 tb2 Gnd 0.60fF
C118 t21 Gnd 0.61fF
C119 c2 Gnd 0.62fF
C120 c3b Gnd 0.36fF
C121 g21 Gnd 0.15fF
C122 c1 Gnd 0.68fF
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
C0 a_6_44# y 0.09fF
C1 a_6_44# a 0.06fF
C2 vdd a_6_44# 0.09fF
C3 vdd c 0.06fF
C4 b y 0.07fF
C5 vdd b 0.06fF
C6 d a_6_44# 0.06fF
C7 vdd y 0.05fF
C8 vdd a 0.06fF
C9 a_6_44# c 0.06fF
C10 a_6_44# b 0.06fF
C11 d y 0.12fF
C12 d vdd 0.06fF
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

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd c1b c3b c2b tb1 tb2
+ gb1 tb3 c1 gb2 c2 gb3 c3 xc/c4b
Xxpg0 a0 b0 xpg0/tb p0 pb0 vdd gnd xpg0/xt/a_17_44# xpg0/xp/a_6_44# pg0
Xxpg1 a1 b1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 a2 b2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 a3 b3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa3/a_6_44#
+ xc/c4b xc/g32 xc/t32 xc/xg32/a_33_44# xc/xm/a_17_44# xc/xt32/a_17_44# xc/g21 carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 gb2 pb2 0.11fF
C1 p3 b3 0.02fF
C2 xpg0/tb p0 0.09fF
C3 c2b xc/c4b 0.05fF
C4 c0 gb3 0.05fF
C5 p2 pb2 0.21fF
C6 xs2/xx/a_6_44# c2b 0.07fF
C7 c0 c3 0.05fF
C8 b0 c0 0.05fF
C9 xc/xg32/a_33_44# tb3 0.00fF
C10 gb3 c3 0.05fF
C11 b0 gb3 0.46fF
C12 gb2 c2b 0.11fF
C13 xc/t32 tb3 0.05fF
C14 xpg0/xp/a_6_44# p0 0.06fF
C15 b0 c3 0.93fF
C16 vdd c3b 0.26fF
C17 tb1 gb2 0.05fF
C18 c2b p1 0.11fF
C19 c1b c3b 0.55fF
C20 c1 c3b 0.10fF
C21 c2b p2 0.12fF
C22 xs3/xx/a_6_44# p3 0.07fF
C23 tb1 tb3 0.35fF
C24 tb1 p1 0.37fF
C25 c0b vdd 0.65fF
C26 a0 c3b 0.05fF
C27 gb2 tb2 1.35fF
C28 xs2/xx/a_6_44# c2 0.07fF
C29 p3 c3b 0.05fF
C30 tb2 tb3 0.05fF
C31 tb2 p1 0.11fF
C32 xs1/xx/a_6_44# p1 0.07fF
C33 gb1 gb3 0.29fF
C34 a0 c0b 0.05fF
C35 gb2 c2 0.11fF
C36 gb2 vdd 0.07fF
C37 b0 xpg0/xt/a_17_44# 0.00fF
C38 tb2 p2 0.41fF
C39 gb2 c1b 0.05fF
C40 c2 tb3 0.05fF
C41 p0 vdd 0.45fF
C42 vdd tb3 0.24fF
C43 p1 c2 0.11fF
C44 gb2 c1 0.05fF
C45 p1 vdd 0.27fF
C46 c1b tb3 0.05fF
C47 p2 c2 0.05fF
C48 p2 vdd 0.45fF
C49 xc/g32 tb3 0.11fF
C50 c1b p1 0.12fF
C51 gb2 pb1 0.11fF
C52 c1 tb3 0.05fF
C53 p1 c1 0.05fF
C54 s2 p2 0.01fF
C55 a0 tb3 0.59fF
C56 p1 pb1 0.21fF
C57 p3 tb3 0.09fF
C58 xs3/xx/a_6_44# c3b 0.07fF
C59 b0 xpg0/tb 0.02fF
C60 vdd pb3 0.51fF
C61 xc/t32 gb3 0.05fF
C62 a0 pb3 0.05fF
C63 c0b xs0/xx/a_6_44# 0.07fF
C64 c0b c3b 0.05fF
C65 p3 pb3 0.21fF
C66 s3 p3 0.01fF
C67 tb1 gb3 0.05fF
C68 c0b s0 0.01fF
C69 tb2 gb3 0.05fF
C70 p1 xpg1/xp/a_6_44# 0.04fF
C71 b0 xc/xm/a_17_44# 0.00fF
C72 c0 vdd 0.30fF
C73 p0 xs0/xx/a_6_44# 0.07fF
C74 xpg2/xp/a_6_44# p2 0.06fF
C75 c3b tb3 0.05fF
C76 vdd pb0 0.51fF
C77 c1b c0 0.11fF
C78 c2 gb3 0.05fF
C79 vdd gb3 0.42fF
C80 p0 s0 0.01fF
C81 c2b gb1 0.68fF
C82 vdd c3 0.52fF
C83 b0 vdd 0.39fF
C84 c1b gb3 0.05fF
C85 p0 c0b 0.05fF
C86 c0b tb3 0.05fF
C87 xc/g32 gb3 0.12fF
C88 a0 c0 0.96fF
C89 c1 gb3 0.05fF
C90 c1b c3 0.05fF
C91 b0 c1b 0.05fF
C92 tb1 gb1 0.05fF
C93 a0 gb3 0.05fF
C94 xs3/xx/a_6_44# pb3 0.05fF
C95 a0 c3 0.05fF
C96 b0 a0 0.11fF
C97 xs2/xx/a_6_44# p2 0.07fF
C98 gb2 tb3 0.05fF
C99 tb2 gb1 0.94fF
C100 p3 c3 0.05fF
C101 gb2 p1 0.11fF
C102 b0 p3 0.31fF
C103 pb3 c3b 0.11fF
C104 s3 c3b 0.01fF
C105 gb2 p2 0.11fF
C106 gb1 c2 0.05fF
C107 gb1 vdd 0.07fF
C108 c1b gb1 0.05fF
C109 gb1 c1 0.05fF
C110 a0 xpg0/xt/a_17_44# 0.00fF
C111 gb1 pb1 0.11fF
C112 c1b s1 0.01fF
C113 b1 p1 0.03fF
C114 tb2 pb2 0.11fF
C115 s1 c1 0.09fF
C116 c1 xc/xa3/a_6_44# 0.02fF
C117 vdd xc/g21 -0.02fF
C118 c0 xs0/xx/a_6_44# 0.07fF
C119 vdd pb2 0.65fF
C120 c0 c3b 0.05fF
C121 tb1 c2b 0.05fF
C122 xs3/xx/a_6_44# c3 0.07fF
C123 xs0/xx/a_6_44# pb0 0.07fF
C124 xpg0/tb vdd -0.02fF
C125 c1 xc/g21 0.05fF
C126 gb3 c3b 0.05fF
C127 c0 s0 0.09fF
C128 tb2 xc/t32 0.10fF
C129 c2 xc/xg32/a_33_44# -0.00fF
C130 c3 c3b 1.11fF
C131 c0 c0b 1.09fF
C132 b0 c3b 0.05fF
C133 tb2 c2b 0.11fF
C134 c0b gb3 0.05fF
C135 c2 xc/t32 -0.00fF
C136 tb1 tb2 0.05fF
C137 vdd xc/t32 -0.06fF
C138 b2 p2 0.02fF
C139 c0b c3 0.05fF
C140 b0 c0b 0.05fF
C141 c2b c2 1.12fF
C142 c2b vdd 0.65fF
C143 c1b c2b 0.05fF
C144 s2 c2b 0.01fF
C145 tb1 c2 0.51fF
C146 tb1 vdd 0.05fF
C147 c2b c1 0.05fF
C148 p0 c0 0.05fF
C149 c0 tb3 0.05fF
C150 gb2 gb3 0.05fF
C151 p0 pb0 0.24fF
C152 tb1 c1b 0.05fF
C153 c2b pb1 0.11fF
C154 tb1 c1 0.05fF
C155 gb3 tb3 1.40fF
C156 tb2 c2 0.16fF
C157 tb2 vdd 0.24fF
C158 c3 tb3 0.05fF
C159 b0 p0 0.02fF
C160 b0 tb3 0.05fF
C161 tb1 pb1 0.11fF
C162 c1b tb2 0.05fF
C163 c1b xs1/xx/a_6_44# 0.07fF
C164 tb2 c1 0.05fF
C165 xs1/xx/a_6_44# c1 0.07fF
C166 a0 xc/xm/a_17_44# 0.00fF
C167 vdd c2 0.42fF
C168 tb2 pb1 0.11fF
C169 xs1/xx/a_6_44# pb1 0.07fF
C170 c1b c2 0.05fF
C171 s2 c2 0.09fF
C172 c1b vdd 0.26fF
C173 xc/g32 vdd -0.00fF
C174 c1 c2 0.05fF
C175 c1 vdd 0.43fF
C176 tb2 xc/xt32/a_17_44# 0.00fF
C177 gb2 gb1 0.05fF
C178 c2 pb1 0.11fF
C179 c1b c1 0.73fF
C180 vdd pb1 0.65fF
C181 a0 vdd 0.39fF
C182 xpg3/xp/a_6_44# p3 0.06fF
C183 p3 vdd 0.45fF
C184 pb3 c3 0.11fF
C185 s3 c3 0.09fF
C186 b0 pb3 0.11fF
C187 gb1 tb3 0.05fF
C188 a0 c1b 0.13fF
C189 gb1 p1 0.11fF
C190 s1 p1 0.01fF
C191 xs2/xx/a_6_44# pb2 0.07fF
C192 s3 Gnd 0.09fF
C193 pb3 Gnd 0.12fF
C194 s2 Gnd 0.09fF
C195 c2b Gnd 2.81fF
C196 pb2 Gnd 0.12fF
C197 s1 Gnd 0.01fF
C198 pb1 Gnd 0.32fF
C199 s0 Gnd 0.09fF
C200 c0b Gnd 0.80fF
C201 pb0 Gnd 0.12fF
C202 a0 Gnd -2.02fF
C203 b0 Gnd 0.67fF
C204 gb1 Gnd 2.57fF
C205 c2 Gnd 0.12fF
C206 c3b Gnd -1.78fF
C207 c1 Gnd 3.83fF
C208 gnd Gnd 0.32fF
C209 c4 Gnd 0.09fF
C210 vdd Gnd 4.15fF
C211 c3 Gnd 0.24fF
C212 c0 Gnd 0.53fF
C213 c1b Gnd 0.12fF
C214 tb3 Gnd 0.50fF
C215 p3 Gnd 2.40fF
C216 gb3 Gnd 0.44fF
C217 b3 Gnd 0.09fF
C218 a3 Gnd 0.09fF
C219 tb2 Gnd 2.56fF
C220 p2 Gnd 2.20fF
C221 gb2 Gnd 2.36fF
C222 b2 Gnd 0.09fF
C223 a2 Gnd 0.09fF
C224 tb1 Gnd 3.26fF
C225 p1 Gnd 0.12fF
C226 b1 Gnd 0.09fF
C227 a1 Gnd 0.09fF
C228 p0 Gnd 1.81fF
.ends

.subckt cla8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5
+ s6 s7 c4 c8 vdd gnd
Xxhi a4 a5 a6 a7 b4 b5 b6 b7 c4 s4 s5 s6 s7 c8 vdd gnd xhi/c1b xhi/c3b xhi/c2b xhi/tb1
+ xhi/tb2 xhi/gb1 xhi/tb3 xhi/c1 xhi/gb2 xhi/c2 xhi/gb3 xhi/c3 xhi/xc/c4b cla4
Xxlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd gnd xlo/c1b xlo/c3b xlo/c2b xlo/tb1
+ xlo/tb2 xlo/gb1 xlo/tb3 xlo/c1 xlo/gb2 xlo/c2 xlo/gb3 xlo/c3 xlo/xc/c4b cla4
C0 c4 b4 0.22fF
C1 c4 xhi/c3b 0.09fF
C2 gnd vdd 0.08fF
C3 xlo/c2 vdd 0.00fF
C4 gnd c4 0.01fF
C5 c4 xlo/gb1 0.05fF
C6 c4 xlo/c2 0.05fF
C7 c4 xhi/c3 0.06fF
C8 c4 xhi/gb3 0.06fF
C9 c4 a4 0.18fF
C10 c4 xhi/c1b 0.45fF
C11 xlo/xc/c4b c4 0.11fF
C12 c4 xlo/gb2 0.05fF
C13 c4 xlo/tb2 0.05fF
C14 c4 xhi/tb3 0.06fF
C15 c4 vdd 0.40fF
C16 c4 xlo/c2b 0.05fF
C17 c4 xlo/tb1 0.05fF
C18 c4 xlo/c1 0.73fF
C19 c4 xlo/c1b 0.05fF
C20 s3 Gnd 0.06fF
C21 s2 Gnd 0.06fF
C22 s1 Gnd -0.05fF
C23 s0 Gnd 0.06fF
C24 a0 Gnd 0.09fF
C25 b0 Gnd 0.09fF
C26 gnd Gnd 0.28fF
C27 vdd Gnd 8.08fF
C28 cin Gnd 0.09fF
C29 b3 Gnd 0.09fF
C30 a3 Gnd 0.09fF
C31 b2 Gnd 0.09fF
C32 a2 Gnd 0.09fF
C33 b1 Gnd 0.09fF
C34 a1 Gnd 0.09fF
C35 s7 Gnd 0.06fF
C36 s6 Gnd 0.06fF
C37 s5 Gnd -0.05fF
C38 s4 Gnd 0.06fF
C39 a4 Gnd 0.09fF
C40 b4 Gnd 0.09fF
C41 c8 Gnd 0.09fF
C42 c4 Gnd 0.42fF
C43 b7 Gnd 0.09fF
C44 a7 Gnd 0.09fF
C45 b6 Gnd 0.09fF
C46 a6 Gnd 0.09fF
C47 b5 Gnd 0.09fF
C48 a5 Gnd 0.09fF
.ends

