* fo4.sp : FO4 delay of the 10/5 inverter (unit inverter of the library)
* chain: source -> X1 (shaping, FO4) -> X2 (device under test, FO4) -> X3 (4 inverters) -> X4 (4 each)
* tau = FO4/5 is used as the time unit for logical effort
.include ../lib/common.sp
.include ../lib/dff.sp
Vdd vdd 0 {SUPPLY}
Vin in 0 PULSE(0 1.8 200p 50p 50p 1000p 2000p)
X1 in n1 vdd inv wn=5 wp=10
X1b in d1 vdd inv wn=5 wp=10
X1c in d2 vdd inv wn=5 wp=10
X1d in d3 vdd inv wn=5 wp=10
X2 n1 n2 vdd inv wn=5 wp=10
X2b n1 e1 vdd inv wn=5 wp=10
X2c n1 e2 vdd inv wn=5 wp=10
X2d n1 e3 vdd inv wn=5 wp=10
X3a n2 n3a vdd inv wn=5 wp=10
X3b n2 n3b vdd inv wn=5 wp=10
X3c n2 n3c vdd inv wn=5 wp=10
X3d n2 n3d vdd inv wn=5 wp=10
X4a n3a f1 vdd inv wn=5 wp=10
X4b n3a f2 vdd inv wn=5 wp=10
X4c n3a f3 vdd inv wn=5 wp=10
X4d n3a f4 vdd inv wn=5 wp=10
.tran 1p 4000p
.meas tran tphl trig v(n1) val=0.9 rise=2 targ v(n2) val=0.9 fall=2
.meas tran tplh trig v(n1) val=0.9 fall=2 targ v(n2) val=0.9 rise=2
.meas tran fo4 param='(tphl+tplh)/2'
.meas tran tau param='fo4/5'
.control
run
set color0=white
set color1=black
set xbrushwidth=2
set curplottitle="P.Saidarsan-2025102047-LE-FO4"
plot v(n1) v(n2) xlimit 2n 4n
.endc
.end
