v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Tri-state PFD with anti-deadzone reset delay} 100 80 0 0 0.6 0.6 {}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=REF}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=FB}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=UP}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=UPB}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=DN}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=DNB}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VDD}
C {devices/iopin.sym} -100 510 0 0 {name=p7 lab=VSS}
C {dff_r.sym} 200 300 0 0 {name=XU }
N 90 280 70 280 {lab=REF}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=REF}
N 90 300 70 300 {lab=rb}
C {devices/lab_pin.sym} 70 300 0 0 {name=l2 sig_type=std_logic lab=rb}
N 310 280 330 280 {lab=UP}
C {devices/lab_pin.sym} 330 280 0 1 {name=l3 sig_type=std_logic lab=UP}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l4 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l5 sig_type=std_logic lab=VSS}
C {dff_r.sym} 500 300 0 0 {name=XD }
N 390 280 370 280 {lab=FB}
C {devices/lab_pin.sym} 370 280 0 0 {name=l6 sig_type=std_logic lab=FB}
N 390 300 370 300 {lab=rb}
C {devices/lab_pin.sym} 370 300 0 0 {name=l7 sig_type=std_logic lab=rb}
N 610 280 630 280 {lab=DN}
C {devices/lab_pin.sym} 630 280 0 1 {name=l8 sig_type=std_logic lab=DN}
N 610 300 630 300 {lab=VDD}
C {devices/lab_pin.sym} 630 300 0 1 {name=l9 sig_type=std_logic lab=VDD}
N 610 320 630 320 {lab=VSS}
C {devices/lab_pin.sym} 630 320 0 1 {name=l10 sig_type=std_logic lab=VSS}
C {nand2.sym} 800 300 0 0 {name=XR }
N 690 280 670 280 {lab=UP}
C {devices/lab_pin.sym} 670 280 0 0 {name=l11 sig_type=std_logic lab=UP}
N 690 300 670 300 {lab=DN}
C {devices/lab_pin.sym} 670 300 0 0 {name=l12 sig_type=std_logic lab=DN}
N 910 280 930 280 {lab=r0}
C {devices/lab_pin.sym} 930 280 0 1 {name=l13 sig_type=std_logic lab=r0}
N 910 300 930 300 {lab=VDD}
C {devices/lab_pin.sym} 930 300 0 1 {name=l14 sig_type=std_logic lab=VDD}
N 910 320 930 320 {lab=VSS}
C {devices/lab_pin.sym} 930 320 0 1 {name=l15 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1100 300 0 0 {name=XD1 }
N 990 280 970 280 {lab=r0}
C {devices/lab_pin.sym} 970 280 0 0 {name=l16 sig_type=std_logic lab=r0}
N 1210 280 1230 280 {lab=r1}
C {devices/lab_pin.sym} 1230 280 0 1 {name=l17 sig_type=std_logic lab=r1}
N 1210 300 1230 300 {lab=VDD}
C {devices/lab_pin.sym} 1230 300 0 1 {name=l18 sig_type=std_logic lab=VDD}
N 1210 320 1230 320 {lab=VSS}
C {devices/lab_pin.sym} 1230 320 0 1 {name=l19 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 500 0 0 {name=XD2 }
N 90 480 70 480 {lab=r1}
C {devices/lab_pin.sym} 70 480 0 0 {name=l20 sig_type=std_logic lab=r1}
N 310 480 330 480 {lab=r2}
C {devices/lab_pin.sym} 330 480 0 1 {name=l21 sig_type=std_logic lab=r2}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l22 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l23 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 500 500 0 0 {name=XD3 }
N 390 480 370 480 {lab=r2}
C {devices/lab_pin.sym} 370 480 0 0 {name=l24 sig_type=std_logic lab=r2}
N 610 480 630 480 {lab=r3}
C {devices/lab_pin.sym} 630 480 0 1 {name=l25 sig_type=std_logic lab=r3}
N 610 500 630 500 {lab=VDD}
C {devices/lab_pin.sym} 630 500 0 1 {name=l26 sig_type=std_logic lab=VDD}
N 610 520 630 520 {lab=VSS}
C {devices/lab_pin.sym} 630 520 0 1 {name=l27 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 800 500 0 0 {name=XD4 }
N 690 480 670 480 {lab=r3}
C {devices/lab_pin.sym} 670 480 0 0 {name=l28 sig_type=std_logic lab=r3}
N 910 480 930 480 {lab=rb}
C {devices/lab_pin.sym} 930 480 0 1 {name=l29 sig_type=std_logic lab=rb}
N 910 500 930 500 {lab=VDD}
C {devices/lab_pin.sym} 930 500 0 1 {name=l30 sig_type=std_logic lab=VDD}
N 910 520 930 520 {lab=VSS}
C {devices/lab_pin.sym} 930 520 0 1 {name=l31 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1100 500 0 0 {name=XO1 }
N 990 480 970 480 {lab=UP}
C {devices/lab_pin.sym} 970 480 0 0 {name=l32 sig_type=std_logic lab=UP}
N 1210 480 1230 480 {lab=UPB}
C {devices/lab_pin.sym} 1230 480 0 1 {name=l33 sig_type=std_logic lab=UPB}
N 1210 500 1230 500 {lab=VDD}
C {devices/lab_pin.sym} 1230 500 0 1 {name=l34 sig_type=std_logic lab=VDD}
N 1210 520 1230 520 {lab=VSS}
C {devices/lab_pin.sym} 1230 520 0 1 {name=l35 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 700 0 0 {name=XO2 }
N 90 680 70 680 {lab=DN}
C {devices/lab_pin.sym} 70 680 0 0 {name=l36 sig_type=std_logic lab=DN}
N 310 680 330 680 {lab=DNB}
C {devices/lab_pin.sym} 330 680 0 1 {name=l37 sig_type=std_logic lab=DNB}
N 310 700 330 700 {lab=VDD}
C {devices/lab_pin.sym} 330 700 0 1 {name=l38 sig_type=std_logic lab=VDD}
N 310 720 330 720 {lab=VSS}
C {devices/lab_pin.sym} 330 720 0 1 {name=l39 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1180 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
