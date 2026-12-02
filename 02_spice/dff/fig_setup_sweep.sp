* fig_setup_sweep.sp : dff_setup.sp with pol=0 (falling D, worst setup) for the tcq against tdc sweep
* pol=1: D rises (capture 1). pol=0: D falls (capture 0). nl = number of 20/10 load inverters on Q.
.include ../lib/common.sp
.include ../lib/dff.sp
.param tdc=800p
.param pol=0
.param wo=1
.param nl=1
.param va={(1-pol)*SUPPLY}
.param vb={pol*SUPPLY}
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 {va} {3n-tdc-25p} {va} {3n-tdc+25p} {vb})
Xdut d clk q vdd dff wo={wo}
Xload q ql vdd inv wn=10 wp=20 m={nl}
.tran 1p 4.2n 0 2p
.control
setplot new
set sp = $curplot
compose tdc start=10p stop=120p step=2p
let tcq_ps = 0*tdc
let i = 0
let n = length(tdc)
while i lt n
  setplot $sp
  let x = tdc[i]
  alterparam tdc = $&x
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
let off_ps = tdc*1e12
setscale off_ps
print off_ps tcq_ps
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-Q4-DFF-setup"
plot tcq_ps xlabel tdc_ps ylabel tcq_ps
.endc
.end
