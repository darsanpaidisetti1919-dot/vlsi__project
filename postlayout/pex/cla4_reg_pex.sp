* NGSPICE file created from cla4_reg.ext - technology: scmos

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
C0 y a_6_44# 0.05fF
C1 b vdd 0.06fF
C2 y b 0.13fF
C3 b a_6_44# 0.06fF
C4 c vdd 0.06fF
C5 c y 0.05fF
C6 a vdd 0.06fF
C7 a a_6_44# 0.06fF
C8 y vdd 0.05fF
C9 a_6_44# vdd 0.23fF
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
C0 a y 0.09fF
C1 b vdd 0.06fF
C2 b y 0.16fF
C3 gnd y 0.05fF
C4 y vdd 0.02fF
C5 a vdd 0.06fF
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
C0 b tb 0.22fF
C1 a xt/a_17_44# 0.02fF
C2 vdd p 0.18fF
C3 xp/a_6_44# tb 0.01fF
C4 a b 0.12fF
C5 tb p 0.10fF
C6 xp/a_6_44# a 0.01fF
C7 a p 0.01fF
C8 tb vdd 0.92fF
C9 a vdd 0.14fF
C10 b xt/a_17_44# 0.01fF
C11 a tb 0.06fF
C12 xp/a_6_44# b 0.25fF
C13 b p 0.12fF
C14 pb p 0.01fF
C15 xp/a_6_44# p 0.02fF
C16 b vdd 0.11fF
C17 gnd Gnd 0.31fF
C18 tb Gnd 0.61fF
C19 b Gnd 0.60fF
C20 a Gnd 0.61fF
C21 vdd Gnd 0.57fF
C22 pb Gnd 0.09fF
C23 p Gnd 0.12fF
.ends

.subckt nand2 vdd gnd a b y a_17_10#
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.729p ps=3.42u
M1001 y b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=1.458p pd=6.84u as=1.134p ps=4.32u
M1002 vdd a y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0p ps=0u
C0 b vdd 0.06fF
C1 y vdd 0.09fF
C2 a vdd 0.06fF
C3 y b 0.13fF
C4 y a 0.06fF
C5 gnd Gnd 0.06fF
C6 y Gnd 0.14fF
C7 b Gnd 0.26fF
C8 a Gnd 0.23fF
C9 vdd Gnd 1.99fF
.ends

.subckt pg a b gb tb p pb vdd gnd xg_2/a_17_10# xg/a_17_10# xp/a_6_44#
Xxt_2 vdd gnd a b tb xt_2/a_17_44# nor2
Xxg_2 vdd gnd a b gb xg_2/a_17_10# nand2
Xxg vdd gnd a b gb xg/a_17_10# nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 xp/a_6_44# b 0.21fF
C1 b tb 0.44fF
C2 xp/a_6_44# p 0.02fF
C3 b gb 0.47fF
C4 p tb 0.10fF
C5 b xt_2/a_17_44# 0.02fF
C6 xp/a_6_44# tb 0.01fF
C7 a b 0.53fF
C8 b vdd 0.72fF
C9 xt/a_17_44# b 0.02fF
C10 a p 0.01fF
C11 p pb 0.01fF
C12 p vdd 0.19fF
C13 xp/a_6_44# a 0.01fF
C14 a tb 0.12fF
C15 tb vdd 1.54fF
C16 a gb 0.26fF
C17 vdd gb 1.04fF
C18 a xt_2/a_17_44# 0.02fF
C19 a vdd 0.46fF
C20 xt/a_17_44# a 0.02fF
C21 b p 0.12fF
C22 p Gnd 0.41fF
C23 pb Gnd 0.09fF
C24 gnd Gnd 0.33fF
C25 gb Gnd 0.28fF
C26 b Gnd 0.68fF
C27 a Gnd 0.68fF
C28 vdd Gnd 1.14fF
C29 tb Gnd 0.52fF
.ends

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 vdd y 0.02fF
C1 a y 0.07fF
C2 vdd a 0.06fF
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
C0 vdd a 0.02fF
C1 gnd a 0.07fF
C2 b cp 0.11fF
C3 vdd cp 0.20fF
C4 vdd b 0.02fF
C5 cn a 0.11fF
C6 b gnd 0.07fF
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
C0 a cn 0.11fF
C1 b gnd 0.07fF
C2 vdd cp 0.20fF
C3 gnd a 0.07fF
C4 b cp 0.11fF
C5 b vdd 0.02fF
C6 a vdd 0.02fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt dff d clk q vdd gnd cb ci m2 m1 s1 s1f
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
C0 clk vdd 0.15fF
C1 s1 ci 0.21fF
C2 s1f vdd 0.48fF
C3 ci cb 0.89fF
C4 ci m1 0.26fF
C5 m1f cb 0.11fF
C6 m2 s1 0.05fF
C7 q vdd 0.31fF
C8 m2 cb 0.29fF
C9 m1 m1f 0.21fF
C10 s1 vdd 2.67fF
C11 s1f q 0.14fF
C12 m2 m1 0.32fF
C13 vdd cb 2.04fF
C14 s1f s1 0.16fF
C15 ci m1f 0.13fF
C16 m1 vdd 1.97fF
C17 clk cb 0.24fF
C18 s1f cb 0.02fF
C19 m2 ci 0.35fF
C20 d cb 0.01fF
C21 ci vdd 1.18fF
C22 m2 m1f 0.20fF
C23 s1 q 0.24fF
C24 s1f ci 0.11fF
C25 ci d 0.01fF
C26 vdd m1f 0.85fF
C27 s1 cb 0.33fF
C28 m2 vdd 1.69fF
C29 m1 cb 0.52fF
C30 m1 Gnd 0.56fF
C31 d Gnd 0.09fF
C32 ci Gnd 0.20fF
C33 s1 Gnd 0.53fF
C34 gnd Gnd 0.32fF
C35 clk Gnd 0.57fF
C36 vdd Gnd 2.07fF
C37 s1f Gnd -0.51fF
C38 q Gnd 0.48fF
C39 m1f Gnd 0.34fF
C40 m2 Gnd -3.15fF
C41 cb Gnd 0.86fF
.ends

.subckt oai21 vdd gnd c a b y a_33_44# a_17_10#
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
C0 gnd a_17_10# 0.37fF
C1 a a_17_10# 0.06fF
C2 a y 0.13fF
C3 y a_17_10# 0.09fF
C4 c y 0.06fF
C5 b a_17_10# 0.06fF
C6 a vdd 0.06fF
C7 c vdd 0.06fF
C8 y b 0.12fF
C9 y vdd 0.11fF
C10 b vdd 0.06fF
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
C0 a_49_10# gnd 0.02fF
C1 a_17_10# a 0.01fF
C2 vdd a 0.13fF
C3 b a_49_10# 0.18fF
C4 gnd a 0.01fF
C5 b a_17_10# 0.01fF
C6 y vdd 0.07fF
C7 y a 0.11fF
C8 b vdd 0.13fF
C9 b a 0.06fF
C10 b gnd 0.64fF
C11 vdd a_49_44# 0.10fF
C12 a_49_44# a 0.09fF
C13 vdd c 0.06fF
C14 c a 0.00fF
C15 b a_49_44# 0.09fF
C16 y c 0.05fF
C17 b c 0.00fF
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
+ xa4/a_6_44# xo2/a_17_10# xa3/a_6_44# c4b xo2_2/a_17_10# g32 t32 xg32/a_33_44# xm/a_17_44#
+ xt32/a_17_44# g21
Xxo2 vdd gnd gb1 tb1 c1b c2 xo2/a_33_44# xo2/a_17_10# oai21
Xxi0 vdd gnd c0 c0b inv_5_10
Xxa3_2 vdd gnd t21 c1 g21 c3b xa3_2/a_6_44# aoi21
Xxi1 vdd gnd c1b c1 inv_5_10
Xxm_2 vdd gnd b0 a0 c0 c1b xm_2/a_17_44# xm_2/a_49_44# maj
Xxi2 vdd gnd c2 c2b inv_5_10
Xxi3 vdd gnd c3b c3 inv_5_10
Xxi4 vdd gnd c4b c4 inv_5_10
Xxa3 vdd gnd t21 c1 g21 c3b xa3/a_6_44# aoi21
Xxo2_2 vdd gnd gb1 tb1 c1b c2 xo2_2/a_33_44# xo2_2/a_17_10# oai21
Xxa4 vdd gnd t32 c2 g32 c4b xa4/a_6_44# aoi21
Xxt21 vdd gnd tb2 tb1 t21 xt21/a_17_44# nor2
Xxt32 vdd gnd tb3 tb2 t32 xt32/a_17_44# nor2
Xxg21 vdd gnd gb2 tb2 gb1 g21 xg21/a_33_44# xg21/a_17_10# oai21
Xxg32 vdd gnd gb3 tb3 gb2 g32 xg32/a_33_44# xg32/a_17_10# oai21
Xxm vdd gnd b0 a0 c0 c1b xm/a_17_44# xm/a_49_44# maj
Xxi3_2 vdd gnd c3b c3 inv_5_10
Xxi1_2 vdd gnd c1b c1 inv_5_10
C0 c0 xm_2/a_49_44# 0.01fF
C1 xg21/a_33_44# g21 0.02fF
C2 c3b vdd 1.40fF
C3 gb1 tb1 0.14fF
C4 xa4/a_6_44# c4b 0.03fF
C5 xg21/a_33_44# tb2 0.02fF
C6 xg32/a_33_44# gb2 0.01fF
C7 gb1 vdd 1.05fF
C8 gb2 c2 0.11fF
C9 tb2 xo2_2/a_33_44# 0.01fF
C10 g21 t21 0.06fF
C11 g21 c2 0.28fF
C12 c1b tb1 0.30fF
C13 xm/a_49_44# c0 0.01fF
C14 tb2 xt21/a_17_44# 0.01fF
C15 c1b vdd 1.62fF
C16 tb2 c2 0.45fF
C17 xg21/a_33_44# c2 0.01fF
C18 g21 xa3/a_6_44# 0.01fF
C19 g32 xa4/a_6_44# 0.01fF
C20 vdd tb1 0.58fF
C21 c0 a0 0.19fF
C22 c4b vdd 0.19fF
C23 xo2_2/a_33_44# c2 0.03fF
C24 g21 xa3_2/a_6_44# 0.01fF
C25 vdd tb3 0.13fF
C26 xm/a_49_44# a0 0.02fF
C27 xg32/a_33_44# c2 0.01fF
C28 c1b b0 0.06fF
C29 c1 g21 0.25fF
C30 xa4/a_6_44# t32 0.07fF
C31 c1b xo2/a_33_44# 0.01fF
C32 xm_2/a_17_44# a0 0.02fF
C33 g21 c3b 0.41fF
C34 xt32/a_17_44# tb2 0.01fF
C35 t21 xa3/a_6_44# 0.02fF
C36 xo2/a_33_44# tb1 0.01fF
C37 vdd b0 0.16fF
C38 g32 c4b 0.05fF
C39 gb1 g21 0.49fF
C40 xm/a_17_44# b0 0.02fF
C41 g32 tb3 0.17fF
C42 g32 vdd 0.58fF
C43 t21 xa3_2/a_6_44# 0.01fF
C44 tb2 gb1 0.17fF
C45 c1 t21 0.14fF
C46 c2 c2b 0.01fF
C47 c4b t32 0.06fF
C48 g21 c1b 0.11fF
C49 xg21/a_33_44# gb1 0.01fF
C50 t32 vdd 1.51fF
C51 xt32/a_17_44# c2 0.01fF
C52 tb2 c1b 0.11fF
C53 c3b t21 0.08fF
C54 c1 xa3/a_6_44# 0.12fF
C55 c0 c1b 0.23fF
C56 gb2 tb3 0.06fF
C57 gb2 vdd 0.59fF
C58 g21 tb1 0.16fF
C59 xa4/a_6_44# c2 0.26fF
C60 gb1 c2 0.30fF
C61 g21 vdd 2.66fF
C62 c1 xa3_2/a_6_44# 0.29fF
C63 tb2 tb1 0.11fF
C64 xo2_2/a_33_44# c1b 0.01fF
C65 c3b xa3/a_6_44# 0.07fF
C66 tb2 vdd 0.34fF
C67 g32 t32 0.21fF
C68 c1b c2 0.33fF
C69 c0 vdd 1.90fF
C70 c3b xa3_2/a_6_44# 0.07fF
C71 xo2_2/a_33_44# tb1 0.01fF
C72 c1b a0 0.21fF
C73 c1 c3b 0.39fF
C74 gb2 g32 0.18fF
C75 c3b c3 0.18fF
C76 xt21/a_17_44# tb1 0.01fF
C77 t21 tb1 0.06fF
C78 c2 tb1 0.25fF
C79 c4b c2 0.33fF
C80 xg32/a_33_44# tb3 0.02fF
C81 c4 c4b 0.01fF
C82 t21 vdd 0.24fF
C83 c2 tb3 0.09fF
C84 vdd c2 0.67fF
C85 gb2 t32 0.05fF
C86 tb2 xo2/a_33_44# 0.01fF
C87 c0 b0 0.06fF
C88 vdd a0 0.23fF
C89 c1 c1b 0.27fF
C90 xm/a_17_44# a0 0.01fF
C91 xm/a_49_44# b0 0.02fF
C92 tb2 t32 0.12fF
C93 gb2 g21 0.07fF
C94 xm_2/a_17_44# b0 0.01fF
C95 c3b c1b 0.11fF
C96 xg32/a_33_44# g32 0.02fF
C97 c4b c2b 0.01fF
C98 c0 c0b 0.01fF
C99 xo2/a_33_44# c2 0.04fF
C100 g32 c2 0.12fF
C101 gb2 tb2 0.06fF
C102 c1 vdd 0.70fF
C103 gb1 c1b 0.05fF
C104 b0 a0 0.20fF
C105 vdd c3 0.28fF
C106 tb2 g21 0.18fF
C107 xt32/a_17_44# tb3 0.01fF
C108 t32 c2 0.37fF
C109 a0 Gnd 0.59fF
C110 b0 Gnd 0.45fF
C111 g32 Gnd 0.61fF
C112 gb3 Gnd 0.09fF
C113 gb2 Gnd 0.49fF
C114 tb3 Gnd 0.13fF
C115 gb1 Gnd 0.39fF
C116 tb2 Gnd 0.60fF
C117 t32 Gnd 0.35fF
C118 c4b Gnd 0.29fF
C119 c3b Gnd 0.36fF
C120 g21 Gnd 0.15fF
C121 c1 Gnd 0.68fF
C122 t21 Gnd 0.61fF
C123 gnd Gnd 0.32fF
C124 c4 Gnd 0.09fF
C125 vdd Gnd 3.76fF
C126 c3 Gnd -0.51fF
C127 c2b Gnd 0.09fF
C128 c2 Gnd 0.62fF
C129 c0 Gnd 0.31fF
C130 c0b Gnd 0.09fF
C131 c1b Gnd 0.45fF
C132 tb1 Gnd 0.88fF
.ends

.subckt aoi22 vdd gnd a b d c y a_6_44# a_17_10# a_49_10#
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
C0 b vdd 0.06fF
C1 c vdd 0.06fF
C2 d vdd 0.06fF
C3 a_6_44# y 0.09fF
C4 a_6_44# vdd 0.09fF
C5 a a_6_44# 0.06fF
C6 y vdd 0.05fF
C7 b a_6_44# 0.06fF
C8 c a_6_44# 0.06fF
C9 a_6_44# d 0.06fF
C10 a vdd 0.06fF
C11 b y 0.07fF
C12 y d 0.12fF
C13 gnd Gnd 0.12fF
C14 y Gnd 0.12fF
C15 c Gnd 0.26fF
C16 d Gnd 0.26fF
C17 b Gnd 0.26fF
C18 a Gnd 0.23fF
C19 vdd Gnd 3.31fF
C20 a_6_44# Gnd 0.00fF
.ends

.subckt sum pb cb p c s vdd gnd xx/a_17_10# xx/a_49_10# xx/a_6_44#
Xxx vdd gnd pb cb c p s xx/a_6_44# xx/a_17_10# xx/a_49_10# aoi22
C0 gnd Gnd 0.26fF
C1 s Gnd 0.09fF
C2 p Gnd 0.09fF
C3 c Gnd 0.09fF
C4 cb Gnd 0.09fF
C5 pb Gnd 0.09fF
C6 vdd Gnd 0.32fF
.ends

.subckt cla4_reg_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd gnd
Xxpg0 ar0 br0 xpg0/tb p0 pb0 vdd gnd xpg0/xt/a_17_44# xpg0/xp/a_6_44# pg0
Xxpg1 ar1 br1 gb1 tb1 p1 pb1 vdd gnd xpg1/xg_2/a_17_10# xpg1/xg/a_17_10# xpg1/xp/a_6_44#
+ pg
Xxpg2 ar2 br2 gb2 tb2 p2 pb2 vdd gnd xpg2/xg_2/a_17_10# xpg2/xg/a_17_10# xpg2/xp/a_6_44#
+ pg
Xxpg3 ar3 br3 gb3 tb3 p3 pb3 vdd gnd xpg3/xg_2/a_17_10# xpg3/xg/a_17_10# xpg3/xp/a_6_44#
+ pg
Xxfs0 s0 clk qs0 vdd gnd xfs0/cb xfs0/ci xfs0/m2 xfs0/m1 xfs0/xt4/b xfs0/s1f dff
Xxc ar0 br0 cr gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa4/a_6_44#
+ xc/xo2/a_17_10# xc/xa3/a_6_44# xc/c4b xc/xo2_2/a_17_10# xc/g32 xc/t32 xc/xg32/a_33_44#
+ xc/xm/a_17_44# xc/xt32/a_17_44# xc/g21 carry4
Xxfs1 s1 clk qs1 vdd gnd xfs1/cb xfs1/ci xfs1/m2 xfs1/m1 xfs1/xt4/b xfs1/s1f dff
Xxfs3 s3 clk qs3 vdd gnd xfs3/cb xfs3/ci xfs3/m2 xfs3/m1 xfs3/xt4/b xfs3/s1f dff
Xxfs2 s2 clk qs2 vdd gnd xfs2/cb xfs2/ci xfs2/m2 xfs2/m1 xfs2/xt4/b xfs2/s1f dff
Xxfc0 c0 clk cr vdd gnd xfc0/cb xfc0/ci xfc0/m2 xfc0/m1 xfc0/xt4/b xfc0/s1f dff
Xxs0 pb0 c0b p0 cr s0 vdd gnd xs0/xx/a_17_10# xs0/xx/a_49_10# xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_17_10# xs1/xx/a_49_10# xs1/xx/a_6_44# sum
Xxfb0 b0 clk br0 vdd gnd xfb0/cb xfb0/ci xfb0/m2 xfb0/m1 xfb0/xt4/b xfb0/s1f dff
Xxfb1 b1 clk br1 vdd gnd xfb1/cb xfb1/ci xfb1/m2 xfb1/m1 xfb1/xt4/b xfb1/s1f dff
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_17_10# xs2/xx/a_49_10# xs2/xx/a_6_44# sum
Xxfa0 a0 clk ar0 vdd gnd xfa0/cb xfa0/ci xfa0/m2 xfa0/m1 xfa0/xt4/b xfa0/s1f dff
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_17_10# xs3/xx/a_49_10# xs3/xx/a_6_44# sum
Xxfb2 b2 clk br2 vdd gnd xfb2/cb xfb2/ci xfb2/m2 xfb2/m1 xfb2/xt4/b xfb2/s1f dff
Xxfa1 a1 clk ar1 vdd gnd xfa1/cb xfa1/ci xfa1/m2 xfa1/m1 xfa1/xt4/b xfa1/s1f dff
Xxfa3 a3 clk ar3 vdd gnd xfa3/cb xfa3/ci xfa3/m2 xfa3/m1 xfa3/xt4/b xfa3/s1f dff
Xxfc4 c4 clk qc4 vdd gnd xfc4/cb xfc4/ci xfc4/m2 xfc4/m1 xfc4/xt4/b xfc4/s1f dff
Xxfb3 b3 clk br3 vdd gnd xfb3/cb xfb3/ci xfb3/m2 xfb3/m1 xfb3/xt4/b xfb3/s1f dff
Xxfa2 a2 clk ar2 vdd gnd xfa2/cb xfa2/ci xfa2/m2 xfa2/m1 xfa2/xt4/b xfa2/s1f dff
C0 xs1/xx/a_6_44# c1b 0.01fF
C1 c4 gb1 0.05fF
C2 clk ar1 0.14fF
C3 ar3 c3b 0.05fF
C4 gb1 ar1 0.05fF
C5 br2 p2 0.13fF
C6 p3 xs3/xx/a_6_44# 0.07fF
C7 clk xfs2/cb 0.03fF
C8 tb1 c2b 0.05fF
C9 br3 c3 0.12fF
C10 c1 c1b 0.11fF
C11 clk c1 0.06fF
C12 pb3 c3 0.11fF
C13 p0 vdd 0.45fF
C14 br0 cr 0.05fF
C15 br1 vdd 0.52fF
C16 ar3 ar0 0.05fF
C17 gb1 c1 0.57fF
C18 p2 gb2 0.11fF
C19 clk xfs1/m2 0.22fF
C20 clk xfs2/m2 0.21fF
C21 c0b xs0/xx/a_6_44# 0.07fF
C22 br3 c0b 0.12fF
C23 ar2 xfb2/s1f 0.06fF
C24 clk xfc4/cb 0.03fF
C25 ar2 c2b 0.05fF
C26 pb3 c0b 0.05fF
C27 xpg0/tb vdd -0.02fF
C28 tb1 vdd 0.05fF
C29 tb3 c3 0.05fF
C30 s0 vdd 0.59fF
C31 clk xfb1/m2 0.21fF
C32 s2 c2 0.94fF
C33 ar3 xfa3/s1f 0.08fF
C34 p1 s1 0.12fF
C35 vdd c3b 0.26fF
C36 clk xfa1/m2 0.21fF
C37 br2 xfb2/s1f 0.08fF
C38 br2 c2b 0.05fF
C39 vdd xfb1/s1f -0.00fF
C40 tb3 c0b 0.29fF
C41 br3 gnd 0.02fF
C42 c2 pb1 0.05fF
C43 ar2 vdd 0.66fF
C44 xs3/xx/a_6_44# c3b 0.07fF
C45 c2b gb2 0.11fF
C46 p3 c3b 0.05fF
C47 vdd ar0 0.71fF
C48 cr c3 0.05fF
C49 xc/t32 xc/xa4/a_6_44# 0.00fF
C50 s2 tb2 0.05fF
C51 clk br3 0.28fF
C52 xpg0/tb p0 0.09fF
C53 br2 vdd 0.51fF
C54 s2 xfs2/ci 0.11fF
C55 xs3/xx/a_6_44# ar0 0.01fF
C56 p0 s0 0.15fF
C57 br0 gb3 0.05fF
C58 c4 xc/c4b 0.11fF
C59 clk xc/xo2/a_17_10# 0.01fF
C60 clk xfc0/cb 0.03fF
C61 p3 ar0 0.11fF
C62 tb2 pb1 0.11fF
C63 c0b cr 0.30fF
C64 clk xfb2/m2 0.22fF
C65 c2 c1b 0.22fF
C66 vdd gb2 0.07fF
C67 vdd xfa3/s1f -0.00fF
C68 clk c2 0.07fF
C69 br1 xfb1/s1f 0.14fF
C70 tb3 c1b 0.05fF
C71 c2 gb1 0.05fF
C72 clk tb3 0.06fF
C73 xfs3/ci s3 0.11fF
C74 br1 ar2 0.12fF
C75 tb3 xc/g32 0.14fF
C76 pb2 tb2 0.11fF
C77 c4 c2b 0.05fF
C78 tb3 gb1 0.05fF
C79 clk xfa0/cb 0.03fF
C80 c2b ar1 0.71fF
C81 gnd cr 0.01fF
C82 clk xfs0/cb 0.03fF
C83 ar3 xfa3/xt4/b 0.05fF
C84 xfa1/xt4/b ar1 0.05fF
C85 xfb2/xt4/b vdd -0.02fF
C86 tb2 c1b 0.05fF
C87 br1 br2 0.12fF
C88 c2b c1 0.05fF
C89 xfa0/xt4/b br0 0.06fF
C90 clk tb2 0.06fF
C91 tb2 gb1 0.05fF
C92 cr c1b 0.11fF
C93 c4 vdd 0.73fF
C94 gb3 c3 0.05fF
C95 clk cr 0.16fF
C96 br1 gb2 0.05fF
C97 vdd ar1 0.64fF
C98 xfs1/cb s1 0.07fF
C99 xpg0/xt/a_17_44# ar0 0.00fF
C100 cr xfc0/s1f 0.14fF
C101 c3b ar0 0.05fF
C102 c2 xc/xg32/a_33_44# -0.00fF
C103 br3 xfb3/s1f 0.08fF
C104 xpg0/xp/a_6_44# p0 0.06fF
C105 clk xfb2/cb 0.03fF
C106 tb3 xc/xg32/a_33_44# 0.00fF
C107 clk xfa2/m2 0.21fF
C108 c0b gb3 0.05fF
C109 vdd c1 0.43fF
C110 s3 vdd 0.59fF
C111 tb1 gb2 0.05fF
C112 ar2 br2 0.71fF
C113 p2 c2 0.05fF
C114 vdd xfa3/xt4/b -0.02fF
C115 br3 ar3 0.06fF
C116 s3 xs3/xx/a_6_44# 0.09fF
C117 p2 xpg2/xp/a_6_44# 0.06fF
C118 ar2 xpg1/xg_2/a_17_10# 0.01fF
C119 p3 s3 0.11fF
C120 ar3 xfc0/cb 0.07fF
C121 ar2 gb2 0.05fF
C122 br1 ar1 0.05fF
C123 vdd xfb0/xt4/b -0.02fF
C124 xc/t32 vdd -0.06fF
C125 p1 pb1 0.16fF
C126 clk xfb3/m2 0.21fF
C127 ar3 tb3 0.05fF
C128 p2 tb2 0.41fF
C129 gb3 c1b 0.05fF
C130 tb1 c4 0.62fF
C131 br2 gb2 0.85fF
C132 clk gb3 0.06fF
C133 tb1 ar1 0.06fF
C134 gb3 xc/g32 0.15fF
C135 br3 xpg3/xg/a_17_10# 0.01fF
C136 gb3 gb1 0.05fF
C137 ar2 xfb2/xt4/b 0.06fF
C138 c2b c2 0.43fF
C139 xfb1/xt4/b vdd -0.02fF
C140 br3 vdd 0.55fF
C141 tb1 c1 0.05fF
C142 pb3 vdd 0.65fF
C143 ar3 c0 0.01fF
C144 p1 c1b 0.05fF
C145 br2 xfb2/xt4/b 0.05fF
C146 ar2 ar1 0.12fF
C147 ar3 cr 0.05fF
C148 s3 c3b 0.16fF
C149 s0 xs0/xx/a_17_10# 0.00fF
C150 c1 c3b 0.10fF
C151 xs3/xx/a_6_44# pb3 0.07fF
C152 p3 br3 0.02fF
C153 vdd c2 0.42fF
C154 p3 pb3 0.21fF
C155 c2b tb2 0.11fF
C156 gnd s1 -0.00fF
C157 tb3 vdd 0.24fF
C158 br2 ar1 0.12fF
C159 s3 ar0 0.08fF
C160 c4 gb2 0.31fF
C161 p0 xs0/xx/a_6_44# 0.07fF
C162 s1 c1b 1.12fF
C163 gb2 ar1 0.12fF
C164 br1 xfb1/xt4/b 0.12fF
C165 p3 tb3 0.09fF
C166 br0 c3 0.99fF
C167 clk s1 0.14fF
C168 vdd tb2 0.24fF
C169 gb2 c1 0.05fF
C170 s2 xs2/xx/a_6_44# 0.09fF
C171 vdd cr 0.63fF
C172 clk xfa0/m2 0.22fF
C173 c0b br0 0.05fF
C174 br1 c2 0.11fF
C175 xs0/xx/a_6_44# s0 0.09fF
C176 ar3 gb3 0.05fF
C177 br3 c3b 0.12fF
C178 p3 cr 0.37fF
C179 pb3 c3b 0.11fF
C180 clk xfs3/cb 0.03fF
C181 c4 ar1 0.06fF
C182 tb1 c2 0.05fF
C183 gnd br0 0.03fF
C184 tb3 tb1 0.05fF
C185 pb2 xs2/xx/a_6_44# 0.07fF
C186 br3 xfa0/m1 0.06fF
C187 br3 ar0 0.12fF
C188 clk xfc0/m2 0.21fF
C189 br1 tb2 0.05fF
C190 pb3 ar0 0.11fF
C191 p0 cr 0.05fF
C192 tb3 c3b 0.05fF
C193 c1 ar1 0.05fF
C194 s0 xfs0/cb 0.07fF
C195 clk xfs1/cb 0.03fF
C196 xs1/xx/a_6_44# c1 0.07fF
C197 ar2 c2 0.05fF
C198 br0 c1b 0.00fF
C199 clk br0 0.06fF
C200 tb1 tb2 0.05fF
C201 xfc4/cb c4 0.07fF
C202 c0b c3 0.05fF
C203 tb3 ar0 0.05fF
C204 clk xc/g21 0.06fF
C205 vdd gb3 0.42fF
C206 br2 c2 0.05fF
C207 s0 cr 0.25fF
C208 clk xfa2/cb 0.03fF
C209 xfc0/xt4/b vdd -0.02fF
C210 cr c3b 0.05fF
C211 ar2 tb2 0.05fF
C212 xc/t32 ar1 0.36fF
C213 c2 gb2 0.11fF
C214 tb3 gb2 0.05fF
C215 vdd xfa2/xt4/b -0.02fF
C216 p1 vdd 0.45fF
C217 cr ar0 0.96fF
C218 s2 gnd 0.01fF
C219 br2 tb2 0.05fF
C220 xfa0/s1f br0 0.06fF
C221 pb0 vdd 0.65fF
C222 s1 c2b 0.14fF
C223 xc/xm/a_17_44# br0 0.00fF
C224 c3 c1b 0.05fF
C225 xfb3/xt4/b vdd -0.02fF
C226 xfa0/xt4/b vdd -0.02fF
C227 tb2 gb2 1.35fF
C228 p2 xs2/xx/a_6_44# 0.07fF
C229 clk s2 0.14fF
C230 c4 c2 0.08fF
C231 s2 gb1 0.12fF
C232 tb3 c4 0.05fF
C233 c2 ar1 0.12fF
C234 tb1 gb3 0.05fF
C235 s1 vdd 0.57fF
C236 tb3 ar1 0.05fF
C237 br3 xfa0/ci 0.17fF
C238 br1 p1 0.02fF
C239 pb0 p0 0.21fF
C240 gb3 c3b 0.05fF
C241 ar3 br0 0.05fF
C242 c2 c1 0.05fF
C243 xpg3/xp/a_6_44# p3 0.06fF
C244 clk gnd 0.05fF
C245 tb3 c1 0.05fF
C246 c4 tb2 0.12fF
C247 tb1 p1 0.41fF
C248 tb2 ar1 1.04fF
C249 gb3 ar0 0.05fF
C250 c2b xs2/xx/a_6_44# 0.07fF
C251 clk c1b 0.06fF
C252 gb1 c1b 0.60fF
C253 tb2 c1 0.05fF
C254 clk gb1 0.09fF
C255 xc/t32 c2 -0.00fF
C256 ar2 xfa2/xt4/b 0.05fF
C257 xc/xa3/a_6_44# c1 0.02fF
C258 s3 cr 0.05fF
C259 tb3 xc/t32 0.05fF
C260 gb3 gb2 0.05fF
C261 s2 p2 0.06fF
C262 xfb0/s1f br0 0.08fF
C263 tb1 s1 0.12fF
C264 vdd br0 0.61fF
C265 clk xfb3/cb 0.03fF
C266 ar3 c3 0.05fF
C267 xc/xt32/a_17_44# tb2 0.00fF
C268 vdd xc/g21 -0.02fF
C269 xfa0/xt4/b ar0 0.05fF
C270 xs3/xx/a_6_44# br0 0.01fF
C271 xc/t32 tb2 0.10fF
C272 p3 br0 0.11fF
C273 br3 tb3 0.12fF
C274 vdd xfa1/s1f -0.00fF
C275 ar3 c0b 0.08fF
C276 p1 gb2 0.20fF
C277 p2 pb2 0.21fF
C278 br3 xfa0/cb 0.06fF
C279 xs3/xx/a_49_10# ar0 0.01fF
C280 c4 gb3 0.05fF
C281 xfs1/xt4/b ar1 0.06fF
C282 tb3 c2 0.05fF
C283 gb3 ar1 0.20fF
C284 s2 c2b 0.80fF
C285 p0 br0 0.02fF
C286 ar3 gnd 0.01fF
C287 xs0/xx/a_6_44# cr 0.07fF
C288 c2b pb1 0.16fF
C289 br3 cr 0.12fF
C290 vdd c3 0.52fF
C291 gb3 c1 0.05fF
C292 pb3 cr 0.11fF
C293 s1 gb2 0.12fF
C294 xpg0/tb br0 0.02fF
C295 c2 tb2 0.16fF
C296 xs3/xx/a_6_44# c3 0.07fF
C297 s2 vdd 0.59fF
C298 clk ar3 0.44fF
C299 tb3 tb2 0.05fF
C300 xs1/xx/a_6_44# p1 0.07fF
C301 c0b vdd 0.51fF
C302 p3 c3 0.05fF
C303 xpg0/xt/a_17_44# br0 0.00fF
C304 c4 xfc4/ci 0.05fF
C305 br0 c3b 0.05fF
C306 tb3 cr 0.05fF
C307 vdd pb1 0.65fF
C308 ar3 xfc0/m1 0.01fF
C309 p1 c1 0.05fF
C310 c2b c1b 0.05fF
C311 xc/t32 gb3 0.05fF
C312 br0 ar0 1.10fF
C313 gnd vdd 0.25fF
C314 c2b gb1 0.05fF
C315 pb2 vdd 0.65fF
C316 s1 ar1 0.12fF
C317 xs1/xx/a_6_44# s1 0.08fF
C318 p0 c0b 0.05fF
C319 br1 s2 0.05fF
C320 vdd c1b 0.22fF
C321 br3 gb3 0.32fF
C322 s1 c1 0.35fF
C323 clk vdd 2.88fF
C324 vdd xc/g32 -0.00fF
C325 s1 xfs1/ci 0.05fF
C326 vdd gb1 0.07fF
C327 vdd xfc0/s1f -0.00fF
C328 xfs1/s1f ar1 0.06fF
C329 c3b c3 1.13fF
C330 clk xfc4/m2 0.22fF
C331 c0b s0 0.85fF
C332 c2 gb3 0.05fF
C333 br1 gnd 0.01fF
C334 tb1 pb1 0.11fF
C335 tb3 gb3 1.40fF
C336 c0b c3b 0.05fF
C337 vdd xfa2/s1f -0.00fF
C338 c3 ar0 0.05fF
C339 pb0 xs0/xx/a_6_44# 0.07fF
C340 ar2 s2 0.05fF
C341 br3 xfb3/xt4/b 0.05fF
C342 xfs3/cb s3 0.41fF
C343 p2 c2b 0.12fF
C344 gnd s0 0.01fF
C345 clk br1 0.16fF
C346 xfa0/s1f vdd -0.00fF
C347 c0b ar0 0.05fF
C348 gb3 tb2 0.05fF
C349 br1 gb1 0.41fF
C350 s2 br2 0.05fF
C351 c4 xc/g21 0.06fF
C352 cr gb3 0.41fF
C353 tb1 c1b 0.05fF
C354 xc/c4b c2b 0.05fF
C355 clk tb1 0.06fF
C356 ar2 gnd 0.03fF
C357 s3 br0 0.67fF
C358 clk xfb0/cb 0.03fF
C359 ar2 pb2 0.11fF
C360 xpg1/xp/a_6_44# p1 0.06fF
C361 p2 vdd 0.45fF
C362 ar3 xfc0/ci 0.07fF
C363 xfa1/s1f ar1 0.08fF
C364 tb1 gb1 0.05fF
C365 xfc0/xt4/b cr 0.12fF
C366 s2 gb2 0.05fF
C367 xfb3/s1f vdd -0.00fF
C368 c3b c1b 0.55fF
C369 gnd ar0 0.01fF
C370 c1 xc/g21 0.05fF
C371 gb2 pb1 0.11fF
C372 s1 c2 0.03fF
C373 br2 gnd 0.01fF
C374 s1 xs1/xx/a_17_10# 0.00fF
C375 br2 pb2 0.11fF
C376 clk xfb1/cb 0.03fF
C377 clk xfa3/cb 0.03fF
C378 clk ar2 0.14fF
C379 ar2 gb1 0.12fF
C380 c1b ar0 0.13fF
C381 ar3 vdd 0.61fF
C382 clk ar0 0.08fF
C383 xfb0/xt4/b br0 0.05fF
C384 clk xfa3/m2 0.21fF
C385 pb2 gb2 0.11fF
C386 clk br2 0.08fF
C387 br2 gb1 0.33fF
C388 vdd xfb2/s1f -0.00fF
C389 s1 tb2 0.12fF
C390 vdd c2b 0.65fF
C391 ar2 xfa2/s1f 0.08fF
C392 gb2 c1b 0.05fF
C393 s3 c3 0.31fF
C394 xc/xo2_2/a_17_10# c4 0.01fF
C395 vdd xfa1/xt4/b -0.02fF
C396 s2 xfs2/cb 0.41fF
C397 br3 br0 0.12fF
C398 gb1 gb2 0.05fF
C399 pb1 ar1 0.11fF
C400 xs1/xx/a_6_44# pb1 0.07fF
C401 pb3 br0 0.11fF
C402 s3 c0b 0.37fF
C403 gnd c4 0.01fF
C404 vdd xfb0/s1f -0.00fF
C405 xfa0/s1f ar0 0.08fF
C406 clk xfa1/cb 0.03fF
C407 gnd ar1 0.03fF
C408 xc/xm/a_17_44# ar0 0.00fF
C409 c2 xs2/xx/a_6_44# 0.07fF
C410 tb3 br0 0.05fF
C411 ar2 p2 0.11fF
C412 c4 c1b 0.12fF
C413 br1 c2b 0.05fF
C414 p3 vdd 0.45fF
C415 s3 gnd 0.01fF
C416 clk c4 0.14fF
C417 c1b ar1 0.05fF
C418 xfs0/ci s0 0.05fF
C419 a2 Gnd 0.09fF
C420 gnd Gnd 0.28fF
C421 clk Gnd 0.89fF
C422 b3 Gnd 0.09fF
C423 qc4 Gnd 0.09fF
C424 a3 Gnd 0.09fF
C425 a1 Gnd 0.09fF
C426 b2 Gnd 0.09fF
C427 pb3 Gnd 0.93fF
C428 a0 Gnd -0.08fF
C429 ar0 Gnd 0.72fF
C430 pb2 Gnd 0.83fF
C431 b1 Gnd 0.09fF
C432 b0 Gnd -0.08fF
C433 br0 Gnd 0.36fF
C434 s1 Gnd 0.31fF
C435 pb1 Gnd 1.93fF
C436 s0 Gnd -0.67fF
C437 c0b Gnd -1.79fF
C438 pb0 Gnd 0.87fF
C439 c0 Gnd -0.08fF
C440 s2 Gnd 1.00fF
C441 qs2 Gnd 0.09fF
C442 s3 Gnd 0.96fF
C443 qs3 Gnd 0.09fF
C444 vdd Gnd 16.01fF
C445 qs1 Gnd 0.09fF
C446 gb2 Gnd 0.51fF
C447 gb1 Gnd 0.25fF
C448 tb2 Gnd 0.61fF
C449 c3b Gnd 0.38fF
C450 c1 Gnd 0.35fF
C451 c4 Gnd 0.48fF
C452 c3 Gnd 0.46fF
C453 c2b Gnd 0.90fF
C454 c2 Gnd 1.05fF
C455 cr Gnd 0.71fF
C456 c1b Gnd -1.76fF
C457 qs0 Gnd 0.09fF
C458 p3 Gnd 0.90fF
C459 gb3 Gnd 0.83fF
C460 br3 Gnd -1.18fF
C461 ar3 Gnd 2.04fF
C462 tb3 Gnd 0.97fF
C463 p2 Gnd 0.80fF
C464 br2 Gnd 0.51fF
C465 ar2 Gnd 0.42fF
C466 p1 Gnd 0.53fF
C467 br1 Gnd 1.14fF
C468 ar1 Gnd -1.17fF
C469 tb1 Gnd 0.31fF
C470 p0 Gnd 0.35fF
.ends

