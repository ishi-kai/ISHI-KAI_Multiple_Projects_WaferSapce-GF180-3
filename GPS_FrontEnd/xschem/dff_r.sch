v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Edge DFF (D=1) with async clear for PFD} 100 80 0 0 0.6 0.6 {}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=CK}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=RB}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=Q}
C {devices/iopin.sym} -100 390 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VSS}
C {nand2.sym} 200 300 0 0 {name=X1 }
N 90 280 70 280 {lab=n4}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=n4}
N 90 300 70 300 {lab=n2}
C {devices/lab_pin.sym} 70 300 0 0 {name=l2 sig_type=std_logic lab=n2}
N 310 280 330 280 {lab=n1}
C {devices/lab_pin.sym} 330 280 0 1 {name=l3 sig_type=std_logic lab=n1}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l4 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l5 sig_type=std_logic lab=VSS}
C {nand3.sym} 520 300 0 0 {name=X2 }
N 410 280 390 280 {lab=n1}
C {devices/lab_pin.sym} 390 280 0 0 {name=l6 sig_type=std_logic lab=n1}
N 410 300 390 300 {lab=CK}
C {devices/lab_pin.sym} 390 300 0 0 {name=l7 sig_type=std_logic lab=CK}
N 410 320 390 320 {lab=RB}
C {devices/lab_pin.sym} 390 320 0 0 {name=l8 sig_type=std_logic lab=RB}
N 630 280 650 280 {lab=n2}
C {devices/lab_pin.sym} 650 280 0 1 {name=l9 sig_type=std_logic lab=n2}
N 630 300 650 300 {lab=VDD}
C {devices/lab_pin.sym} 650 300 0 1 {name=l10 sig_type=std_logic lab=VDD}
N 630 320 650 320 {lab=VSS}
C {devices/lab_pin.sym} 650 320 0 1 {name=l11 sig_type=std_logic lab=VSS}
C {nand3.sym} 840 300 0 0 {name=X3 }
N 730 280 710 280 {lab=n2}
C {devices/lab_pin.sym} 710 280 0 0 {name=l12 sig_type=std_logic lab=n2}
N 730 300 710 300 {lab=CK}
C {devices/lab_pin.sym} 710 300 0 0 {name=l13 sig_type=std_logic lab=CK}
N 730 320 710 320 {lab=n4}
C {devices/lab_pin.sym} 710 320 0 0 {name=l14 sig_type=std_logic lab=n4}
N 950 280 970 280 {lab=n3}
C {devices/lab_pin.sym} 970 280 0 1 {name=l15 sig_type=std_logic lab=n3}
N 950 300 970 300 {lab=VDD}
C {devices/lab_pin.sym} 970 300 0 1 {name=l16 sig_type=std_logic lab=VDD}
N 950 320 970 320 {lab=VSS}
C {devices/lab_pin.sym} 970 320 0 1 {name=l17 sig_type=std_logic lab=VSS}
C {nand2.sym} 200 500 0 0 {name=X4 }
N 90 480 70 480 {lab=n3}
C {devices/lab_pin.sym} 70 480 0 0 {name=l18 sig_type=std_logic lab=n3}
N 90 500 70 500 {lab=RB}
C {devices/lab_pin.sym} 70 500 0 0 {name=l19 sig_type=std_logic lab=RB}
N 310 480 330 480 {lab=n4}
C {devices/lab_pin.sym} 330 480 0 1 {name=l20 sig_type=std_logic lab=n4}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l21 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l22 sig_type=std_logic lab=VSS}
C {nand2.sym} 520 500 0 0 {name=X5 }
N 410 480 390 480 {lab=n2}
C {devices/lab_pin.sym} 390 480 0 0 {name=l23 sig_type=std_logic lab=n2}
N 410 500 390 500 {lab=qb}
C {devices/lab_pin.sym} 390 500 0 0 {name=l24 sig_type=std_logic lab=qb}
N 630 480 650 480 {lab=Q}
C {devices/lab_pin.sym} 650 480 0 1 {name=l25 sig_type=std_logic lab=Q}
N 630 500 650 500 {lab=VDD}
C {devices/lab_pin.sym} 650 500 0 1 {name=l26 sig_type=std_logic lab=VDD}
N 630 520 650 520 {lab=VSS}
C {devices/lab_pin.sym} 650 520 0 1 {name=l27 sig_type=std_logic lab=VSS}
C {nand3.sym} 840 500 0 0 {name=X6 }
N 730 480 710 480 {lab=Q}
C {devices/lab_pin.sym} 710 480 0 0 {name=l28 sig_type=std_logic lab=Q}
N 730 500 710 500 {lab=n3}
C {devices/lab_pin.sym} 710 500 0 0 {name=l29 sig_type=std_logic lab=n3}
N 730 520 710 520 {lab=RB}
C {devices/lab_pin.sym} 710 520 0 0 {name=l30 sig_type=std_logic lab=RB}
N 950 480 970 480 {lab=qb}
C {devices/lab_pin.sym} 970 480 0 1 {name=l31 sig_type=std_logic lab=qb}
N 950 500 970 500 {lab=VDD}
C {devices/lab_pin.sym} 970 500 0 1 {name=l32 sig_type=std_logic lab=VDD}
N 950 520 970 520 {lab=VSS}
C {devices/lab_pin.sym} 970 520 0 1 {name=l33 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 980 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
