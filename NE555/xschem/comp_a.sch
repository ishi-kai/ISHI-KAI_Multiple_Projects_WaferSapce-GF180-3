v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -160 -410 -80 -410 {lab=vdd}
N -230 -410 -200 -410 {lab=na}
N -160 -480 -160 -440 {lab=vdd}
N -160 -380 -160 -340 {lab=na}
N 200 -410 230 -410 {lab=na}
N 160 -480 160 -440 {lab=vdd}
N 80 -410 160 -410 {lab=vdd}
N 160 -380 160 -340 {lab=out}
N 160 -270 160 -230 {lab=out}
N 200 -200 230 -200 {lab=inn}
N 80 -200 160 -200 {lab=vss}
N 160 -170 160 -130 {lab=tail}
N -160 -270 -160 -230 {lab=na}
N -160 -200 -80 -200 {lab=vss}
N -230 -200 -200 -200 {lab=inp}
N -160 -170 -160 -130 {lab=tail}
N 0 -100 0 -60 {lab=tail}
N 0 -30 80 -30 {lab=vss}
N 0 0 -0 40 {lab=vss}
N -70 -30 -40 -30 {lab=vbias}
N 440 -200 520 -200 {lab=vss}
N 440 -170 440 -130 {lab=vss}
N 370 -200 400 -200 {lab=out}
N 440 -270 440 -230 {lab=out2}
N 440 -380 440 -340 {lab=out2}
N 370 -410 400 -410 {lab=out}
N 440 -480 440 -440 {lab=vdd}
N 440 -410 520 -410 {lab=vdd}
C {gf180mcu_fd_pr/nfet_03v3.sym} -180 -200 0 0 {name=M1
L=1e-6
W=3e-6
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 180 -200 0 1 {name=M2
L=1e-6
W=3e-6
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet_03v3.sym} -20 -30 0 0 {name=M3
L=2e-6
W=5e-6
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/pfet_03v3.sym} -180 -410 0 0 {name=M4
L=1e-6
W=5e-6
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/pfet_03v3.sym} 180 -410 0 1 {name=M5
L=1e-6
W=5e-6
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_pin.sym} -160 -480 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -230 -410 0 0 {name=p2 sig_type=std_logic lab=na}
C {lab_pin.sym} -160 -340 0 0 {name=p3 sig_type=std_logic lab=na}
C {lab_pin.sym} -80 -410 2 0 {name=p4 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 160 -340 2 0 {name=p5 sig_type=std_logic lab=out}
C {lab_pin.sym} 230 -410 2 0 {name=p6 sig_type=std_logic lab=na}
C {lab_pin.sym} 160 -480 2 0 {name=p7 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 80 -410 0 0 {name=p8 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 160 -130 2 0 {name=p9 sig_type=std_logic lab=tail}
C {lab_pin.sym} 230 -200 2 0 {name=p10 sig_type=std_logic lab=inn}
C {lab_pin.sym} 160 -270 2 0 {name=p11 sig_type=std_logic lab=out}
C {lab_pin.sym} 80 -200 0 0 {name=p12 sig_type=std_logic lab=vss}
C {lab_pin.sym} -160 -270 0 0 {name=p13 sig_type=std_logic lab=na}
C {lab_pin.sym} -230 -200 0 0 {name=p14 sig_type=std_logic lab=inp}
C {lab_pin.sym} -160 -130 0 0 {name=p15 sig_type=std_logic lab=tail}
C {lab_pin.sym} -80 -200 2 0 {name=p16 sig_type=std_logic lab=vss}
C {lab_pin.sym} 0 -100 0 0 {name=p17 sig_type=std_logic lab=tail}
C {lab_pin.sym} -70 -30 0 0 {name=p18 sig_type=std_logic lab=vbias}
C {lab_pin.sym} 0 40 0 0 {name=p19 sig_type=std_logic lab=vss}
C {lab_pin.sym} 80 -30 2 0 {name=p20 sig_type=std_logic lab=vss}
C {code_shown.sym} -260 110 0 0 {name=NGSPICE only_toplevel=true
value="
.include /home/ishi-kai/pdk/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /home/ishi-kai/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical

vdd  vdd  0  3.3
vss  vss  0  0
vin  inp  0  2.1965 ac 1
vref inn  0  2.2
vbia vbias 0  0.85

.control
op
ac dec 10 1 1k
let g = mag(v(out2))
let gdb = db(v(out2))
print g gdb
.endc
"}
C {gf180mcu_fd_pr/nfet_03v3.sym} 420 -200 0 0 {name=M6
L=1e-6
W=3e-6
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/pfet_03v3.sym} 420 -410 0 0 {name=M7
L=1e-6
W=8e-6
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_pin.sym} 440 -480 0 0 {name=p21 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 370 -410 0 0 {name=p22 sig_type=std_logic lab=out}
C {lab_pin.sym} 440 -340 0 0 {name=p23 sig_type=std_logic lab=out2}
C {lab_pin.sym} 520 -410 2 0 {name=p24 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 440 -270 0 0 {name=p25 sig_type=std_logic lab=out2}
C {lab_pin.sym} 370 -200 0 0 {name=p26 sig_type=std_logic lab=out}
C {lab_pin.sym} 440 -130 0 0 {name=p27 sig_type=std_logic lab=vss}
C {lab_pin.sym} 520 -200 2 0 {name=p28 sig_type=std_logic lab=vss}
