* simd_power_post_m1.sp : post-layout average power of the SIMD adder in mode 1 (simd8_pex, two 4-bit adders, carry stopped by the gating cell)
* 11 random vectors, one every 1400 ps (same for all three decks); power = -avg i(Vdd) * 1.8 V over 10 cycles
.include ../../02_spice/lib/common.sp
.include ../load_inv.sp
.include ../pex/simd8_pex.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 1.8 2375p 1.8 2425p 0 3775p 0 3825p 1.8 6575p 1.8 6625p 0 9375p 0 9425p 1.8 13575p 1.8 13625p 0 14975p 0 15025p 1.8)
Va1 a1 0 PWL(0 0 3775p 0 3825p 1.8 14975p 1.8 15025p 0)
Va2 a2 0 PWL(0 1.8 2375p 1.8 2425p 0 6575p 0 6625p 1.8 10775p 1.8 10825p 0 12175p 0 12225p 1.8)
Va3 a3 0 PWL(0 0 2375p 0 2425p 1.8 5175p 1.8 5225p 0 7975p 0 8025p 1.8 12175p 1.8 12225p 0 14975p 0 15025p 1.8)
Va4 a4 0 PWL(0 0 2375p 0 2425p 1.8 7975p 1.8 8025p 0 9375p 0 9425p 1.8 10775p 1.8 10825p 0 12175p 0 12225p 1.8)
Va5 a5 0 PWL(0 1.8 2375p 1.8 2425p 0 3775p 0 3825p 1.8 5175p 1.8 5225p 0 7975p 0 8025p 1.8 10775p 1.8 10825p 0)
Va6 a6 0 PWL(0 0 6575p 0 6625p 1.8 7975p 1.8 8025p 0 10775p 0 10825p 1.8 12175p 1.8 12225p 0 13575p 0 13625p 1.8 14975p 1.8 15025p 0)
Va7 a7 0 PWL(0 1.8 2375p 1.8 2425p 0 3775p 0 3825p 1.8 5175p 1.8 5225p 0 6575p 0 6625p 1.8 7975p 1.8 8025p 0 10775p 0 10825p 1.8 12175p 1.8 12225p 0 13575p 0 13625p 1.8)
Vb0 b0 0 PWL(0 1.8 5175p 1.8 5225p 0 6575p 0 6625p 1.8 9375p 1.8 9425p 0 10775p 0 10825p 1.8 12175p 1.8 12225p 0 13575p 0 13625p 1.8 14975p 1.8 15025p 0)
Vb1 b1 0 PWL(0 0 6575p 0 6625p 1.8 7975p 1.8 8025p 0 9375p 0 9425p 1.8 10775p 1.8 10825p 0)
Vb2 b2 0 PWL(0 1.8 6575p 1.8 6625p 0 12175p 0 12225p 1.8 13575p 1.8 13625p 0 14975p 0 15025p 1.8)
Vb3 b3 0 PWL(0 1.8 2375p 1.8 2425p 0 3775p 0 3825p 1.8 6575p 1.8 6625p 0 7975p 0 8025p 1.8 9375p 1.8 9425p 0 10775p 0 10825p 1.8 12175p 1.8 12225p 0 13575p 0 13625p 1.8)
Vb4 b4 0 PWL(0 0 3775p 0 3825p 1.8 5175p 1.8 5225p 0 7975p 0 8025p 1.8 12175p 1.8 12225p 0 14975p 0 15025p 1.8)
Vb5 b5 0 PWL(0 0 2375p 0 2425p 1.8 3775p 1.8 3825p 0 5175p 0 5225p 1.8 7975p 1.8 8025p 0 9375p 0 9425p 1.8 10775p 1.8 10825p 0)
Vb6 b6 0 PWL(0 1.8 2375p 1.8 2425p 0 7975p 0 8025p 1.8 10775p 1.8 10825p 0 12175p 0 12225p 1.8)
Vb7 b7 0 PWL(0 0 7975p 0 8025p 1.8 9375p 1.8 9425p 0)
Vcin cin 0 PWL(0 1.8 2375p 1.8 2425p 0 5175p 0 5225p 1.8 6575p 1.8 6625p 0 12175p 0 12225p 1.8 13575p 1.8 13625p 0)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin vdd s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd 0 simd8_pex
Xls0 s0 ls0 vdd inv wn=10 wp=20
Xls1 s1 ls1 vdd inv wn=10 wp=20
Xls2 s2 ls2 vdd inv wn=10 wp=20
Xls3 s3 ls3 vdd inv wn=10 wp=20
Xls4 s4 ls4 vdd inv wn=10 wp=20
Xls5 s5 ls5 vdd inv wn=10 wp=20
Xls6 s6 ls6 vdd inv wn=10 wp=20
Xls7 s7 ls7 vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
Xlc8 c8 lc8 vdd inv wn=10 wp=20
.tran 1p 16733p 0 2p
.meas tran ivdd avg i(Vdd) from=2400p to=16400p
.meas tran pavg param='-ivdd*1.8'
.control
run
.endc
.end
