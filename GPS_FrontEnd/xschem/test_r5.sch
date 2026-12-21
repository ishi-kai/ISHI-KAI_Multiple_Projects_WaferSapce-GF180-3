v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Test ports: IF test bus (probe pads + 2 bond pads) and DC mux} 100 80 0 0 0.6 0.6 {}
T {enables} 100 190 0 0 0.4 0.4 {layer=8}
T {follower gate bias VBT = 0.7 VDD (line at about 1.0 V: head room for the tails at SS); TIA and VGA taps} 100 590 0 0 0.4 0.4 {layer=8}
T {line tails (0.47 mA each, on with any tap) and outputs to the probe pads} 100 1190 0 0 0.4 0.4 {layer=8}
T {second followers (PMOS, own well) for the bond pads: I+ and Q+} 100 1790 0 0 0.4 0.4 {layer=8}
T {DC mux: 100 kohm at each input, transmission gates, rail-to-rail buffer, 10 kohm} 100 2190 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=TIP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=TIN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=TQP}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=TQN}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=VIP}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=VIN}
C {devices/ipin.sym} -100 480 0 0 {name=p6 lab=VQP}
C {devices/ipin.sym} -100 510 0 0 {name=p7 lab=VQN}
C {devices/iopin.sym} -100 540 0 0 {name=p8 lab=LIP}
C {devices/iopin.sym} -100 570 0 0 {name=p9 lab=LIN}
C {devices/iopin.sym} -100 600 0 0 {name=p10 lab=LQP}
C {devices/iopin.sym} -100 630 0 0 {name=p11 lab=LQN}
C {devices/ipin.sym} -100 660 0 0 {name=p12 lab=A0}
C {devices/ipin.sym} -100 690 0 0 {name=p13 lab=A1}
C {devices/ipin.sym} -100 720 0 0 {name=p14 lab=A2}
C {devices/ipin.sym} -100 750 0 0 {name=p15 lab=A3}
C {devices/ipin.sym} -100 780 0 0 {name=p16 lab=TA0}
C {devices/ipin.sym} -100 810 0 0 {name=p17 lab=TA1}
C {devices/ipin.sym} -100 840 0 0 {name=p18 lab=TA2}
C {devices/ipin.sym} -100 870 0 0 {name=p19 lab=AM0}
C {devices/ipin.sym} -100 900 0 0 {name=p20 lab=AM1}
C {devices/ipin.sym} -100 930 0 0 {name=p21 lab=AM2}
C {devices/ipin.sym} -100 960 0 0 {name=p22 lab=AM3}
C {devices/ipin.sym} -100 990 0 0 {name=p23 lab=IREF}
C {devices/ipin.sym} -100 1020 0 0 {name=p24 lab=IREF_AM}
C {devices/opin.sym} -100 1050 0 0 {name=p25 lab=PIP}
C {devices/opin.sym} -100 1080 0 0 {name=p26 lab=PIN}
C {devices/opin.sym} -100 1110 0 0 {name=p27 lab=PQP}
C {devices/opin.sym} -100 1140 0 0 {name=p28 lab=PQN}
C {devices/opin.sym} -100 1170 0 0 {name=p29 lab=BI}
C {devices/opin.sym} -100 1200 0 0 {name=p30 lab=BQ}
C {devices/opin.sym} -100 1230 0 0 {name=p31 lab=AMO}
C {devices/opin.sym} -100 1260 0 0 {name=p32 lab=VBT}
C {devices/iopin.sym} -100 1290 0 0 {name=p33 lab=VDD}
C {devices/iopin.sym} -100 1320 0 0 {name=p34 lab=VSS}
C {inv_dig.sym} 200 300 0 0 {name=XI0 }
N 90 280 70 280 {lab=TA0}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=TA0}
N 310 280 330 280 {lab=ta0b}
C {devices/lab_pin.sym} 330 280 0 1 {name=l2 sig_type=std_logic lab=ta0b}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 520 300 0 0 {name=XI2 }
N 410 280 390 280 {lab=TA2}
C {devices/lab_pin.sym} 390 280 0 0 {name=l5 sig_type=std_logic lab=TA2}
N 630 280 650 280 {lab=ta2b}
C {devices/lab_pin.sym} 650 280 0 1 {name=l6 sig_type=std_logic lab=ta2b}
N 630 300 650 300 {lab=VDD}
C {devices/lab_pin.sym} 650 300 0 1 {name=l7 sig_type=std_logic lab=VDD}
N 630 320 650 320 {lab=VSS}
C {devices/lab_pin.sym} 650 320 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {nor2.sym} 840 300 0 0 {name=XNO }
N 730 280 710 280 {lab=TA0}
C {devices/lab_pin.sym} 710 280 0 0 {name=l9 sig_type=std_logic lab=TA0}
N 730 300 710 300 {lab=TA1}
C {devices/lab_pin.sym} 710 300 0 0 {name=l10 sig_type=std_logic lab=TA1}
N 950 280 970 280 {lab=n01}
C {devices/lab_pin.sym} 970 280 0 1 {name=l11 sig_type=std_logic lab=n01}
N 950 300 970 300 {lab=VDD}
C {devices/lab_pin.sym} 970 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
N 950 320 970 320 {lab=VSS}
C {devices/lab_pin.sym} 970 320 0 1 {name=l13 sig_type=std_logic lab=VSS}
C {nand2.sym} 1160 300 0 0 {name=XNA }
N 1050 280 1030 280 {lab=n01}
C {devices/lab_pin.sym} 1030 280 0 0 {name=l14 sig_type=std_logic lab=n01}
N 1050 300 1030 300 {lab=ta2b}
C {devices/lab_pin.sym} 1030 300 0 0 {name=l15 sig_type=std_logic lab=ta2b}
N 1270 280 1290 280 {lab=anyt}
C {devices/lab_pin.sym} 1290 280 0 1 {name=l16 sig_type=std_logic lab=anyt}
N 1270 300 1290 300 {lab=VDD}
C {devices/lab_pin.sym} 1290 300 0 1 {name=l17 sig_type=std_logic lab=VDD}
N 1270 320 1290 320 {lab=VSS}
C {devices/lab_pin.sym} 1290 320 0 1 {name=l18 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 500 0 0 {name=XIA }
N 90 480 70 480 {lab=anyt}
C {devices/lab_pin.sym} 70 480 0 0 {name=l19 sig_type=std_logic lab=anyt}
N 310 480 330 480 {lab=anyb}
C {devices/lab_pin.sym} 330 480 0 1 {name=l20 sig_type=std_logic lab=anyb}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l21 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l22 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 700 0 0 {name=RBH W=1u L=60u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 730 200 750 {lab=VBT}
C {devices/lab_pin.sym} 200 750 0 0 {name=l23 sig_type=std_logic lab=VBT}
N 200 670 200 650 {lab=VDD}
C {devices/lab_pin.sym} 200 650 0 0 {name=l24 sig_type=std_logic lab=VDD}
N 180 700 160 700 {lab=VSS}
C {devices/lab_pin.sym} 160 700 0 0 {name=l25 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 700 0 0 {name=RBL W=1u L=140u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 730 520 750 {lab=VSS}
C {devices/lab_pin.sym} 520 750 0 0 {name=l26 sig_type=std_logic lab=VSS}
N 520 670 520 650 {lab=VBT}
C {devices/lab_pin.sym} 520 650 0 0 {name=l27 sig_type=std_logic lab=VBT}
N 500 700 480 700 {lab=VSS}
C {devices/lab_pin.sym} 480 700 0 0 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 700 0 0 {name=CBT W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 670 840 650 {lab=VBT}
C {devices/lab_pin.sym} 840 650 0 0 {name=l29 sig_type=std_logic lab=VBT}
N 840 730 840 750 {lab=VSS}
C {devices/lab_pin.sym} 840 750 0 0 {name=l30 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 1160 700 0 0 {name=XTIP }
N 1050 670 1030 670 {lab=TIP}
C {devices/lab_pin.sym} 1030 670 0 0 {name=l31 sig_type=std_logic lab=TIP}
N 1050 690 1030 690 {lab=VBT}
C {devices/lab_pin.sym} 1030 690 0 0 {name=l32 sig_type=std_logic lab=VBT}
N 1050 710 1030 710 {lab=TA0}
C {devices/lab_pin.sym} 1030 710 0 0 {name=l33 sig_type=std_logic lab=TA0}
N 1050 730 1030 730 {lab=ta0b}
C {devices/lab_pin.sym} 1030 730 0 0 {name=l34 sig_type=std_logic lab=ta0b}
N 1270 670 1290 670 {lab=LIP}
C {devices/lab_pin.sym} 1290 670 0 1 {name=l35 sig_type=std_logic lab=LIP}
N 1270 690 1290 690 {lab=VDD}
C {devices/lab_pin.sym} 1290 690 0 1 {name=l36 sig_type=std_logic lab=VDD}
N 1270 710 1290 710 {lab=VSS}
C {devices/lab_pin.sym} 1290 710 0 1 {name=l37 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 200 900 0 0 {name=XVIP }
N 90 870 70 870 {lab=VIP}
C {devices/lab_pin.sym} 70 870 0 0 {name=l38 sig_type=std_logic lab=VIP}
N 90 890 70 890 {lab=VBT}
C {devices/lab_pin.sym} 70 890 0 0 {name=l39 sig_type=std_logic lab=VBT}
N 90 910 70 910 {lab=TA2}
C {devices/lab_pin.sym} 70 910 0 0 {name=l40 sig_type=std_logic lab=TA2}
N 90 930 70 930 {lab=ta2b}
C {devices/lab_pin.sym} 70 930 0 0 {name=l41 sig_type=std_logic lab=ta2b}
N 310 870 330 870 {lab=LIP}
C {devices/lab_pin.sym} 330 870 0 1 {name=l42 sig_type=std_logic lab=LIP}
N 310 890 330 890 {lab=VDD}
C {devices/lab_pin.sym} 330 890 0 1 {name=l43 sig_type=std_logic lab=VDD}
N 310 910 330 910 {lab=VSS}
C {devices/lab_pin.sym} 330 910 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 520 900 0 0 {name=XTIN }
N 410 870 390 870 {lab=TIN}
C {devices/lab_pin.sym} 390 870 0 0 {name=l45 sig_type=std_logic lab=TIN}
N 410 890 390 890 {lab=VBT}
C {devices/lab_pin.sym} 390 890 0 0 {name=l46 sig_type=std_logic lab=VBT}
N 410 910 390 910 {lab=TA0}
C {devices/lab_pin.sym} 390 910 0 0 {name=l47 sig_type=std_logic lab=TA0}
N 410 930 390 930 {lab=ta0b}
C {devices/lab_pin.sym} 390 930 0 0 {name=l48 sig_type=std_logic lab=ta0b}
N 630 870 650 870 {lab=LIN}
C {devices/lab_pin.sym} 650 870 0 1 {name=l49 sig_type=std_logic lab=LIN}
N 630 890 650 890 {lab=VDD}
C {devices/lab_pin.sym} 650 890 0 1 {name=l50 sig_type=std_logic lab=VDD}
N 630 910 650 910 {lab=VSS}
C {devices/lab_pin.sym} 650 910 0 1 {name=l51 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 840 900 0 0 {name=XVIN }
N 730 870 710 870 {lab=VIN}
C {devices/lab_pin.sym} 710 870 0 0 {name=l52 sig_type=std_logic lab=VIN}
N 730 890 710 890 {lab=VBT}
C {devices/lab_pin.sym} 710 890 0 0 {name=l53 sig_type=std_logic lab=VBT}
N 730 910 710 910 {lab=TA2}
C {devices/lab_pin.sym} 710 910 0 0 {name=l54 sig_type=std_logic lab=TA2}
N 730 930 710 930 {lab=ta2b}
C {devices/lab_pin.sym} 710 930 0 0 {name=l55 sig_type=std_logic lab=ta2b}
N 950 870 970 870 {lab=LIN}
C {devices/lab_pin.sym} 970 870 0 1 {name=l56 sig_type=std_logic lab=LIN}
N 950 890 970 890 {lab=VDD}
C {devices/lab_pin.sym} 970 890 0 1 {name=l57 sig_type=std_logic lab=VDD}
N 950 910 970 910 {lab=VSS}
C {devices/lab_pin.sym} 970 910 0 1 {name=l58 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 1160 900 0 0 {name=XTQP }
N 1050 870 1030 870 {lab=TQP}
C {devices/lab_pin.sym} 1030 870 0 0 {name=l59 sig_type=std_logic lab=TQP}
N 1050 890 1030 890 {lab=VBT}
C {devices/lab_pin.sym} 1030 890 0 0 {name=l60 sig_type=std_logic lab=VBT}
N 1050 910 1030 910 {lab=TA0}
C {devices/lab_pin.sym} 1030 910 0 0 {name=l61 sig_type=std_logic lab=TA0}
N 1050 930 1030 930 {lab=ta0b}
C {devices/lab_pin.sym} 1030 930 0 0 {name=l62 sig_type=std_logic lab=ta0b}
N 1270 870 1290 870 {lab=LQP}
C {devices/lab_pin.sym} 1290 870 0 1 {name=l63 sig_type=std_logic lab=LQP}
N 1270 890 1290 890 {lab=VDD}
C {devices/lab_pin.sym} 1290 890 0 1 {name=l64 sig_type=std_logic lab=VDD}
N 1270 910 1290 910 {lab=VSS}
C {devices/lab_pin.sym} 1290 910 0 1 {name=l65 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 200 1100 0 0 {name=XVQP }
N 90 1070 70 1070 {lab=VQP}
C {devices/lab_pin.sym} 70 1070 0 0 {name=l66 sig_type=std_logic lab=VQP}
N 90 1090 70 1090 {lab=VBT}
C {devices/lab_pin.sym} 70 1090 0 0 {name=l67 sig_type=std_logic lab=VBT}
N 90 1110 70 1110 {lab=TA2}
C {devices/lab_pin.sym} 70 1110 0 0 {name=l68 sig_type=std_logic lab=TA2}
N 90 1130 70 1130 {lab=ta2b}
C {devices/lab_pin.sym} 70 1130 0 0 {name=l69 sig_type=std_logic lab=ta2b}
N 310 1070 330 1070 {lab=LQP}
C {devices/lab_pin.sym} 330 1070 0 1 {name=l70 sig_type=std_logic lab=LQP}
N 310 1090 330 1090 {lab=VDD}
C {devices/lab_pin.sym} 330 1090 0 1 {name=l71 sig_type=std_logic lab=VDD}
N 310 1110 330 1110 {lab=VSS}
C {devices/lab_pin.sym} 330 1110 0 1 {name=l72 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 520 1100 0 0 {name=XTQN }
N 410 1070 390 1070 {lab=TQN}
C {devices/lab_pin.sym} 390 1070 0 0 {name=l73 sig_type=std_logic lab=TQN}
N 410 1090 390 1090 {lab=VBT}
C {devices/lab_pin.sym} 390 1090 0 0 {name=l74 sig_type=std_logic lab=VBT}
N 410 1110 390 1110 {lab=TA0}
C {devices/lab_pin.sym} 390 1110 0 0 {name=l75 sig_type=std_logic lab=TA0}
N 410 1130 390 1130 {lab=ta0b}
C {devices/lab_pin.sym} 390 1130 0 0 {name=l76 sig_type=std_logic lab=ta0b}
N 630 1070 650 1070 {lab=LQN}
C {devices/lab_pin.sym} 650 1070 0 1 {name=l77 sig_type=std_logic lab=LQN}
N 630 1090 650 1090 {lab=VDD}
C {devices/lab_pin.sym} 650 1090 0 1 {name=l78 sig_type=std_logic lab=VDD}
N 630 1110 650 1110 {lab=VSS}
C {devices/lab_pin.sym} 650 1110 0 1 {name=l79 sig_type=std_logic lab=VSS}
C {tap_sf.sym} 840 1100 0 0 {name=XVQN }
N 730 1070 710 1070 {lab=VQN}
C {devices/lab_pin.sym} 710 1070 0 0 {name=l80 sig_type=std_logic lab=VQN}
N 730 1090 710 1090 {lab=VBT}
C {devices/lab_pin.sym} 710 1090 0 0 {name=l81 sig_type=std_logic lab=VBT}
N 730 1110 710 1110 {lab=TA2}
C {devices/lab_pin.sym} 710 1110 0 0 {name=l82 sig_type=std_logic lab=TA2}
N 730 1130 710 1130 {lab=ta2b}
C {devices/lab_pin.sym} 710 1130 0 0 {name=l83 sig_type=std_logic lab=ta2b}
N 950 1070 970 1070 {lab=LQN}
C {devices/lab_pin.sym} 970 1070 0 1 {name=l84 sig_type=std_logic lab=LQN}
N 950 1090 970 1090 {lab=VDD}
C {devices/lab_pin.sym} 970 1090 0 1 {name=l85 sig_type=std_logic lab=VDD}
N 950 1110 970 1110 {lab=VSS}
C {devices/lab_pin.sym} 970 1110 0 1 {name=l86 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1300 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1270 220 1250 {lab=IREF}
C {devices/lab_pin.sym} 220 1250 0 0 {name=l87 sig_type=std_logic lab=IREF}
N 180 1300 160 1300 {lab=IREF}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l88 sig_type=std_logic lab=IREF}
N 220 1330 220 1350 {lab=VSS}
C {devices/lab_pin.sym} 220 1350 0 0 {name=l89 sig_type=std_logic lab=VSS}
N 220 1300 240 1300 {lab=VSS}
C {devices/lab_pin.sym} 240 1300 0 1 {name=l90 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1300 0 0 {name=MGN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1270 540 1250 {lab=nbt}
C {devices/lab_pin.sym} 540 1250 0 0 {name=l91 sig_type=std_logic lab=nbt}
N 500 1300 480 1300 {lab=anyt}
C {devices/lab_pin.sym} 480 1300 0 0 {name=l92 sig_type=std_logic lab=anyt}
N 540 1330 540 1350 {lab=IREF}
C {devices/lab_pin.sym} 540 1350 0 0 {name=l93 sig_type=std_logic lab=IREF}
N 540 1300 560 1300 {lab=VSS}
C {devices/lab_pin.sym} 560 1300 0 1 {name=l94 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 1300 0 0 {name=MGP L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1330 860 1350 {lab=nbt}
C {devices/lab_pin.sym} 860 1350 0 0 {name=l95 sig_type=std_logic lab=nbt}
N 820 1300 800 1300 {lab=anyb}
C {devices/lab_pin.sym} 800 1300 0 0 {name=l96 sig_type=std_logic lab=anyb}
N 860 1270 860 1250 {lab=IREF}
C {devices/lab_pin.sym} 860 1250 0 0 {name=l97 sig_type=std_logic lab=IREF}
N 860 1300 880 1300 {lab=VDD}
C {devices/lab_pin.sym} 880 1300 0 1 {name=l98 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1160 1300 0 0 {name=MGD L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1180 1270 1180 1250 {lab=nbt}
C {devices/lab_pin.sym} 1180 1250 0 0 {name=l99 sig_type=std_logic lab=nbt}
N 1140 1300 1120 1300 {lab=anyb}
C {devices/lab_pin.sym} 1120 1300 0 0 {name=l100 sig_type=std_logic lab=anyb}
N 1180 1330 1180 1350 {lab=VSS}
C {devices/lab_pin.sym} 1180 1350 0 0 {name=l101 sig_type=std_logic lab=VSS}
N 1180 1300 1200 1300 {lab=VSS}
C {devices/lab_pin.sym} 1200 1300 0 1 {name=l102 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1500 0 0 {name=MTIP L=2u W=160u nf=20 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1470 220 1450 {lab=LIP}
C {devices/lab_pin.sym} 220 1450 0 0 {name=l103 sig_type=std_logic lab=LIP}
N 180 1500 160 1500 {lab=nbt}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l104 sig_type=std_logic lab=nbt}
N 220 1530 220 1550 {lab=VSS}
C {devices/lab_pin.sym} 220 1550 0 0 {name=l105 sig_type=std_logic lab=VSS}
N 220 1500 240 1500 {lab=VSS}
C {devices/lab_pin.sym} 240 1500 0 1 {name=l106 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 1500 0 0 {name=RPIP W=10u L=1u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 1530 520 1550 {lab=PIP}
C {devices/lab_pin.sym} 520 1550 0 0 {name=l107 sig_type=std_logic lab=PIP}
N 520 1470 520 1450 {lab=LIP}
C {devices/lab_pin.sym} 520 1450 0 0 {name=l108 sig_type=std_logic lab=LIP}
N 500 1500 480 1500 {lab=VSS}
C {devices/lab_pin.sym} 480 1500 0 0 {name=l109 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 1500 0 0 {name=MTIN L=2u W=160u nf=20 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1470 860 1450 {lab=LIN}
C {devices/lab_pin.sym} 860 1450 0 0 {name=l110 sig_type=std_logic lab=LIN}
N 820 1500 800 1500 {lab=nbt}
C {devices/lab_pin.sym} 800 1500 0 0 {name=l111 sig_type=std_logic lab=nbt}
N 860 1530 860 1550 {lab=VSS}
C {devices/lab_pin.sym} 860 1550 0 0 {name=l112 sig_type=std_logic lab=VSS}
N 860 1500 880 1500 {lab=VSS}
C {devices/lab_pin.sym} 880 1500 0 1 {name=l113 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 1500 0 0 {name=RPIN W=10u L=1u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 1530 1160 1550 {lab=PIN}
C {devices/lab_pin.sym} 1160 1550 0 0 {name=l114 sig_type=std_logic lab=PIN}
N 1160 1470 1160 1450 {lab=LIN}
C {devices/lab_pin.sym} 1160 1450 0 0 {name=l115 sig_type=std_logic lab=LIN}
N 1140 1500 1120 1500 {lab=VSS}
C {devices/lab_pin.sym} 1120 1500 0 0 {name=l116 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1700 0 0 {name=MTQP L=2u W=160u nf=20 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1670 220 1650 {lab=LQP}
C {devices/lab_pin.sym} 220 1650 0 0 {name=l117 sig_type=std_logic lab=LQP}
N 180 1700 160 1700 {lab=nbt}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l118 sig_type=std_logic lab=nbt}
N 220 1730 220 1750 {lab=VSS}
C {devices/lab_pin.sym} 220 1750 0 0 {name=l119 sig_type=std_logic lab=VSS}
N 220 1700 240 1700 {lab=VSS}
C {devices/lab_pin.sym} 240 1700 0 1 {name=l120 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 1700 0 0 {name=RPQP W=10u L=1u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 1730 520 1750 {lab=PQP}
C {devices/lab_pin.sym} 520 1750 0 0 {name=l121 sig_type=std_logic lab=PQP}
N 520 1670 520 1650 {lab=LQP}
C {devices/lab_pin.sym} 520 1650 0 0 {name=l122 sig_type=std_logic lab=LQP}
N 500 1700 480 1700 {lab=VSS}
C {devices/lab_pin.sym} 480 1700 0 0 {name=l123 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 1700 0 0 {name=MTQN L=2u W=160u nf=20 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1670 860 1650 {lab=LQN}
C {devices/lab_pin.sym} 860 1650 0 0 {name=l124 sig_type=std_logic lab=LQN}
N 820 1700 800 1700 {lab=nbt}
C {devices/lab_pin.sym} 800 1700 0 0 {name=l125 sig_type=std_logic lab=nbt}
N 860 1730 860 1750 {lab=VSS}
C {devices/lab_pin.sym} 860 1750 0 0 {name=l126 sig_type=std_logic lab=VSS}
N 860 1700 880 1700 {lab=VSS}
C {devices/lab_pin.sym} 880 1700 0 1 {name=l127 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 1700 0 0 {name=RPQN W=10u L=1u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 1730 1160 1750 {lab=PQN}
C {devices/lab_pin.sym} 1160 1750 0 0 {name=l128 sig_type=std_logic lab=PQN}
N 1160 1670 1160 1650 {lab=LQN}
C {devices/lab_pin.sym} 1160 1650 0 0 {name=l129 sig_type=std_logic lab=LQN}
N 1140 1700 1120 1700 {lab=VSS}
C {devices/lab_pin.sym} 1120 1700 0 0 {name=l130 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1900 0 0 {name=MNB L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1870 220 1850 {lab=pbt}
C {devices/lab_pin.sym} 220 1850 0 0 {name=l131 sig_type=std_logic lab=pbt}
N 180 1900 160 1900 {lab=nbt}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l132 sig_type=std_logic lab=nbt}
N 220 1930 220 1950 {lab=VSS}
C {devices/lab_pin.sym} 220 1950 0 0 {name=l133 sig_type=std_logic lab=VSS}
N 220 1900 240 1900 {lab=VSS}
C {devices/lab_pin.sym} 240 1900 0 1 {name=l134 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 1900 0 0 {name=MPB L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 1930 540 1950 {lab=pbt}
C {devices/lab_pin.sym} 540 1950 0 0 {name=l135 sig_type=std_logic lab=pbt}
N 500 1900 480 1900 {lab=pbt}
C {devices/lab_pin.sym} 480 1900 0 0 {name=l136 sig_type=std_logic lab=pbt}
N 540 1870 540 1850 {lab=VDD}
C {devices/lab_pin.sym} 540 1850 0 0 {name=l137 sig_type=std_logic lab=VDD}
N 540 1900 560 1900 {lab=VDD}
C {devices/lab_pin.sym} 560 1900 0 1 {name=l138 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 1900 0 0 {name=MCIP L=2u W=320u nf=40 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1930 860 1950 {lab=sIP}
C {devices/lab_pin.sym} 860 1950 0 0 {name=l139 sig_type=std_logic lab=sIP}
N 820 1900 800 1900 {lab=pbt}
C {devices/lab_pin.sym} 800 1900 0 0 {name=l140 sig_type=std_logic lab=pbt}
N 860 1870 860 1850 {lab=VDD}
C {devices/lab_pin.sym} 860 1850 0 0 {name=l141 sig_type=std_logic lab=VDD}
N 860 1900 880 1900 {lab=VDD}
C {devices/lab_pin.sym} 880 1900 0 1 {name=l142 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 1900 0 0 {name=MFIP L=0.5u W=40u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 1930 1180 1950 {lab=VSS}
C {devices/lab_pin.sym} 1180 1950 0 0 {name=l143 sig_type=std_logic lab=VSS}
N 1140 1900 1120 1900 {lab=LIP}
C {devices/lab_pin.sym} 1120 1900 0 0 {name=l144 sig_type=std_logic lab=LIP}
N 1180 1870 1180 1850 {lab=sIP}
C {devices/lab_pin.sym} 1180 1850 0 0 {name=l145 sig_type=std_logic lab=sIP}
N 1180 1900 1200 1900 {lab=sIP}
C {devices/lab_pin.sym} 1200 1900 0 1 {name=l146 sig_type=std_logic lab=sIP}
C {symbols/ppolyf_u_1k.sym} 200 2100 0 0 {name=ROIP W=10u L=1u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 2130 200 2150 {lab=BI}
C {devices/lab_pin.sym} 200 2150 0 0 {name=l147 sig_type=std_logic lab=BI}
N 200 2070 200 2050 {lab=sIP}
C {devices/lab_pin.sym} 200 2050 0 0 {name=l148 sig_type=std_logic lab=sIP}
N 180 2100 160 2100 {lab=VSS}
C {devices/lab_pin.sym} 160 2100 0 0 {name=l149 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 2100 0 0 {name=MCQP L=2u W=320u nf=40 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2130 540 2150 {lab=sQP}
C {devices/lab_pin.sym} 540 2150 0 0 {name=l150 sig_type=std_logic lab=sQP}
N 500 2100 480 2100 {lab=pbt}
C {devices/lab_pin.sym} 480 2100 0 0 {name=l151 sig_type=std_logic lab=pbt}
N 540 2070 540 2050 {lab=VDD}
C {devices/lab_pin.sym} 540 2050 0 0 {name=l152 sig_type=std_logic lab=VDD}
N 540 2100 560 2100 {lab=VDD}
C {devices/lab_pin.sym} 560 2100 0 1 {name=l153 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 2100 0 0 {name=MFQP L=0.5u W=40u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 2130 860 2150 {lab=VSS}
C {devices/lab_pin.sym} 860 2150 0 0 {name=l154 sig_type=std_logic lab=VSS}
N 820 2100 800 2100 {lab=LQP}
C {devices/lab_pin.sym} 800 2100 0 0 {name=l155 sig_type=std_logic lab=LQP}
N 860 2070 860 2050 {lab=sQP}
C {devices/lab_pin.sym} 860 2050 0 0 {name=l156 sig_type=std_logic lab=sQP}
N 860 2100 880 2100 {lab=sQP}
C {devices/lab_pin.sym} 880 2100 0 1 {name=l157 sig_type=std_logic lab=sQP}
C {symbols/ppolyf_u_1k.sym} 1160 2100 0 0 {name=ROQP W=10u L=1u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 2130 1160 2150 {lab=BQ}
C {devices/lab_pin.sym} 1160 2150 0 0 {name=l158 sig_type=std_logic lab=BQ}
N 1160 2070 1160 2050 {lab=sQP}
C {devices/lab_pin.sym} 1160 2050 0 0 {name=l159 sig_type=std_logic lab=sQP}
N 1140 2100 1120 2100 {lab=VSS}
C {devices/lab_pin.sym} 1120 2100 0 0 {name=l160 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 2300 0 0 {name=XIM0 }
N 90 2280 70 2280 {lab=AM0}
C {devices/lab_pin.sym} 70 2280 0 0 {name=l161 sig_type=std_logic lab=AM0}
N 310 2280 330 2280 {lab=am0b}
C {devices/lab_pin.sym} 330 2280 0 1 {name=l162 sig_type=std_logic lab=am0b}
N 310 2300 330 2300 {lab=VDD}
C {devices/lab_pin.sym} 330 2300 0 1 {name=l163 sig_type=std_logic lab=VDD}
N 310 2320 330 2320 {lab=VSS}
C {devices/lab_pin.sym} 330 2320 0 1 {name=l164 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 2300 0 0 {name=RA0 W=1u L=100u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 2330 520 2350 {lab=ar0}
C {devices/lab_pin.sym} 520 2350 0 0 {name=l165 sig_type=std_logic lab=ar0}
N 520 2270 520 2250 {lab=A0}
C {devices/lab_pin.sym} 520 2250 0 0 {name=l166 sig_type=std_logic lab=A0}
N 500 2300 480 2300 {lab=VSS}
C {devices/lab_pin.sym} 480 2300 0 0 {name=l167 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 2300 0 0 {name=MAN0 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 2270 860 2250 {lab=am}
C {devices/lab_pin.sym} 860 2250 0 0 {name=l168 sig_type=std_logic lab=am}
N 820 2300 800 2300 {lab=AM0}
C {devices/lab_pin.sym} 800 2300 0 0 {name=l169 sig_type=std_logic lab=AM0}
N 860 2330 860 2350 {lab=ar0}
C {devices/lab_pin.sym} 860 2350 0 0 {name=l170 sig_type=std_logic lab=ar0}
N 860 2300 880 2300 {lab=VSS}
C {devices/lab_pin.sym} 880 2300 0 1 {name=l171 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 2300 0 0 {name=MAP0 L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2330 1180 2350 {lab=am}
C {devices/lab_pin.sym} 1180 2350 0 0 {name=l172 sig_type=std_logic lab=am}
N 1140 2300 1120 2300 {lab=am0b}
C {devices/lab_pin.sym} 1120 2300 0 0 {name=l173 sig_type=std_logic lab=am0b}
N 1180 2270 1180 2250 {lab=ar0}
C {devices/lab_pin.sym} 1180 2250 0 0 {name=l174 sig_type=std_logic lab=ar0}
N 1180 2300 1200 2300 {lab=VDD}
C {devices/lab_pin.sym} 1200 2300 0 1 {name=l175 sig_type=std_logic lab=VDD}
C {inv_dig.sym} 200 2500 0 0 {name=XIM1 }
N 90 2480 70 2480 {lab=AM1}
C {devices/lab_pin.sym} 70 2480 0 0 {name=l176 sig_type=std_logic lab=AM1}
N 310 2480 330 2480 {lab=am1b}
C {devices/lab_pin.sym} 330 2480 0 1 {name=l177 sig_type=std_logic lab=am1b}
N 310 2500 330 2500 {lab=VDD}
C {devices/lab_pin.sym} 330 2500 0 1 {name=l178 sig_type=std_logic lab=VDD}
N 310 2520 330 2520 {lab=VSS}
C {devices/lab_pin.sym} 330 2520 0 1 {name=l179 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 2500 0 0 {name=RA1 W=1u L=100u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 2530 520 2550 {lab=ar1}
C {devices/lab_pin.sym} 520 2550 0 0 {name=l180 sig_type=std_logic lab=ar1}
N 520 2470 520 2450 {lab=A1}
C {devices/lab_pin.sym} 520 2450 0 0 {name=l181 sig_type=std_logic lab=A1}
N 500 2500 480 2500 {lab=VSS}
C {devices/lab_pin.sym} 480 2500 0 0 {name=l182 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 2500 0 0 {name=MAN1 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 2470 860 2450 {lab=am}
C {devices/lab_pin.sym} 860 2450 0 0 {name=l183 sig_type=std_logic lab=am}
N 820 2500 800 2500 {lab=AM1}
C {devices/lab_pin.sym} 800 2500 0 0 {name=l184 sig_type=std_logic lab=AM1}
N 860 2530 860 2550 {lab=ar1}
C {devices/lab_pin.sym} 860 2550 0 0 {name=l185 sig_type=std_logic lab=ar1}
N 860 2500 880 2500 {lab=VSS}
C {devices/lab_pin.sym} 880 2500 0 1 {name=l186 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 2500 0 0 {name=MAP1 L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2530 1180 2550 {lab=am}
C {devices/lab_pin.sym} 1180 2550 0 0 {name=l187 sig_type=std_logic lab=am}
N 1140 2500 1120 2500 {lab=am1b}
C {devices/lab_pin.sym} 1120 2500 0 0 {name=l188 sig_type=std_logic lab=am1b}
N 1180 2470 1180 2450 {lab=ar1}
C {devices/lab_pin.sym} 1180 2450 0 0 {name=l189 sig_type=std_logic lab=ar1}
N 1180 2500 1200 2500 {lab=VDD}
C {devices/lab_pin.sym} 1200 2500 0 1 {name=l190 sig_type=std_logic lab=VDD}
C {inv_dig.sym} 200 2700 0 0 {name=XIM2 }
N 90 2680 70 2680 {lab=AM2}
C {devices/lab_pin.sym} 70 2680 0 0 {name=l191 sig_type=std_logic lab=AM2}
N 310 2680 330 2680 {lab=am2b}
C {devices/lab_pin.sym} 330 2680 0 1 {name=l192 sig_type=std_logic lab=am2b}
N 310 2700 330 2700 {lab=VDD}
C {devices/lab_pin.sym} 330 2700 0 1 {name=l193 sig_type=std_logic lab=VDD}
N 310 2720 330 2720 {lab=VSS}
C {devices/lab_pin.sym} 330 2720 0 1 {name=l194 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 2700 0 0 {name=RA2 W=1u L=100u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 2730 520 2750 {lab=ar2}
C {devices/lab_pin.sym} 520 2750 0 0 {name=l195 sig_type=std_logic lab=ar2}
N 520 2670 520 2650 {lab=A2}
C {devices/lab_pin.sym} 520 2650 0 0 {name=l196 sig_type=std_logic lab=A2}
N 500 2700 480 2700 {lab=VSS}
C {devices/lab_pin.sym} 480 2700 0 0 {name=l197 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 2700 0 0 {name=MAN2 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 2670 860 2650 {lab=am}
C {devices/lab_pin.sym} 860 2650 0 0 {name=l198 sig_type=std_logic lab=am}
N 820 2700 800 2700 {lab=AM2}
C {devices/lab_pin.sym} 800 2700 0 0 {name=l199 sig_type=std_logic lab=AM2}
N 860 2730 860 2750 {lab=ar2}
C {devices/lab_pin.sym} 860 2750 0 0 {name=l200 sig_type=std_logic lab=ar2}
N 860 2700 880 2700 {lab=VSS}
C {devices/lab_pin.sym} 880 2700 0 1 {name=l201 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 2700 0 0 {name=MAP2 L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2730 1180 2750 {lab=am}
C {devices/lab_pin.sym} 1180 2750 0 0 {name=l202 sig_type=std_logic lab=am}
N 1140 2700 1120 2700 {lab=am2b}
C {devices/lab_pin.sym} 1120 2700 0 0 {name=l203 sig_type=std_logic lab=am2b}
N 1180 2670 1180 2650 {lab=ar2}
C {devices/lab_pin.sym} 1180 2650 0 0 {name=l204 sig_type=std_logic lab=ar2}
N 1180 2700 1200 2700 {lab=VDD}
C {devices/lab_pin.sym} 1200 2700 0 1 {name=l205 sig_type=std_logic lab=VDD}
C {inv_dig.sym} 200 2900 0 0 {name=XIM3 }
N 90 2880 70 2880 {lab=AM3}
C {devices/lab_pin.sym} 70 2880 0 0 {name=l206 sig_type=std_logic lab=AM3}
N 310 2880 330 2880 {lab=am3b}
C {devices/lab_pin.sym} 330 2880 0 1 {name=l207 sig_type=std_logic lab=am3b}
N 310 2900 330 2900 {lab=VDD}
C {devices/lab_pin.sym} 330 2900 0 1 {name=l208 sig_type=std_logic lab=VDD}
N 310 2920 330 2920 {lab=VSS}
C {devices/lab_pin.sym} 330 2920 0 1 {name=l209 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 2900 0 0 {name=RA3 W=1u L=100u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 2930 520 2950 {lab=ar3}
C {devices/lab_pin.sym} 520 2950 0 0 {name=l210 sig_type=std_logic lab=ar3}
N 520 2870 520 2850 {lab=A3}
C {devices/lab_pin.sym} 520 2850 0 0 {name=l211 sig_type=std_logic lab=A3}
N 500 2900 480 2900 {lab=VSS}
C {devices/lab_pin.sym} 480 2900 0 0 {name=l212 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 2900 0 0 {name=MAN3 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 2870 860 2850 {lab=am}
C {devices/lab_pin.sym} 860 2850 0 0 {name=l213 sig_type=std_logic lab=am}
N 820 2900 800 2900 {lab=AM3}
C {devices/lab_pin.sym} 800 2900 0 0 {name=l214 sig_type=std_logic lab=AM3}
N 860 2930 860 2950 {lab=ar3}
C {devices/lab_pin.sym} 860 2950 0 0 {name=l215 sig_type=std_logic lab=ar3}
N 860 2900 880 2900 {lab=VSS}
C {devices/lab_pin.sym} 880 2900 0 1 {name=l216 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 2900 0 0 {name=MAP3 L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2930 1180 2950 {lab=am}
C {devices/lab_pin.sym} 1180 2950 0 0 {name=l217 sig_type=std_logic lab=am}
N 1140 2900 1120 2900 {lab=am3b}
C {devices/lab_pin.sym} 1120 2900 0 0 {name=l218 sig_type=std_logic lab=am3b}
N 1180 2870 1180 2850 {lab=ar3}
C {devices/lab_pin.sym} 1180 2850 0 0 {name=l219 sig_type=std_logic lab=ar3}
N 1180 2900 1200 2900 {lab=VDD}
C {devices/lab_pin.sym} 1200 2900 0 1 {name=l220 sig_type=std_logic lab=VDD}
C {r2r_buf.sym} 200 3100 0 0 {name=XAB }
N 90 3080 70 3080 {lab=am}
C {devices/lab_pin.sym} 70 3080 0 0 {name=l221 sig_type=std_logic lab=am}
N 90 3100 70 3100 {lab=IREF_AM}
C {devices/lab_pin.sym} 70 3100 0 0 {name=l222 sig_type=std_logic lab=IREF_AM}
N 310 3080 330 3080 {lab=amb}
C {devices/lab_pin.sym} 330 3080 0 1 {name=l223 sig_type=std_logic lab=amb}
N 310 3100 330 3100 {lab=VDD}
C {devices/lab_pin.sym} 330 3100 0 1 {name=l224 sig_type=std_logic lab=VDD}
N 310 3120 330 3120 {lab=VSS}
C {devices/lab_pin.sym} 330 3120 0 1 {name=l225 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 3100 0 0 {name=RAM W=1u L=10u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 3130 520 3150 {lab=AMO}
C {devices/lab_pin.sym} 520 3150 0 0 {name=l226 sig_type=std_logic lab=AMO}
N 520 3070 520 3050 {lab=amb}
C {devices/lab_pin.sym} 520 3050 0 0 {name=l227 sig_type=std_logic lab=amb}
N 500 3100 480 3100 {lab=VSS}
C {devices/lab_pin.sym} 480 3100 0 0 {name=l228 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 3600 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
