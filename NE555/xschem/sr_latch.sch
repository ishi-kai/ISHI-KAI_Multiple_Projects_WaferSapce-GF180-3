v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -600 -740 -600 -690 {lab=vdd}
N -600 -660 -530 -660 {lab=vdd}
N -320 -740 -320 -690 {lab=vdd}
N 320 -660 390 -660 {lab=vdd}
N 320 -740 320 -690 {lab=vdd}
N 600 -740 600 -690 {lab=vdd}
N 420 -240 430 -240 {lab=reset_n}
N -690 -660 -640 -660 {lab=set_n}
N -600 -630 -600 -580 {lab=q}
N -320 -630 -320 -580 {lab=q}
N -460 -580 -460 -530 {lab=q}
N -550 -500 -500 -500 {lab=set_n}
N -460 -470 -460 -420 {lab=mid1}
N -460 -340 -460 -290 {lab=mid1}
N -460 -230 -460 -180 {lab=vss}
N -550 -260 -500 -260 {lab=q_n}
N -280 -660 -240 -660 {lab=q_n}
N -390 -660 -320 -660 {lab=vdd}
N 530 -660 600 -660 {lab=vdd}
N 640 -660 680 -660 {lab=reset_n}
N 600 -630 600 -580 {lab=q_n}
N 230 -660 280 -660 {lab=q}
N 320 -630 320 -580 {lab=q_n}
N 460 -570 460 -520 {lab=q_n}
N 370 -490 420 -490 {lab=q}
N 460 -460 460 -410 {lab=mid2}
N 460 -210 460 -160 {lab=vss}
N 460 -320 460 -270 {lab=mid2}
N 370 -240 420 -240 {lab=reset_n}
N -600 180 -600 230 {lab=vss}
N -690 150 -640 150 {lab=q_n}
N -600 70 -600 120 {lab=disch}
N 230 150 280 150 {lab=q}
N 320 180 320 230 {lab=vss}
N 320 70 320 120 {lab=oint}
N 230 490 280 490 {lab=q}
N 320 520 320 570 {lab=oint}
N 320 490 380 490 {lab=vdd}
N 320 410 320 460 {lab=vdd}
N 600 70 600 120 {lab=out}
N 600 180 600 230 {lab=vss}
N 640 150 690 150 {lab=oint}
N 540 490 600 490 {lab=vdd}
N 600 410 600 460 {lab=vdd}
N 640 490 690 490 {lab=oint}
N 600 520 600 570 {lab=out}
C {code_shown.sym} -430 1450 0 0 {name=NGSPICE only_toplevel=true
value="
.include /home/ishi-kai/pdk/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /home/ishi-kai/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical

vdd vdd 0 3.3
vss vss 0 0

vs set_n 0 pwl(0 0 1u 0 1.01u 3.3 12u 3.3)
vr reset_n 0 pwl(0 3.3 5u 3.3 5.01u 0 7u 0 7.01u 3.3 12u 3.3)

c1 disch 0 100n

.control
tran 10n 12u
wrdata sr_tran.txt v(q) v(q_n) v(disch) v(out) v(set_n) v(reset_n)
.endc
"}
C {gf180mcu_fd_pr/pfet_03v3.sym} -620 -660 0 0 {name=M1
L=1e-6
W=4e-6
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} -480 -500 0 0 {name=M3
L=1e-6
W=4e-6
body=vss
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} -480 -260 0 0 {name=M4
L=1e-6
W=4e-6
body=vss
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 300 -660 0 0 {name=M5
L=1e-6
W=4e-6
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 440 -490 0 0 {name=M7
L=1e-6
W=4e-6
body=vss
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 440 -240 0 0 {name=M8
L=1e-6
W=4e-6
body=vss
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
C {lab_pin.sym} -600 -740 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -600 -580 0 0 {name=p2 sig_type=std_logic lab=q}
C {lab_pin.sym} -690 -660 0 0 {name=p3 sig_type=std_logic lab=set_n}
C {lab_pin.sym} -530 -660 2 0 {name=p4 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -320 -740 0 0 {name=p5 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -320 -580 0 0 {name=p6 sig_type=std_logic lab=q}
C {lab_pin.sym} -390 -660 0 0 {name=p7 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -240 -660 2 0 {name=p8 sig_type=std_logic lab=q_n}
C {lab_pin.sym} 320 -740 0 0 {name=p9 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 320 -580 0 0 {name=p10 sig_type=std_logic lab=q_n}
C {lab_pin.sym} 230 -660 0 0 {name=p11 sig_type=std_logic lab=q}
C {lab_pin.sym} 390 -660 2 0 {name=p12 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 600 -740 0 0 {name=p13 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 600 -580 0 0 {name=p14 sig_type=std_logic lab=q_n}
C {lab_pin.sym} 530 -660 0 0 {name=p15 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 680 -660 2 0 {name=p16 sig_type=std_logic lab=reset_n}
C {lab_pin.sym} -460 -580 0 0 {name=p17 sig_type=std_logic lab=q}
C {lab_pin.sym} -460 -420 0 0 {name=p18 sig_type=std_logic lab=mid1}
C {lab_pin.sym} -550 -500 0 0 {name=p19 sig_type=std_logic lab=set_n}
C {lab_pin.sym} -460 -340 0 0 {name=p21 sig_type=std_logic lab=mid1}
C {lab_pin.sym} -460 -180 0 0 {name=p22 sig_type=std_logic lab=vss}
C {lab_pin.sym} -550 -260 0 0 {name=p23 sig_type=std_logic lab=q_n}
C {gf180mcu_fd_pr/pfet_03v3.sym} -300 -660 0 1 {name=M2
L=1e-6
W=4e-6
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 620 -660 0 1 {name=M6
L=1e-6
W=4e-6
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
C {lab_pin.sym} 460 -570 0 0 {name=p25 sig_type=std_logic lab=q_n}
C {lab_pin.sym} 460 -410 0 0 {name=p26 sig_type=std_logic lab=mid2}
C {lab_pin.sym} 370 -490 0 0 {name=p27 sig_type=std_logic lab=q}
C {lab_pin.sym} 460 -320 0 0 {name=p29 sig_type=std_logic lab=mid2}
C {lab_pin.sym} 460 -160 0 0 {name=p30 sig_type=std_logic lab=vss}
C {lab_pin.sym} 370 -240 0 0 {name=p31 sig_type=std_logic lab=reset_n}
C {gf180mcu_fd_pr/nfet3_03v3.sym} -620 150 0 0 {name=M9
L=1e-6
W=20e-6
body=vss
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 300 150 0 0 {name=M10
L=1e-6
W=6e-6
body=vss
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 300 490 0 0 {name=M11
L=1e-6
W=16e-6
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 620 150 0 1 {name=M12
L=1e-6
W=6e-6
body=vss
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 620 490 0 1 {name=M13
L=1e-6
W=16e-6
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
C {lab_pin.sym} 320 70 0 0 {name=p20 sig_type=std_logic lab=oint}
C {lab_pin.sym} 320 230 0 0 {name=p24 sig_type=std_logic lab=vss}
C {lab_pin.sym} 230 150 0 0 {name=p28 sig_type=std_logic lab=q}
C {lab_pin.sym} 600 70 0 1 {name=p32 sig_type=std_logic lab=out}
C {lab_pin.sym} 600 230 0 1 {name=p33 sig_type=std_logic lab=vss}
C {lab_pin.sym} 690 150 0 1 {name=p34 sig_type=std_logic lab=oint}
C {lab_pin.sym} 600 410 0 1 {name=p35 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 600 570 0 1 {name=p36 sig_type=std_logic lab=out}
C {lab_pin.sym} 690 490 0 1 {name=p37 sig_type=std_logic lab=oint}
C {lab_pin.sym} 320 410 0 0 {name=p38 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 320 570 0 0 {name=p39 sig_type=std_logic lab=oint}
C {lab_pin.sym} 230 490 0 0 {name=p40 sig_type=std_logic lab=q}
C {lab_pin.sym} 380 490 2 0 {name=p41 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 540 490 2 1 {name=p42 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -600 70 0 0 {name=p43 sig_type=std_logic lab=disch}
C {lab_pin.sym} -600 230 0 0 {name=p44 sig_type=std_logic lab=vss}
C {lab_pin.sym} -690 150 0 0 {name=p45 sig_type=std_logic lab=q_n}
