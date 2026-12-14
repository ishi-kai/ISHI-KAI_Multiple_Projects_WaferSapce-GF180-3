v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Static TG /48 Divider rev.5 (785.664 MHz -> 16.368 MHz)} 100 80 0 0 0.6 0.6 {}
T {/3 + /2 + FS buffer} 100 390 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=CK}
C {devices/opin.sym} -100 330 0 0 {name=p1 lab=FS}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=FB}
C {devices/iopin.sym} -100 390 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VSS}
C {div2_r5.sym} 200 300 0 0 {name=XD1 }
N 90 270 70 270 {lab=CK}
C {devices/lab_pin.sym} 70 270 0 0 {name=l1 sig_type=std_logic lab=CK}
N 310 270 330 270 {lab=c2}
C {devices/lab_pin.sym} 330 270 0 1 {name=l2 sig_type=std_logic lab=c2}
N 310 290 330 290 {lab=c2b}
C {devices/lab_pin.sym} 330 290 0 1 {name=l3 sig_type=std_logic lab=c2b}
N 310 310 330 310 {lab=VDD}
C {devices/lab_pin.sym} 330 310 0 1 {name=l4 sig_type=std_logic lab=VDD}
N 310 330 330 330 {lab=VSS}
C {devices/lab_pin.sym} 330 330 0 1 {name=l5 sig_type=std_logic lab=VSS}
C {div2_r5.sym} 500 300 0 0 {name=XD2 }
N 390 270 370 270 {lab=c2}
C {devices/lab_pin.sym} 370 270 0 0 {name=l6 sig_type=std_logic lab=c2}
N 610 270 630 270 {lab=c4}
C {devices/lab_pin.sym} 630 270 0 1 {name=l7 sig_type=std_logic lab=c4}
N 610 290 630 290 {lab=c4b}
C {devices/lab_pin.sym} 630 290 0 1 {name=l8 sig_type=std_logic lab=c4b}
N 610 310 630 310 {lab=VDD}
C {devices/lab_pin.sym} 630 310 0 1 {name=l9 sig_type=std_logic lab=VDD}
N 610 330 630 330 {lab=VSS}
C {devices/lab_pin.sym} 630 330 0 1 {name=l10 sig_type=std_logic lab=VSS}
C {div2_r5.sym} 800 300 0 0 {name=XD3 }
N 690 270 670 270 {lab=c4}
C {devices/lab_pin.sym} 670 270 0 0 {name=l11 sig_type=std_logic lab=c4}
N 910 270 930 270 {lab=c8}
C {devices/lab_pin.sym} 930 270 0 1 {name=l12 sig_type=std_logic lab=c8}
N 910 290 930 290 {lab=c8b}
C {devices/lab_pin.sym} 930 290 0 1 {name=l13 sig_type=std_logic lab=c8b}
N 910 310 930 310 {lab=VDD}
C {devices/lab_pin.sym} 930 310 0 1 {name=l14 sig_type=std_logic lab=VDD}
N 910 330 930 330 {lab=VSS}
C {devices/lab_pin.sym} 930 330 0 1 {name=l15 sig_type=std_logic lab=VSS}
C {div3_r5.sym} 200 500 0 0 {name=XD5 }
N 90 480 70 480 {lab=c8}
C {devices/lab_pin.sym} 70 480 0 0 {name=l16 sig_type=std_logic lab=c8}
N 310 480 330 480 {lab=c24}
C {devices/lab_pin.sym} 330 480 0 1 {name=l17 sig_type=std_logic lab=c24}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l18 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l19 sig_type=std_logic lab=VSS}
C {div2_r5.sym} 500 500 0 0 {name=XD6 }
N 390 470 370 470 {lab=c24}
C {devices/lab_pin.sym} 370 470 0 0 {name=l20 sig_type=std_logic lab=c24}
N 610 470 630 470 {lab=FB}
C {devices/lab_pin.sym} 630 470 0 1 {name=l21 sig_type=std_logic lab=FB}
N 610 490 630 490 {lab=c48b}
C {devices/lab_pin.sym} 630 490 0 1 {name=l22 sig_type=std_logic lab=c48b}
N 610 510 630 510 {lab=VDD}
C {devices/lab_pin.sym} 630 510 0 1 {name=l23 sig_type=std_logic lab=VDD}
N 610 530 630 530 {lab=VSS}
C {devices/lab_pin.sym} 630 530 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {inv_lo1.sym} 800 500 0 0 {name=XFB1 }
N 690 480 670 480 {lab=FB}
C {devices/lab_pin.sym} 670 480 0 0 {name=l25 sig_type=std_logic lab=FB}
N 910 480 930 480 {lab=fbi}
C {devices/lab_pin.sym} 930 480 0 1 {name=l26 sig_type=std_logic lab=fbi}
N 910 500 930 500 {lab=VDD}
C {devices/lab_pin.sym} 930 500 0 1 {name=l27 sig_type=std_logic lab=VDD}
N 910 520 930 520 {lab=VSS}
C {devices/lab_pin.sym} 930 520 0 1 {name=l28 sig_type=std_logic lab=VSS}
C {inv_lo2.sym} 1100 500 0 0 {name=XFB2 }
N 990 480 970 480 {lab=fbi}
C {devices/lab_pin.sym} 970 480 0 0 {name=l29 sig_type=std_logic lab=fbi}
N 1210 480 1230 480 {lab=FS}
C {devices/lab_pin.sym} 1230 480 0 1 {name=l30 sig_type=std_logic lab=FS}
N 1210 500 1230 500 {lab=VDD}
C {devices/lab_pin.sym} 1230 500 0 1 {name=l31 sig_type=std_logic lab=VDD}
N 1210 520 1230 520 {lab=VSS}
C {devices/lab_pin.sym} 1230 520 0 1 {name=l32 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1000 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
