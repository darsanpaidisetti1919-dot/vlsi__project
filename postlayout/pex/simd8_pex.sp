* NGSPICE file created from simd8.ext - technology: scmos

.subckt nand2 vdd gnd a b y
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.729p ps=3.42u
M1001 y b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=1.458p pd=6.84u as=1.134p ps=4.32u
M1002 vdd a y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0p ps=0u
C0 a vdd 0.06fF
C1 a y 0.06fF
C2 b vdd 0.06fF
C3 b y 0.13fF
C4 y vdd 0.09fF
C5 gnd Gnd 0.06fF
C6 y Gnd 0.14fF
C7 b Gnd 0.26fF
C8 a Gnd 0.23fF
C9 vdd Gnd 1.99fF
.ends

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 a vdd 0.06fF
C1 y vdd 0.02fF
C2 a y 0.07fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 a vdd 0.06fF
C1 y vdd 0.02fF
C2 a y 0.07fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt cgate c4 mode cin1 vdd gnd nb mb
Xxn vdd gnd c4 mb nb nand2
Xxim vdd gnd mode mb inv_5_10
Xxio vdd gnd nb cin1 inv_10_20
C0 nb vdd 0.34fF
C1 mb vdd 0.23fF
C2 cin1 nb 0.01fF
C3 nb mb 0.12fF
C4 c4 mb 0.00fF
C5 mode mb 0.01fF
C6 cin1 Gnd -0.02fF
C7 gnd Gnd 0.34fF
C8 mb Gnd 0.54fF
C9 mode Gnd 0.09fF
C10 vdd Gnd 0.45fF
C11 nb Gnd 0.43fF
C12 c4 Gnd 0.09fF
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
C0 vdd b 0.06fF
C1 c y 0.05fF
C2 vdd a_6_44# 0.23fF
C3 vdd a 0.06fF
C4 vdd y 0.05fF
C5 b a_6_44# 0.06fF
C6 b y 0.13fF
C7 a a_6_44# 0.06fF
C8 a_6_44# y 0.05fF
C9 vdd c 0.06fF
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
C0 y b 0.16fF
C1 vdd a 0.06fF
C2 gnd y 0.05fF
C3 y a 0.09fF
C4 vdd b 0.06fF
C5 vdd y 0.02fF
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
C0 xp/a_6_44# b 0.25fF
C1 vdd p 0.18fF
C2 b p 0.12fF
C3 b vdd 0.11fF
C4 a xt/a_17_44# 0.02fF
C5 a tb 0.06fF
C6 p pb 0.01fF
C7 xp/a_6_44# a 0.01fF
C8 a p 0.01fF
C9 xp/a_6_44# tb 0.01fF
C10 p tb 0.10fF
C11 a vdd 0.14fF
C12 a b 0.12fF
C13 b xt/a_17_44# 0.01fF
C14 xp/a_6_44# p 0.02fF
C15 vdd tb 0.92fF
C16 b tb 0.22fF
C17 gnd Gnd 0.31fF
C18 tb Gnd 0.61fF
C19 b Gnd 0.60fF
C20 a Gnd 0.61fF
C21 vdd Gnd 0.57fF
C22 pb Gnd 0.09fF
C23 p Gnd 0.12fF
.ends

.subckt pg a b gb tb p pb vdd gnd xp/a_6_44#
Xxt_2 vdd gnd a b tb xt_2/a_17_44# nor2
Xxg_2 vdd gnd a b gb nand2
Xxg vdd gnd a b gb nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 vdd b 0.72fF
C1 b xp/a_6_44# 0.21fF
C2 vdd a 0.46fF
C3 b xt_2/a_17_44# 0.02fF
C4 p pb 0.01fF
C5 xp/a_6_44# a 0.01fF
C6 xt_2/a_17_44# a 0.02fF
C7 b tb 0.44fF
C8 tb a 0.12fF
C9 p b 0.12fF
C10 vdd tb 1.54fF
C11 p a 0.01fF
C12 gb b 0.47fF
C13 tb xp/a_6_44# 0.01fF
C14 gb a 0.26fF
C15 vdd p 0.19fF
C16 p xp/a_6_44# 0.02fF
C17 vdd gb 1.04fF
C18 p tb 0.10fF
C19 b a 0.53fF
C20 b xt/a_17_44# 0.02fF
C21 xt/a_17_44# a 0.02fF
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
C0 a_17_10# b 0.06fF
C1 a_17_10# gnd 0.37fF
C2 a_17_10# y 0.09fF
C3 y a 0.13fF
C4 y b 0.12fF
C5 y c 0.06fF
C6 a vdd 0.06fF
C7 b vdd 0.06fF
C8 y vdd 0.11fF
C9 c vdd 0.06fF
C10 a_17_10# a 0.06fF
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
C0 a_49_44# a 0.09fF
C1 gnd b 0.64fF
C2 a_49_44# b 0.09fF
C3 y vdd 0.07fF
C4 c vdd 0.06fF
C5 vdd a 0.13fF
C6 vdd b 0.13fF
C7 c y 0.05fF
C8 y a 0.11fF
C9 c a 0.00fF
C10 gnd a_49_10# 0.02fF
C11 c b 0.00fF
C12 a b 0.06fF
C13 a_17_10# a 0.01fF
C14 a_17_10# b 0.01fF
C15 a_49_44# vdd 0.10fF
C16 a_49_10# a 0.22fF
C17 gnd a 0.01fF
C18 a_49_10# b 0.18fF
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
C0 xo2_2/a_33_44# tb2 0.01fF
C1 c1 xa3_2/a_6_44# 0.29fF
C2 c1 xa3/a_6_44# 0.12fF
C3 g32 tb3 0.17fF
C4 gb1 xg21/a_33_44# 0.01fF
C5 b0 xm/a_17_44# 0.02fF
C6 a0 b0 0.20fF
C7 tb1 xt21/a_17_44# 0.01fF
C8 g32 t32 0.21fF
C9 c1b b0 0.06fF
C10 a0 c0 0.19fF
C11 tb1 c1b 0.30fF
C12 c1b c0 0.23fF
C13 c2 g21 0.28fF
C14 tb1 tb2 0.11fF
C15 c1 g21 0.25fF
C16 g32 c2 0.12fF
C17 g32 xa4/a_6_44# 0.01fF
C18 tb1 xo2_2/a_33_44# 0.01fF
C19 xa3_2/a_6_44# c3b 0.07fF
C20 xa3/a_6_44# c3b 0.07fF
C21 g21 gb2 0.07fF
C22 xt32/a_17_44# tb2 0.01fF
C23 g32 gb2 0.18fF
C24 g21 gb1 0.49fF
C25 vdd g21 2.66fF
C26 vdd g32 0.58fF
C27 c4 c4b 0.01fF
C28 tb1 t21 0.06fF
C29 c4b t32 0.06fF
C30 g21 c3b 0.41fF
C31 t32 tb2 0.12fF
C32 b0 c0 0.06fF
C33 c2 c1b 0.33fF
C34 c4b c2 0.33fF
C35 c1 c1b 0.27fF
C36 c4b xa4/a_6_44# 0.03fF
C37 c2 tb2 0.45fF
C38 c2b c4b 0.01fF
C39 c2 xo2_2/a_33_44# 0.03fF
C40 c1b gb1 0.05fF
C41 vdd a0 0.23fF
C42 tb2 gb2 0.06fF
C43 vdd c1b 1.62fF
C44 tb2 gb1 0.17fF
C45 vdd c4b 0.19fF
C46 tb3 xg32/a_33_44# 0.02fF
C47 vdd tb2 0.34fF
C48 a0 xm/a_49_44# 0.02fF
C49 g21 xg21/a_33_44# 0.02fF
C50 c1b c3b 0.11fF
C51 xt32/a_17_44# tb3 0.01fF
C52 tb1 c2 0.25fF
C53 g21 xa3_2/a_6_44# 0.01fF
C54 g21 xa3/a_6_44# 0.01fF
C55 t21 c1 0.14fF
C56 c2 xg32/a_33_44# 0.01fF
C57 xt32/a_17_44# c2 0.01fF
C58 tb1 gb1 0.14fF
C59 t21 vdd 0.24fF
C60 vdd b0 0.16fF
C61 xg32/a_33_44# gb2 0.01fF
C62 tb1 vdd 0.58fF
C63 tb3 c2 0.09fF
C64 vdd c0 1.90fF
C65 xo2/a_33_44# c1b 0.01fF
C66 t21 c3b 0.08fF
C67 t32 c2 0.37fF
C68 b0 xm/a_49_44# 0.02fF
C69 xo2/a_33_44# tb2 0.01fF
C70 c0b c0 0.01fF
C71 t32 xa4/a_6_44# 0.07fF
C72 tb3 gb2 0.06fF
C73 xm/a_49_44# c0 0.01fF
C74 tb2 xg21/a_33_44# 0.02fF
C75 t32 gb2 0.05fF
C76 c2 xa4/a_6_44# 0.26fF
C77 vdd tb3 0.13fF
C78 xm_2/a_49_44# c0 0.01fF
C79 c2b c2 0.01fF
C80 xm_2/a_17_44# a0 0.02fF
C81 vdd t32 1.51fF
C82 c2 gb2 0.11fF
C83 c3 vdd 0.28fF
C84 g21 c1b 0.11fF
C85 c2 gb1 0.30fF
C86 tb1 xo2/a_33_44# 0.01fF
C87 vdd c2 0.67fF
C88 g21 tb2 0.18fF
C89 c3 c3b 0.18fF
C90 c4b g32 0.05fF
C91 vdd c1 0.70fF
C92 t21 xa3_2/a_6_44# 0.01fF
C93 t21 xa3/a_6_44# 0.02fF
C94 vdd gb2 0.59fF
C95 c1 c3b 0.39fF
C96 vdd gb1 1.05fF
C97 a0 xm/a_17_44# 0.01fF
C98 a0 c1b 0.21fF
C99 t21 g21 0.06fF
C100 xm_2/a_17_44# b0 0.01fF
C101 tb1 g21 0.16fF
C102 vdd c3b 1.40fF
C103 xt21/a_17_44# tb2 0.01fF
C104 tb2 c1b 0.11fF
C105 xo2/a_33_44# c2 0.04fF
C106 xo2_2/a_33_44# c1b 0.01fF
C107 g32 xg32/a_33_44# 0.02fF
C108 c2 xg21/a_33_44# 0.01fF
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
C0 d vdd 0.06fF
C1 y vdd 0.05fF
C2 b vdd 0.06fF
C3 a_6_44# d 0.06fF
C4 a_6_44# y 0.09fF
C5 b a_6_44# 0.06fF
C6 c vdd 0.06fF
C7 a_6_44# vdd 0.09fF
C8 a vdd 0.06fF
C9 a_6_44# c 0.06fF
C10 d y 0.12fF
C11 a_6_44# a 0.06fF
C12 b y 0.07fF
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
C0 p2 xs2/xx/a_6_44# 0.07fF
C1 gb1 c2b 0.68fF
C2 gb1 gb3 0.29fF
C3 c3 b0 0.93fF
C4 p1 b1 0.03fF
C5 a0 c3b 0.05fF
C6 pb1 tb1 0.11fF
C7 c2b c1b 0.05fF
C8 c3b c0b 0.05fF
C9 gb3 c1b 0.05fF
C10 xs1/xx/a_6_44# pb1 0.07fF
C11 gb3 xc/g32 0.12fF
C12 p0 b0 0.02fF
C13 c3 c0 0.05fF
C14 xc/t32 tb3 0.05fF
C15 pb1 vdd 0.65fF
C16 p0 c0 0.05fF
C17 gb1 tb2 0.94fF
C18 c1 tb1 0.05fF
C19 tb1 tb3 0.35fF
C20 xs1/xx/a_6_44# c1 0.07fF
C21 tb2 c1b 0.05fF
C22 c2b c2 1.12fF
C23 c1 vdd 0.43fF
C24 gb3 c2 0.05fF
C25 pb2 gb2 0.11fF
C26 vdd tb3 0.24fF
C27 c3 c1b 0.05fF
C28 c3 pb3 0.11fF
C29 p0 xpg0/tb 0.09fF
C30 c3 p3 0.05fF
C31 c2 tb2 0.16fF
C32 s1 c1 0.09fF
C33 vdd xc/t32 -0.06fF
C34 p2 gb2 0.11fF
C35 gb3 c3b 0.05fF
C36 tb3 b0 0.05fF
C37 pb1 gb1 0.11fF
C38 vdd tb1 0.05fF
C39 c0 tb3 0.05fF
C40 c0 s0 0.09fF
C41 c3 xs3/xx/a_6_44# 0.07fF
C42 gb1 c1 0.05fF
C43 c3 c3b 1.11fF
C44 gb1 tb3 0.05fF
C45 s2 c2b 0.01fF
C46 c1 c1b 0.73fF
C47 p3 s3 0.01fF
C48 xpg0/xp/a_6_44# p0 0.06fF
C49 tb3 c1b 0.05fF
C50 tb3 xc/g32 0.11fF
C51 pb1 c2 0.11fF
C52 p1 gb2 0.11fF
C53 xs2/xx/a_6_44# c2b 0.07fF
C54 p3 tb3 0.09fF
C55 vdd b0 0.39fF
C56 p2 c2b 0.12fF
C57 pb2 tb2 0.11fF
C58 vdd c0 0.30fF
C59 c1 c2 0.05fF
C60 tb3 c2 0.05fF
C61 gb1 tb1 0.05fF
C62 a0 c0b 0.05fF
C63 xc/c4b c2b 0.05fF
C64 tb1 c1b 0.05fF
C65 c3b s3 0.01fF
C66 gb1 vdd 0.07fF
C67 p2 tb2 0.41fF
C68 xs1/xx/a_6_44# c1b 0.07fF
C69 vdd xpg0/tb -0.02fF
C70 xc/t32 c2 -0.00fF
C71 vdd c1b 0.26fF
C72 c1 c3b 0.10fF
C73 vdd pb3 0.51fF
C74 c0 b0 0.05fF
C75 vdd xc/g32 -0.00fF
C76 tb3 c3b 0.05fF
C77 vdd p3 0.45fF
C78 tb1 c2 0.51fF
C79 p1 c2b 0.11fF
C80 c1 xc/g21 0.05fF
C81 xc/xt32/a_17_44# tb2 0.00fF
C82 b0 xpg0/tb 0.02fF
C83 xpg0/xt/a_17_44# b0 0.00fF
C84 s1 c1b 0.01fF
C85 vdd c2 0.42fF
C86 gb2 c2b 0.11fF
C87 xs0/xx/a_6_44# c0b 0.07fF
C88 b0 pb3 0.11fF
C89 b0 c1b 0.05fF
C90 gb3 gb2 0.05fF
C91 tb3 xc/xg32/a_33_44# 0.00fF
C92 gb3 a0 0.05fF
C93 c0 c1b 0.11fF
C94 p3 b0 0.31fF
C95 gb3 c0b 0.05fF
C96 p1 tb2 0.11fF
C97 xc/xm/a_17_44# a0 0.00fF
C98 p2 xpg2/xp/a_6_44# 0.06fF
C99 gb2 tb2 1.35fF
C100 vdd c3b 0.26fF
C101 xpg3/xp/a_6_44# p3 0.06fF
C102 gb1 c1b 0.05fF
C103 c3 a0 0.05fF
C104 c1 xc/xa3/a_6_44# 0.02fF
C105 c3 c0b 0.05fF
C106 xpg1/xp/a_6_44# p1 0.04fF
C107 xs0/xx/a_6_44# pb0 0.07fF
C108 xc/g21 vdd -0.02fF
C109 p3 pb3 0.21fF
C110 p0 c0b 0.05fF
C111 b0 c3b 0.05fF
C112 gb1 c2 0.05fF
C113 c0 c3b 0.05fF
C114 c2 c1b 0.05fF
C115 vdd pb2 0.65fF
C116 pb1 p1 0.21fF
C117 pb1 gb2 0.11fF
C118 c2b tb2 0.11fF
C119 pb3 xs3/xx/a_6_44# 0.05fF
C120 p1 c1 0.05fF
C121 gb3 tb2 0.05fF
C122 p2 vdd 0.45fF
C123 c3b c1b 0.55fF
C124 pb3 c3b 0.11fF
C125 c1 gb2 0.05fF
C126 xs0/xx/a_6_44# p0 0.07fF
C127 p0 pb0 0.24fF
C128 p3 xs3/xx/a_6_44# 0.07fF
C129 gb2 tb3 0.05fF
C130 c3 gb3 0.05fF
C131 p3 c3b 0.05fF
C132 a0 tb3 0.59fF
C133 tb3 c0b 0.05fF
C134 s0 c0b 0.01fF
C135 p1 tb1 0.37fF
C136 xs1/xx/a_6_44# p1 0.07fF
C137 gb2 tb1 0.05fF
C138 pb1 c2b 0.11fF
C139 c3b xs3/xx/a_6_44# 0.07fF
C140 p1 vdd 0.27fF
C141 vdd gb2 0.07fF
C142 xc/xg32/a_33_44# c2 -0.00fF
C143 vdd a0 0.39fF
C144 c1 c2b 0.05fF
C145 vdd c0b 0.65fF
C146 s2 c2 0.09fF
C147 gb3 c1 0.05fF
C148 pb1 tb2 0.11fF
C149 gb3 tb3 1.40fF
C150 s1 p1 0.01fF
C151 xs2/xx/a_6_44# c2 0.07fF
C152 c1 tb2 0.05fF
C153 c3 s3 0.09fF
C154 a0 b0 0.11fF
C155 p2 c2 0.05fF
C156 tb3 tb2 0.05fF
C157 p2 b2 0.02fF
C158 gb3 xc/t32 0.05fF
C159 b0 c0b 0.05fF
C160 a0 c0 0.96fF
C161 c3 tb3 0.05fF
C162 c0 c0b 1.09fF
C163 tb1 c2b 0.05fF
C164 gb1 p1 0.11fF
C165 gb3 tb1 0.05fF
C166 vdd pb0 0.51fF
C167 xc/t32 tb2 0.10fF
C168 gb1 gb2 0.05fF
C169 p1 c1b 0.12fF
C170 p0 s0 0.01fF
C171 vdd c2b 0.65fF
C172 gb3 vdd 0.42fF
C173 gb2 c1b 0.05fF
C174 xpg0/xt/a_17_44# a0 0.00fF
C175 a0 pb3 0.05fF
C176 a0 c1b 0.13fF
C177 tb1 tb2 0.05fF
C178 p1 c2 0.11fF
C179 vdd tb2 0.24fF
C180 xs0/xx/a_6_44# c0 0.07fF
C181 gb2 c2 0.11fF
C182 pb2 xs2/xx/a_6_44# 0.07fF
C183 gb3 b0 0.46fF
C184 c3 vdd 0.52fF
C185 p2 s2 0.01fF
C186 gb3 c0 0.05fF
C187 vdd p0 0.45fF
C188 p2 pb2 0.21fF
C189 xc/xm/a_17_44# b0 0.00fF
C190 b3 p3 0.02fF
C191 c1 tb3 0.05fF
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

.subckt simd8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3
+ s4 s5 s6 s7 c4 c8 vdd gnd
Xxg c4 mode cin1 vdd gnd xg/nb xg/mb cgate
Xxhi a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 c8 vdd gnd xhi/c1b xhi/c3b xhi/c2b xhi/tb1
+ xhi/tb2 xhi/gb1 xhi/tb3 xhi/c1 xhi/gb2 xhi/c2 xhi/gb3 xhi/c3 xhi/xc/c4b cla4
Xxlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd gnd xlo/c1b xlo/c3b xlo/c2b xlo/tb1
+ xlo/tb2 xlo/gb1 xlo/tb3 xlo/c1 xlo/gb2 xlo/c2 xlo/gb3 xlo/c3 xlo/xc/c4b cla4
C0 xhi/gb3 cin1 0.06fF
C1 cin1 xg/nb 0.07fF
C2 xlo/xc/c4b c4 0.11fF
C3 xg/mb c4 0.11fF
C4 xg/nb c4 0.08fF
C5 cin1 xhi/c3b 0.06fF
C6 xlo/c2 c4 0.05fF
C7 xg/mb vdd -0.00fF
C8 xlo/c2 vdd 0.00fF
C9 xlo/tb1 c4 0.05fF
C10 xlo/c1 c4 0.56fF
C11 cin1 xhi/c3 0.06fF
C12 cin1 gnd 0.01fF
C13 cin1 vdd 2.53fF
C14 c4 xlo/gb1 0.05fF
C15 a4 cin1 0.18fF
C16 gnd c4 0.02fF
C17 c4 xlo/c2b 0.05fF
C18 xhi/tb3 cin1 0.06fF
C19 cin1 b4 0.18fF
C20 vdd c4 0.83fF
C21 xhi/c1b cin1 0.45fF
C22 gnd vdd 19.04fF
C23 xlo/c1b c4 0.05fF
C24 xlo/tb2 c4 0.05fF
C25 c4 xlo/gb2 0.05fF
C26 s3 Gnd 0.06fF
C27 s2 Gnd 0.06fF
C28 s1 Gnd -0.05fF
C29 s0 Gnd 0.06fF
C30 a0 Gnd 0.09fF
C31 b0 Gnd 0.09fF
C32 gnd Gnd 0.28fF
C33 c4 Gnd 0.42fF
C34 vdd Gnd 102.64fF
C35 cin Gnd 0.09fF
C36 b3 Gnd 0.09fF
C37 a3 Gnd 0.09fF
C38 b2 Gnd 0.09fF
C39 a2 Gnd 0.09fF
C40 b1 Gnd 0.09fF
C41 a1 Gnd 0.09fF
C42 s7 Gnd 0.06fF
C43 s6 Gnd 0.06fF
C44 s5 Gnd -0.03fF
C45 s4 Gnd 0.06fF
C46 a4 Gnd 0.09fF
C47 b4 Gnd 0.09fF
C48 c8 Gnd 0.03fF
C49 cin1 Gnd -1.17fF
C50 b7 Gnd 0.09fF
C51 a7 Gnd 0.09fF
C52 b6 Gnd 0.09fF
C53 a6 Gnd 0.09fF
C54 b5 Gnd 0.09fF
C55 a5 Gnd -0.01fF
C56 mode Gnd 0.09fF
.ends

