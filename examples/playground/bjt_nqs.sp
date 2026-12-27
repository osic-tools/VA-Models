excess phase of the transfer current

* n1: td = 3 ps,  n2: practically no delay
.model q1 npn_nqs tf=0 td=3p
.model q2 npn_nqs tf=0 td=1e-18
vb b  0 dc 0.8 ac 1
v1 c1 0 2
v2 c2 0 2
n1 c1 b 0 q1
n2 c2 b 0 q2

.control
pre_osdi bjt_nqs.osdi
ac dec 20 1g 1000g
let h = i(v1)/i(v2)
let s = 2*pi*frequency*3p*i
let theory = 1/(1+s+s*s/3)
set units=degrees
plot vp(h) vp(theory) xlog
plot vdb(h) vdb(theory) xlog
meas ac ph_10g find vp(h) at=10g
.endc
.end
