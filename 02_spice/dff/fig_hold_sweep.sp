* fig_hold_sweep.sp : dff_hold.sp with pol=0 (0 captured, D rises after the edge, worst hold) for the tcq against th sweep
* pol=1: a 1 is captured and D falls after the edge. pol=0: a 0 is captured and D rises after the edge.
.include ../lib/common.sp
.include ../lib/dff.sp
.param th=300p
.param pol=0
.param wo=1
.param nl=1
.param va={(1-pol)*SUPPLY}
.param vb={pol*SUPPLY}
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 {va} 1.975n {va} 2.025n {vb} {3n+th-25p} {vb} {3n+th+25p} {va})
Xdut d clk q vdd dff wo={wo}
Xload q ql vdd inv wn=10 wp=20 m={nl}
.tran 1p 4.2n 0 2p
.control
setplot new
set sp = $curplot
compose th start=16p stop=120p step=2p
let tcq_ps = 0*th
let i = 0
let n = length(th)
while i lt n
  setplot $sp
  let x = th[i]
  alterparam th = $&x
  reset
  run
  meas tran tcq trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 cross=1 td=2.5n
  set yv = "$&tcq"
  setplot $sp
  let tcq_ps[i] = $yv
  let i = i + 1
end
setplot $sp
let tcq_ps = tcq_ps*1e12
let off_ps = th*1e12
setscale off_ps
print off_ps tcq_ps
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q4-DFF-hold"
plot tcq_ps xlabel th_ps ylabel tcq_ps
.endc
.end
