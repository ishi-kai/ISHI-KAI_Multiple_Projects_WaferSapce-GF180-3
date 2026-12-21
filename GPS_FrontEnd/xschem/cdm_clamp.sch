v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Cross-domain CDM protection: 500 ohm series R + secondary diodes to receiver rails} 100 80 0 0 0.6 0.6 {}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=IN}
C {devices/opin.sym} -100 330 0 0 {name=p1 lab=OUT}
C {devices/iopin.sym} -100 360 0 0 {name=p2 lab=VDD}
C {devices/iopin.sym} -100 390 0 0 {name=p3 lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 300 0 0 {name=RSER W=2u L=1u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 330 200 350 {lab=OUT}
C {devices/lab_pin.sym} 200 350 0 0 {name=l1 sig_type=std_logic lab=OUT}
N 200 270 200 250 {lab=IN}
C {devices/lab_pin.sym} 200 250 0 0 {name=l2 sig_type=std_logic lab=IN}
N 180 300 160 300 {lab=VSS}
C {devices/lab_pin.sym} 160 300 0 0 {name=l3 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 520 300 0 0 {name=DN model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 520 270 520 250 {lab=VSS}
C {devices/lab_pin.sym} 520 250 0 0 {name=l4 sig_type=std_logic lab=VSS}
N 520 330 520 350 {lab=OUT}
C {devices/lab_pin.sym} 520 350 0 0 {name=l5 sig_type=std_logic lab=OUT}
C {symbols/diode_pd2nw_03v3.sym} 840 300 0 0 {name=DP model=diode_pd2nw_03v3 r_w=4u r_l=2u m=1}
N 840 270 840 250 {lab=OUT}
C {devices/lab_pin.sym} 840 250 0 0 {name=l6 sig_type=std_logic lab=OUT}
N 840 330 840 350 {lab=VDD}
C {devices/lab_pin.sym} 840 350 0 0 {name=l7 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 800 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
