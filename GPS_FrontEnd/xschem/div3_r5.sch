v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Static TG /3 rev.5} 100 80 0 0 0.6 0.6 {}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=CK}
C {devices/opin.sym} -100 330 0 0 {name=p1 lab=Q}
C {devices/iopin.sym} -100 360 0 0 {name=p2 lab=VDD}
C {devices/iopin.sym} -100 390 0 0 {name=p3 lab=VSS}
C {dff_st_r5.sym} 200 300 0 0 {name=XF1 }
N 90 270 70 270 {lab=d1}
C {devices/lab_pin.sym} 70 270 0 0 {name=l1 sig_type=std_logic lab=d1}
N 90 290 70 290 {lab=CK}
C {devices/lab_pin.sym} 70 290 0 0 {name=l2 sig_type=std_logic lab=CK}
N 310 270 330 270 {lab=Q}
C {devices/lab_pin.sym} 330 270 0 1 {name=l3 sig_type=std_logic lab=Q}
N 310 290 330 290 {lab=q1b}
C {devices/lab_pin.sym} 330 290 0 1 {name=l4 sig_type=std_logic lab=q1b}
N 310 310 330 310 {lab=VDD}
C {devices/lab_pin.sym} 330 310 0 1 {name=l5 sig_type=std_logic lab=VDD}
N 310 330 330 330 {lab=VSS}
C {devices/lab_pin.sym} 330 330 0 1 {name=l6 sig_type=std_logic lab=VSS}
C {dff_st_r5.sym} 520 300 0 0 {name=XF2 }
N 410 270 390 270 {lab=Q}
C {devices/lab_pin.sym} 390 270 0 0 {name=l7 sig_type=std_logic lab=Q}
N 410 290 390 290 {lab=CK}
C {devices/lab_pin.sym} 390 290 0 0 {name=l8 sig_type=std_logic lab=CK}
N 630 270 650 270 {lab=q2}
C {devices/lab_pin.sym} 650 270 0 1 {name=l9 sig_type=std_logic lab=q2}
N 630 290 650 290 {lab=q2b}
C {devices/lab_pin.sym} 650 290 0 1 {name=l10 sig_type=std_logic lab=q2b}
N 630 310 650 310 {lab=VDD}
C {devices/lab_pin.sym} 650 310 0 1 {name=l11 sig_type=std_logic lab=VDD}
N 630 330 650 330 {lab=VSS}
C {devices/lab_pin.sym} 650 330 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {nor2.sym} 840 300 0 0 {name=XN }
N 730 280 710 280 {lab=Q}
C {devices/lab_pin.sym} 710 280 0 0 {name=l13 sig_type=std_logic lab=Q}
N 730 300 710 300 {lab=q2}
C {devices/lab_pin.sym} 710 300 0 0 {name=l14 sig_type=std_logic lab=q2}
N 950 280 970 280 {lab=d1}
C {devices/lab_pin.sym} 970 280 0 1 {name=l15 sig_type=std_logic lab=d1}
N 950 300 970 300 {lab=VDD}
C {devices/lab_pin.sym} 970 300 0 1 {name=l16 sig_type=std_logic lab=VDD}
N 950 320 970 320 {lab=VSS}
C {devices/lab_pin.sym} 970 320 0 1 {name=l17 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 800 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
