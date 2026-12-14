v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Parasitic-Insensitive 4-Switch SC Master Auto-Tuner (5x5u Unit MIM + 1/2 Dummies)} 100 80 0 0 0.6 0.6 {}
T {non-overlapping 2-phase clock generator (from 16.368 MHz REFCK)} 100 190 0 0 0.4 0.4 {layer=8}
T {local 50 uA -> small-signal test current I0 = 1.56 uA (1:32 MOS ratio)} 100 790 0 0 0.4 0.4 {layer=8}
T {Branch 1: Diode-connected replica gm_unit_r5 driven by 2*I0 (3.12 uA -> Gm_se = 2*fREF*Csc)} 100 1190 0 0 0.4 0.4 {layer=8}
T {Branch 2: Parasitic-Insensitive 4-Switch Diff SC Resistor driven by I0 (1.56 uA)} 100 1390 0 0 0.4 0.4 {layer=8}
T {Differential-Difference Error OTA -> VTN (forces gp-gn = sp-sn)} 100 4590 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=REFCK}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IREF}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=VCM}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=BWK}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=BWN}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=VTN}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VDD}
C {devices/iopin.sym} -100 510 0 0 {name=p7 lab=VSS}
C {inv_dig.sym} 200 300 0 0 {name=XC0 }
N 90 280 70 280 {lab=REFCK}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=REFCK}
N 310 280 330 280 {lab=ckb}
C {devices/lab_pin.sym} 330 280 0 1 {name=l2 sig_type=std_logic lab=ckb}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {nor2.sym} 520 300 0 0 {name=XNA }
N 410 280 390 280 {lab=REFCK}
C {devices/lab_pin.sym} 390 280 0 0 {name=l5 sig_type=std_logic lab=REFCK}
N 410 300 390 300 {lab=p2b}
C {devices/lab_pin.sym} 390 300 0 0 {name=l6 sig_type=std_logic lab=p2b}
N 630 280 650 280 {lab=a1}
C {devices/lab_pin.sym} 650 280 0 1 {name=l7 sig_type=std_logic lab=a1}
N 630 300 650 300 {lab=VDD}
C {devices/lab_pin.sym} 650 300 0 1 {name=l8 sig_type=std_logic lab=VDD}
N 630 320 650 320 {lab=VSS}
C {devices/lab_pin.sym} 650 320 0 1 {name=l9 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 840 300 0 0 {name=XA1 }
N 730 280 710 280 {lab=a1}
C {devices/lab_pin.sym} 710 280 0 0 {name=l10 sig_type=std_logic lab=a1}
N 950 280 970 280 {lab=a2}
C {devices/lab_pin.sym} 970 280 0 1 {name=l11 sig_type=std_logic lab=a2}
N 950 300 970 300 {lab=VDD}
C {devices/lab_pin.sym} 970 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
N 950 320 970 320 {lab=VSS}
C {devices/lab_pin.sym} 970 320 0 1 {name=l13 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1160 300 0 0 {name=XA2 }
N 1050 280 1030 280 {lab=a2}
C {devices/lab_pin.sym} 1030 280 0 0 {name=l14 sig_type=std_logic lab=a2}
N 1270 280 1290 280 {lab=p1b}
C {devices/lab_pin.sym} 1290 280 0 1 {name=l15 sig_type=std_logic lab=p1b}
N 1270 300 1290 300 {lab=VDD}
C {devices/lab_pin.sym} 1290 300 0 1 {name=l16 sig_type=std_logic lab=VDD}
N 1270 320 1290 320 {lab=VSS}
C {devices/lab_pin.sym} 1290 320 0 1 {name=l17 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 500 0 0 {name=XA3 }
N 90 480 70 480 {lab=p1b}
C {devices/lab_pin.sym} 70 480 0 0 {name=l18 sig_type=std_logic lab=p1b}
N 310 480 330 480 {lab=p1}
C {devices/lab_pin.sym} 330 480 0 1 {name=l19 sig_type=std_logic lab=p1}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l21 sig_type=std_logic lab=VSS}
C {nor2.sym} 520 500 0 0 {name=XNB }
N 410 480 390 480 {lab=ckb}
C {devices/lab_pin.sym} 390 480 0 0 {name=l22 sig_type=std_logic lab=ckb}
N 410 500 390 500 {lab=p1b}
C {devices/lab_pin.sym} 390 500 0 0 {name=l23 sig_type=std_logic lab=p1b}
N 630 480 650 480 {lab=b1}
C {devices/lab_pin.sym} 650 480 0 1 {name=l24 sig_type=std_logic lab=b1}
N 630 500 650 500 {lab=VDD}
C {devices/lab_pin.sym} 650 500 0 1 {name=l25 sig_type=std_logic lab=VDD}
N 630 520 650 520 {lab=VSS}
C {devices/lab_pin.sym} 650 520 0 1 {name=l26 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 840 500 0 0 {name=XB1 }
N 730 480 710 480 {lab=b1}
C {devices/lab_pin.sym} 710 480 0 0 {name=l27 sig_type=std_logic lab=b1}
N 950 480 970 480 {lab=b2}
C {devices/lab_pin.sym} 970 480 0 1 {name=l28 sig_type=std_logic lab=b2}
N 950 500 970 500 {lab=VDD}
C {devices/lab_pin.sym} 970 500 0 1 {name=l29 sig_type=std_logic lab=VDD}
N 950 520 970 520 {lab=VSS}
C {devices/lab_pin.sym} 970 520 0 1 {name=l30 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1160 500 0 0 {name=XB2 }
N 1050 480 1030 480 {lab=b2}
C {devices/lab_pin.sym} 1030 480 0 0 {name=l31 sig_type=std_logic lab=b2}
N 1270 480 1290 480 {lab=p2b}
C {devices/lab_pin.sym} 1290 480 0 1 {name=l32 sig_type=std_logic lab=p2b}
N 1270 500 1290 500 {lab=VDD}
C {devices/lab_pin.sym} 1290 500 0 1 {name=l33 sig_type=std_logic lab=VDD}
N 1270 520 1290 520 {lab=VSS}
C {devices/lab_pin.sym} 1290 520 0 1 {name=l34 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 700 0 0 {name=XB3 }
N 90 680 70 680 {lab=p2b}
C {devices/lab_pin.sym} 70 680 0 0 {name=l35 sig_type=std_logic lab=p2b}
N 310 680 330 680 {lab=p2}
C {devices/lab_pin.sym} 330 680 0 1 {name=l36 sig_type=std_logic lab=p2}
N 310 700 330 700 {lab=VDD}
C {devices/lab_pin.sym} 330 700 0 1 {name=l37 sig_type=std_logic lab=VDD}
N 310 720 330 720 {lab=VSS}
C {devices/lab_pin.sym} 330 720 0 1 {name=l38 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=IREF}
C {devices/lab_pin.sym} 220 850 0 0 {name=l39 sig_type=std_logic lab=IREF}
N 180 900 160 900 {lab=IREF}
C {devices/lab_pin.sym} 160 900 0 0 {name=l40 sig_type=std_logic lab=IREF}
N 220 930 220 950 {lab=VSS}
C {devices/lab_pin.sym} 220 950 0 0 {name=l41 sig_type=std_logic lab=VSS}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l42 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 900 0 0 {name=MN_S1 L=4u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 870 540 850 {lab=pb0}
C {devices/lab_pin.sym} 540 850 0 0 {name=l43 sig_type=std_logic lab=pb0}
N 500 900 480 900 {lab=IREF}
C {devices/lab_pin.sym} 480 900 0 0 {name=l44 sig_type=std_logic lab=IREF}
N 540 930 540 950 {lab=VSS}
C {devices/lab_pin.sym} 540 950 0 0 {name=l45 sig_type=std_logic lab=VSS}
N 540 900 560 900 {lab=VSS}
C {devices/lab_pin.sym} 560 900 0 1 {name=l46 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 900 0 0 {name=MP_S1 L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 930 860 950 {lab=pb0}
C {devices/lab_pin.sym} 860 950 0 0 {name=l47 sig_type=std_logic lab=pb0}
N 820 900 800 900 {lab=pb0}
C {devices/lab_pin.sym} 800 900 0 0 {name=l48 sig_type=std_logic lab=pb0}
N 860 870 860 850 {lab=VDD}
C {devices/lab_pin.sym} 860 850 0 0 {name=l49 sig_type=std_logic lab=VDD}
N 860 900 880 900 {lab=VDD}
C {devices/lab_pin.sym} 880 900 0 1 {name=l50 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 900 0 0 {name=MP_S2 L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 930 1180 950 {lab=nb0}
C {devices/lab_pin.sym} 1180 950 0 0 {name=l51 sig_type=std_logic lab=nb0}
N 1140 900 1120 900 {lab=pb0}
C {devices/lab_pin.sym} 1120 900 0 0 {name=l52 sig_type=std_logic lab=pb0}
N 1180 870 1180 850 {lab=VDD}
C {devices/lab_pin.sym} 1180 850 0 0 {name=l53 sig_type=std_logic lab=VDD}
N 1180 900 1200 900 {lab=VDD}
C {devices/lab_pin.sym} 1200 900 0 1 {name=l54 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=MN_S2 L=2u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=nb0}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l55 sig_type=std_logic lab=nb0}
N 180 1100 160 1100 {lab=nb0}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l56 sig_type=std_logic lab=nb0}
N 220 1130 220 1150 {lab=VSS}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l57 sig_type=std_logic lab=VSS}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l58 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1100 0 0 {name=MN_P1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1070 540 1050 {lab=pb_loc}
C {devices/lab_pin.sym} 540 1050 0 0 {name=l59 sig_type=std_logic lab=pb_loc}
N 500 1100 480 1100 {lab=IREF}
C {devices/lab_pin.sym} 480 1100 0 0 {name=l60 sig_type=std_logic lab=IREF}
N 540 1130 540 1150 {lab=VSS}
C {devices/lab_pin.sym} 540 1150 0 0 {name=l61 sig_type=std_logic lab=VSS}
N 540 1100 560 1100 {lab=VSS}
C {devices/lab_pin.sym} 560 1100 0 1 {name=l62 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 1100 0 0 {name=MP_P1 L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1130 860 1150 {lab=pb_loc}
C {devices/lab_pin.sym} 860 1150 0 0 {name=l63 sig_type=std_logic lab=pb_loc}
N 820 1100 800 1100 {lab=pb_loc}
C {devices/lab_pin.sym} 800 1100 0 0 {name=l64 sig_type=std_logic lab=pb_loc}
N 860 1070 860 1050 {lab=VDD}
C {devices/lab_pin.sym} 860 1050 0 0 {name=l65 sig_type=std_logic lab=VDD}
N 860 1100 880 1100 {lab=VDD}
C {devices/lab_pin.sym} 880 1100 0 1 {name=l66 sig_type=std_logic lab=VDD}
C {gm_unit_r5.sym} 200 1300 0 0 {name=XGMREP }
N 90 1270 70 1270 {lab=gn}
C {devices/lab_pin.sym} 70 1270 0 0 {name=l67 sig_type=std_logic lab=gn}
N 90 1290 70 1290 {lab=gp}
C {devices/lab_pin.sym} 70 1290 0 0 {name=l68 sig_type=std_logic lab=gp}
N 90 1310 70 1310 {lab=VTN}
C {devices/lab_pin.sym} 70 1310 0 0 {name=l69 sig_type=std_logic lab=VTN}
N 90 1330 70 1330 {lab=VCM}
C {devices/lab_pin.sym} 70 1330 0 0 {name=l70 sig_type=std_logic lab=VCM}
N 310 1270 330 1270 {lab=gp}
C {devices/lab_pin.sym} 330 1270 0 1 {name=l71 sig_type=std_logic lab=gp}
N 310 1290 330 1290 {lab=gn}
C {devices/lab_pin.sym} 330 1290 0 1 {name=l72 sig_type=std_logic lab=gn}
N 310 1310 330 1310 {lab=VDD}
C {devices/lab_pin.sym} 330 1310 0 1 {name=l73 sig_type=std_logic lab=VDD}
N 310 1330 330 1330 {lab=VSS}
C {devices/lab_pin.sym} 330 1330 0 1 {name=l74 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 1300 0 0 {name=MPGM L=2u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 1330 540 1350 {lab=gp}
C {devices/lab_pin.sym} 540 1350 0 0 {name=l75 sig_type=std_logic lab=gp}
N 500 1300 480 1300 {lab=pb0}
C {devices/lab_pin.sym} 480 1300 0 0 {name=l76 sig_type=std_logic lab=pb0}
N 540 1270 540 1250 {lab=VDD}
C {devices/lab_pin.sym} 540 1250 0 0 {name=l77 sig_type=std_logic lab=VDD}
N 540 1300 560 1300 {lab=VDD}
C {devices/lab_pin.sym} 560 1300 0 1 {name=l78 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 1300 0 0 {name=MNGM L=2u W=4u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1270 860 1250 {lab=gn}
C {devices/lab_pin.sym} 860 1250 0 0 {name=l79 sig_type=std_logic lab=gn}
N 820 1300 800 1300 {lab=nb0}
C {devices/lab_pin.sym} 800 1300 0 0 {name=l80 sig_type=std_logic lab=nb0}
N 860 1330 860 1350 {lab=VSS}
C {devices/lab_pin.sym} 860 1350 0 0 {name=l81 sig_type=std_logic lab=VSS}
N 860 1300 880 1300 {lab=VSS}
C {devices/lab_pin.sym} 880 1300 0 1 {name=l82 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 1500 0 0 {name=XIBWK }
N 90 1480 70 1480 {lab=BWK}
C {devices/lab_pin.sym} 70 1480 0 0 {name=l83 sig_type=std_logic lab=BWK}
N 310 1480 330 1480 {lab=bww}
C {devices/lab_pin.sym} 330 1480 0 1 {name=l84 sig_type=std_logic lab=bww}
N 310 1500 330 1500 {lab=VDD}
C {devices/lab_pin.sym} 330 1500 0 1 {name=l85 sig_type=std_logic lab=VDD}
N 310 1520 330 1520 {lab=VSS}
C {devices/lab_pin.sym} 330 1520 0 1 {name=l86 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 520 1500 0 0 {name=XIBWN }
N 410 1480 390 1480 {lab=BWN}
C {devices/lab_pin.sym} 390 1480 0 0 {name=l87 sig_type=std_logic lab=BWN}
N 630 1480 650 1480 {lab=bwnb}
C {devices/lab_pin.sym} 650 1480 0 1 {name=l88 sig_type=std_logic lab=bwnb}
N 630 1500 650 1500 {lab=VDD}
C {devices/lab_pin.sym} 650 1500 0 1 {name=l89 sig_type=std_logic lab=VDD}
N 630 1520 650 1520 {lab=VSS}
C {devices/lab_pin.sym} 650 1520 0 1 {name=l90 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 1500 0 0 {name=MPSC L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1530 860 1550 {lab=sp}
C {devices/lab_pin.sym} 860 1550 0 0 {name=l91 sig_type=std_logic lab=sp}
N 820 1500 800 1500 {lab=pb0}
C {devices/lab_pin.sym} 800 1500 0 0 {name=l92 sig_type=std_logic lab=pb0}
N 860 1470 860 1450 {lab=VDD}
C {devices/lab_pin.sym} 860 1450 0 0 {name=l93 sig_type=std_logic lab=VDD}
N 860 1500 880 1500 {lab=VDD}
C {devices/lab_pin.sym} 880 1500 0 1 {name=l94 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1160 1500 0 0 {name=MNSC L=2u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1180 1470 1180 1450 {lab=sn}
C {devices/lab_pin.sym} 1180 1450 0 0 {name=l95 sig_type=std_logic lab=sn}
N 1140 1500 1120 1500 {lab=nb0}
C {devices/lab_pin.sym} 1120 1500 0 0 {name=l96 sig_type=std_logic lab=nb0}
N 1180 1530 1180 1550 {lab=VSS}
C {devices/lab_pin.sym} 1180 1550 0 0 {name=l97 sig_type=std_logic lab=VSS}
N 1180 1500 1200 1500 {lab=VSS}
C {devices/lab_pin.sym} 1200 1500 0 1 {name=l98 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 1700 0 0 {name=CSP W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 1670 200 1650 {lab=sp}
C {devices/lab_pin.sym} 200 1650 0 0 {name=l99 sig_type=std_logic lab=sp}
N 200 1730 200 1750 {lab=VCM}
C {devices/lab_pin.sym} 200 1750 0 0 {name=l100 sig_type=std_logic lab=VCM}
C {symbols/cap_mim_2f0fF.sym} 520 1700 0 0 {name=CSN W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 520 1670 520 1650 {lab=sn}
C {devices/lab_pin.sym} 520 1650 0 0 {name=l101 sig_type=std_logic lab=sn}
N 520 1730 520 1750 {lab=VCM}
C {devices/lab_pin.sym} 520 1750 0 0 {name=l102 sig_type=std_logic lab=VCM}
C {symbols/nfet_03v3.sym} 840 1700 0 0 {name=S1AN_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1670 860 1650 {lab=sp}
C {devices/lab_pin.sym} 860 1650 0 0 {name=l103 sig_type=std_logic lab=sp}
N 820 1700 800 1700 {lab=p1}
C {devices/lab_pin.sym} 800 1700 0 0 {name=l104 sig_type=std_logic lab=p1}
N 860 1730 860 1750 {lab=ca_BASE}
C {devices/lab_pin.sym} 860 1750 0 0 {name=l105 sig_type=std_logic lab=ca_BASE}
N 860 1700 880 1700 {lab=VSS}
C {devices/lab_pin.sym} 880 1700 0 1 {name=l106 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 1700 0 0 {name=S1AP_BASE L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 1730 1180 1750 {lab=sp}
C {devices/lab_pin.sym} 1180 1750 0 0 {name=l107 sig_type=std_logic lab=sp}
N 1140 1700 1120 1700 {lab=p1b}
C {devices/lab_pin.sym} 1120 1700 0 0 {name=l108 sig_type=std_logic lab=p1b}
N 1180 1670 1180 1650 {lab=ca_BASE}
C {devices/lab_pin.sym} 1180 1650 0 0 {name=l109 sig_type=std_logic lab=ca_BASE}
N 1180 1700 1200 1700 {lab=VDD}
C {devices/lab_pin.sym} 1200 1700 0 1 {name=l110 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 1900 0 0 {name=D1AN_BASE L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1870 220 1850 {lab=ca_BASE}
C {devices/lab_pin.sym} 220 1850 0 0 {name=l111 sig_type=std_logic lab=ca_BASE}
N 180 1900 160 1900 {lab=p1b}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l112 sig_type=std_logic lab=p1b}
N 220 1930 220 1950 {lab=ca_BASE}
C {devices/lab_pin.sym} 220 1950 0 0 {name=l113 sig_type=std_logic lab=ca_BASE}
N 220 1900 240 1900 {lab=VSS}
C {devices/lab_pin.sym} 240 1900 0 1 {name=l114 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 1900 0 0 {name=D1AP_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 1930 540 1950 {lab=ca_BASE}
C {devices/lab_pin.sym} 540 1950 0 0 {name=l115 sig_type=std_logic lab=ca_BASE}
N 500 1900 480 1900 {lab=p1}
C {devices/lab_pin.sym} 480 1900 0 0 {name=l116 sig_type=std_logic lab=p1}
N 540 1870 540 1850 {lab=ca_BASE}
C {devices/lab_pin.sym} 540 1850 0 0 {name=l117 sig_type=std_logic lab=ca_BASE}
N 540 1900 560 1900 {lab=VDD}
C {devices/lab_pin.sym} 560 1900 0 1 {name=l118 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 1900 0 0 {name=S1BN_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1870 860 1850 {lab=sn}
C {devices/lab_pin.sym} 860 1850 0 0 {name=l119 sig_type=std_logic lab=sn}
N 820 1900 800 1900 {lab=p1}
C {devices/lab_pin.sym} 800 1900 0 0 {name=l120 sig_type=std_logic lab=p1}
N 860 1930 860 1950 {lab=cb_BASE}
C {devices/lab_pin.sym} 860 1950 0 0 {name=l121 sig_type=std_logic lab=cb_BASE}
N 860 1900 880 1900 {lab=VSS}
C {devices/lab_pin.sym} 880 1900 0 1 {name=l122 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 1900 0 0 {name=S1BP_BASE L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 1930 1180 1950 {lab=sn}
C {devices/lab_pin.sym} 1180 1950 0 0 {name=l123 sig_type=std_logic lab=sn}
N 1140 1900 1120 1900 {lab=p1b}
C {devices/lab_pin.sym} 1120 1900 0 0 {name=l124 sig_type=std_logic lab=p1b}
N 1180 1870 1180 1850 {lab=cb_BASE}
C {devices/lab_pin.sym} 1180 1850 0 0 {name=l125 sig_type=std_logic lab=cb_BASE}
N 1180 1900 1200 1900 {lab=VDD}
C {devices/lab_pin.sym} 1200 1900 0 1 {name=l126 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 2100 0 0 {name=D1BN_BASE L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 2070 220 2050 {lab=cb_BASE}
C {devices/lab_pin.sym} 220 2050 0 0 {name=l127 sig_type=std_logic lab=cb_BASE}
N 180 2100 160 2100 {lab=p1b}
C {devices/lab_pin.sym} 160 2100 0 0 {name=l128 sig_type=std_logic lab=p1b}
N 220 2130 220 2150 {lab=cb_BASE}
C {devices/lab_pin.sym} 220 2150 0 0 {name=l129 sig_type=std_logic lab=cb_BASE}
N 220 2100 240 2100 {lab=VSS}
C {devices/lab_pin.sym} 240 2100 0 1 {name=l130 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 2100 0 0 {name=D1BP_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2130 540 2150 {lab=cb_BASE}
C {devices/lab_pin.sym} 540 2150 0 0 {name=l131 sig_type=std_logic lab=cb_BASE}
N 500 2100 480 2100 {lab=p1}
C {devices/lab_pin.sym} 480 2100 0 0 {name=l132 sig_type=std_logic lab=p1}
N 540 2070 540 2050 {lab=cb_BASE}
C {devices/lab_pin.sym} 540 2050 0 0 {name=l133 sig_type=std_logic lab=cb_BASE}
N 540 2100 560 2100 {lab=VDD}
C {devices/lab_pin.sym} 560 2100 0 1 {name=l134 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 2100 0 0 {name=S2AN_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 2070 860 2050 {lab=ca_BASE}
C {devices/lab_pin.sym} 860 2050 0 0 {name=l135 sig_type=std_logic lab=ca_BASE}
N 820 2100 800 2100 {lab=p2}
C {devices/lab_pin.sym} 800 2100 0 0 {name=l136 sig_type=std_logic lab=p2}
N 860 2130 860 2150 {lab=VCM}
C {devices/lab_pin.sym} 860 2150 0 0 {name=l137 sig_type=std_logic lab=VCM}
N 860 2100 880 2100 {lab=VSS}
C {devices/lab_pin.sym} 880 2100 0 1 {name=l138 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 2100 0 0 {name=S2AP_BASE L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2130 1180 2150 {lab=ca_BASE}
C {devices/lab_pin.sym} 1180 2150 0 0 {name=l139 sig_type=std_logic lab=ca_BASE}
N 1140 2100 1120 2100 {lab=p2b}
C {devices/lab_pin.sym} 1120 2100 0 0 {name=l140 sig_type=std_logic lab=p2b}
N 1180 2070 1180 2050 {lab=VCM}
C {devices/lab_pin.sym} 1180 2050 0 0 {name=l141 sig_type=std_logic lab=VCM}
N 1180 2100 1200 2100 {lab=VDD}
C {devices/lab_pin.sym} 1200 2100 0 1 {name=l142 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 2300 0 0 {name=D2AN_BASE L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 2270 220 2250 {lab=ca_BASE}
C {devices/lab_pin.sym} 220 2250 0 0 {name=l143 sig_type=std_logic lab=ca_BASE}
N 180 2300 160 2300 {lab=p2b}
C {devices/lab_pin.sym} 160 2300 0 0 {name=l144 sig_type=std_logic lab=p2b}
N 220 2330 220 2350 {lab=ca_BASE}
C {devices/lab_pin.sym} 220 2350 0 0 {name=l145 sig_type=std_logic lab=ca_BASE}
N 220 2300 240 2300 {lab=VSS}
C {devices/lab_pin.sym} 240 2300 0 1 {name=l146 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 2300 0 0 {name=D2AP_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2330 540 2350 {lab=ca_BASE}
C {devices/lab_pin.sym} 540 2350 0 0 {name=l147 sig_type=std_logic lab=ca_BASE}
N 500 2300 480 2300 {lab=p2}
C {devices/lab_pin.sym} 480 2300 0 0 {name=l148 sig_type=std_logic lab=p2}
N 540 2270 540 2250 {lab=ca_BASE}
C {devices/lab_pin.sym} 540 2250 0 0 {name=l149 sig_type=std_logic lab=ca_BASE}
N 540 2300 560 2300 {lab=VDD}
C {devices/lab_pin.sym} 560 2300 0 1 {name=l150 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 2300 0 0 {name=S2BN_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 2270 860 2250 {lab=cb_BASE}
C {devices/lab_pin.sym} 860 2250 0 0 {name=l151 sig_type=std_logic lab=cb_BASE}
N 820 2300 800 2300 {lab=p2}
C {devices/lab_pin.sym} 800 2300 0 0 {name=l152 sig_type=std_logic lab=p2}
N 860 2330 860 2350 {lab=VCM}
C {devices/lab_pin.sym} 860 2350 0 0 {name=l153 sig_type=std_logic lab=VCM}
N 860 2300 880 2300 {lab=VSS}
C {devices/lab_pin.sym} 880 2300 0 1 {name=l154 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 2300 0 0 {name=S2BP_BASE L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2330 1180 2350 {lab=cb_BASE}
C {devices/lab_pin.sym} 1180 2350 0 0 {name=l155 sig_type=std_logic lab=cb_BASE}
N 1140 2300 1120 2300 {lab=p2b}
C {devices/lab_pin.sym} 1120 2300 0 0 {name=l156 sig_type=std_logic lab=p2b}
N 1180 2270 1180 2250 {lab=VCM}
C {devices/lab_pin.sym} 1180 2250 0 0 {name=l157 sig_type=std_logic lab=VCM}
N 1180 2300 1200 2300 {lab=VDD}
C {devices/lab_pin.sym} 1200 2300 0 1 {name=l158 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 2500 0 0 {name=D2BN_BASE L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 2470 220 2450 {lab=cb_BASE}
C {devices/lab_pin.sym} 220 2450 0 0 {name=l159 sig_type=std_logic lab=cb_BASE}
N 180 2500 160 2500 {lab=p2b}
C {devices/lab_pin.sym} 160 2500 0 0 {name=l160 sig_type=std_logic lab=p2b}
N 220 2530 220 2550 {lab=cb_BASE}
C {devices/lab_pin.sym} 220 2550 0 0 {name=l161 sig_type=std_logic lab=cb_BASE}
N 220 2500 240 2500 {lab=VSS}
C {devices/lab_pin.sym} 240 2500 0 1 {name=l162 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 2500 0 0 {name=D2BP_BASE L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2530 540 2550 {lab=cb_BASE}
C {devices/lab_pin.sym} 540 2550 0 0 {name=l163 sig_type=std_logic lab=cb_BASE}
N 500 2500 480 2500 {lab=p2}
C {devices/lab_pin.sym} 480 2500 0 0 {name=l164 sig_type=std_logic lab=p2}
N 540 2470 540 2450 {lab=cb_BASE}
C {devices/lab_pin.sym} 540 2450 0 0 {name=l165 sig_type=std_logic lab=cb_BASE}
N 540 2500 560 2500 {lab=VDD}
C {devices/lab_pin.sym} 560 2500 0 1 {name=l166 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 840 2500 0 0 {name=CMA_BASE W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=6}
N 840 2470 840 2450 {lab=ca_BASE}
C {devices/lab_pin.sym} 840 2450 0 0 {name=l167 sig_type=std_logic lab=ca_BASE}
N 840 2530 840 2550 {lab=cb_BASE}
C {devices/lab_pin.sym} 840 2550 0 0 {name=l168 sig_type=std_logic lab=cb_BASE}
C {symbols/cap_mim_2f0fF.sym} 1160 2500 0 0 {name=CMB_BASE W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=6}
N 1160 2470 1160 2450 {lab=cb_BASE}
C {devices/lab_pin.sym} 1160 2450 0 0 {name=l169 sig_type=std_logic lab=cb_BASE}
N 1160 2530 1160 2550 {lab=ca_BASE}
C {devices/lab_pin.sym} 1160 2550 0 0 {name=l170 sig_type=std_logic lab=ca_BASE}
C {nand2.sym} 200 2700 0 0 {name=XN_TN }
N 90 2680 70 2680 {lab=p1}
C {devices/lab_pin.sym} 70 2680 0 0 {name=l171 sig_type=std_logic lab=p1}
N 90 2700 70 2700 {lab=bwnb}
C {devices/lab_pin.sym} 70 2700 0 0 {name=l172 sig_type=std_logic lab=bwnb}
N 310 2680 330 2680 {lab=p1n_b}
C {devices/lab_pin.sym} 330 2680 0 1 {name=l173 sig_type=std_logic lab=p1n_b}
N 310 2700 330 2700 {lab=VDD}
C {devices/lab_pin.sym} 330 2700 0 1 {name=l174 sig_type=std_logic lab=VDD}
N 310 2720 330 2720 {lab=VSS}
C {devices/lab_pin.sym} 330 2720 0 1 {name=l175 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 520 2700 0 0 {name=XI_TN }
N 410 2680 390 2680 {lab=p1n_b}
C {devices/lab_pin.sym} 390 2680 0 0 {name=l176 sig_type=std_logic lab=p1n_b}
N 630 2680 650 2680 {lab=p1n}
C {devices/lab_pin.sym} 650 2680 0 1 {name=l177 sig_type=std_logic lab=p1n}
N 630 2700 650 2700 {lab=VDD}
C {devices/lab_pin.sym} 650 2700 0 1 {name=l178 sig_type=std_logic lab=VDD}
N 630 2720 650 2720 {lab=VSS}
C {devices/lab_pin.sym} 650 2720 0 1 {name=l179 sig_type=std_logic lab=VSS}
C {nand2.sym} 840 2700 0 0 {name=XN_TW }
N 730 2680 710 2680 {lab=p1}
C {devices/lab_pin.sym} 710 2680 0 0 {name=l180 sig_type=std_logic lab=p1}
N 730 2700 710 2700 {lab=bww}
C {devices/lab_pin.sym} 710 2700 0 0 {name=l181 sig_type=std_logic lab=bww}
N 950 2680 970 2680 {lab=p1w_b}
C {devices/lab_pin.sym} 970 2680 0 1 {name=l182 sig_type=std_logic lab=p1w_b}
N 950 2700 970 2700 {lab=VDD}
C {devices/lab_pin.sym} 970 2700 0 1 {name=l183 sig_type=std_logic lab=VDD}
N 950 2720 970 2720 {lab=VSS}
C {devices/lab_pin.sym} 970 2720 0 1 {name=l184 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1160 2700 0 0 {name=XI_TW }
N 1050 2680 1030 2680 {lab=p1w_b}
C {devices/lab_pin.sym} 1030 2680 0 0 {name=l185 sig_type=std_logic lab=p1w_b}
N 1270 2680 1290 2680 {lab=p1w}
C {devices/lab_pin.sym} 1290 2680 0 1 {name=l186 sig_type=std_logic lab=p1w}
N 1270 2700 1290 2700 {lab=VDD}
C {devices/lab_pin.sym} 1290 2700 0 1 {name=l187 sig_type=std_logic lab=VDD}
N 1270 2720 1290 2720 {lab=VSS}
C {devices/lab_pin.sym} 1290 2720 0 1 {name=l188 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 2900 0 0 {name=S1AN_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 2870 220 2850 {lab=sp}
C {devices/lab_pin.sym} 220 2850 0 0 {name=l189 sig_type=std_logic lab=sp}
N 180 2900 160 2900 {lab=p1n}
C {devices/lab_pin.sym} 160 2900 0 0 {name=l190 sig_type=std_logic lab=p1n}
N 220 2930 220 2950 {lab=ca_TRN}
C {devices/lab_pin.sym} 220 2950 0 0 {name=l191 sig_type=std_logic lab=ca_TRN}
N 220 2900 240 2900 {lab=VSS}
C {devices/lab_pin.sym} 240 2900 0 1 {name=l192 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 2900 0 0 {name=S1AP_TRN L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2930 540 2950 {lab=sp}
C {devices/lab_pin.sym} 540 2950 0 0 {name=l193 sig_type=std_logic lab=sp}
N 500 2900 480 2900 {lab=p1n_b}
C {devices/lab_pin.sym} 480 2900 0 0 {name=l194 sig_type=std_logic lab=p1n_b}
N 540 2870 540 2850 {lab=ca_TRN}
C {devices/lab_pin.sym} 540 2850 0 0 {name=l195 sig_type=std_logic lab=ca_TRN}
N 540 2900 560 2900 {lab=VDD}
C {devices/lab_pin.sym} 560 2900 0 1 {name=l196 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 2900 0 0 {name=D1AN_TRN L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 2870 860 2850 {lab=ca_TRN}
C {devices/lab_pin.sym} 860 2850 0 0 {name=l197 sig_type=std_logic lab=ca_TRN}
N 820 2900 800 2900 {lab=p1n_b}
C {devices/lab_pin.sym} 800 2900 0 0 {name=l198 sig_type=std_logic lab=p1n_b}
N 860 2930 860 2950 {lab=ca_TRN}
C {devices/lab_pin.sym} 860 2950 0 0 {name=l199 sig_type=std_logic lab=ca_TRN}
N 860 2900 880 2900 {lab=VSS}
C {devices/lab_pin.sym} 880 2900 0 1 {name=l200 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 2900 0 0 {name=D1AP_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2930 1180 2950 {lab=ca_TRN}
C {devices/lab_pin.sym} 1180 2950 0 0 {name=l201 sig_type=std_logic lab=ca_TRN}
N 1140 2900 1120 2900 {lab=p1n}
C {devices/lab_pin.sym} 1120 2900 0 0 {name=l202 sig_type=std_logic lab=p1n}
N 1180 2870 1180 2850 {lab=ca_TRN}
C {devices/lab_pin.sym} 1180 2850 0 0 {name=l203 sig_type=std_logic lab=ca_TRN}
N 1180 2900 1200 2900 {lab=VDD}
C {devices/lab_pin.sym} 1200 2900 0 1 {name=l204 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 3100 0 0 {name=S1BN_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 3070 220 3050 {lab=sn}
C {devices/lab_pin.sym} 220 3050 0 0 {name=l205 sig_type=std_logic lab=sn}
N 180 3100 160 3100 {lab=p1n}
C {devices/lab_pin.sym} 160 3100 0 0 {name=l206 sig_type=std_logic lab=p1n}
N 220 3130 220 3150 {lab=cb_TRN}
C {devices/lab_pin.sym} 220 3150 0 0 {name=l207 sig_type=std_logic lab=cb_TRN}
N 220 3100 240 3100 {lab=VSS}
C {devices/lab_pin.sym} 240 3100 0 1 {name=l208 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 3100 0 0 {name=S1BP_TRN L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 3130 540 3150 {lab=sn}
C {devices/lab_pin.sym} 540 3150 0 0 {name=l209 sig_type=std_logic lab=sn}
N 500 3100 480 3100 {lab=p1n_b}
C {devices/lab_pin.sym} 480 3100 0 0 {name=l210 sig_type=std_logic lab=p1n_b}
N 540 3070 540 3050 {lab=cb_TRN}
C {devices/lab_pin.sym} 540 3050 0 0 {name=l211 sig_type=std_logic lab=cb_TRN}
N 540 3100 560 3100 {lab=VDD}
C {devices/lab_pin.sym} 560 3100 0 1 {name=l212 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 3100 0 0 {name=D1BN_TRN L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 3070 860 3050 {lab=cb_TRN}
C {devices/lab_pin.sym} 860 3050 0 0 {name=l213 sig_type=std_logic lab=cb_TRN}
N 820 3100 800 3100 {lab=p1n_b}
C {devices/lab_pin.sym} 800 3100 0 0 {name=l214 sig_type=std_logic lab=p1n_b}
N 860 3130 860 3150 {lab=cb_TRN}
C {devices/lab_pin.sym} 860 3150 0 0 {name=l215 sig_type=std_logic lab=cb_TRN}
N 860 3100 880 3100 {lab=VSS}
C {devices/lab_pin.sym} 880 3100 0 1 {name=l216 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 3100 0 0 {name=D1BP_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 3130 1180 3150 {lab=cb_TRN}
C {devices/lab_pin.sym} 1180 3150 0 0 {name=l217 sig_type=std_logic lab=cb_TRN}
N 1140 3100 1120 3100 {lab=p1n}
C {devices/lab_pin.sym} 1120 3100 0 0 {name=l218 sig_type=std_logic lab=p1n}
N 1180 3070 1180 3050 {lab=cb_TRN}
C {devices/lab_pin.sym} 1180 3050 0 0 {name=l219 sig_type=std_logic lab=cb_TRN}
N 1180 3100 1200 3100 {lab=VDD}
C {devices/lab_pin.sym} 1200 3100 0 1 {name=l220 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 3300 0 0 {name=S2AN_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 3270 220 3250 {lab=ca_TRN}
C {devices/lab_pin.sym} 220 3250 0 0 {name=l221 sig_type=std_logic lab=ca_TRN}
N 180 3300 160 3300 {lab=p2}
C {devices/lab_pin.sym} 160 3300 0 0 {name=l222 sig_type=std_logic lab=p2}
N 220 3330 220 3350 {lab=VCM}
C {devices/lab_pin.sym} 220 3350 0 0 {name=l223 sig_type=std_logic lab=VCM}
N 220 3300 240 3300 {lab=VSS}
C {devices/lab_pin.sym} 240 3300 0 1 {name=l224 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 3300 0 0 {name=S2AP_TRN L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 3330 540 3350 {lab=ca_TRN}
C {devices/lab_pin.sym} 540 3350 0 0 {name=l225 sig_type=std_logic lab=ca_TRN}
N 500 3300 480 3300 {lab=p2b}
C {devices/lab_pin.sym} 480 3300 0 0 {name=l226 sig_type=std_logic lab=p2b}
N 540 3270 540 3250 {lab=VCM}
C {devices/lab_pin.sym} 540 3250 0 0 {name=l227 sig_type=std_logic lab=VCM}
N 540 3300 560 3300 {lab=VDD}
C {devices/lab_pin.sym} 560 3300 0 1 {name=l228 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 3300 0 0 {name=D2AN_TRN L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 3270 860 3250 {lab=ca_TRN}
C {devices/lab_pin.sym} 860 3250 0 0 {name=l229 sig_type=std_logic lab=ca_TRN}
N 820 3300 800 3300 {lab=p2b}
C {devices/lab_pin.sym} 800 3300 0 0 {name=l230 sig_type=std_logic lab=p2b}
N 860 3330 860 3350 {lab=ca_TRN}
C {devices/lab_pin.sym} 860 3350 0 0 {name=l231 sig_type=std_logic lab=ca_TRN}
N 860 3300 880 3300 {lab=VSS}
C {devices/lab_pin.sym} 880 3300 0 1 {name=l232 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 3300 0 0 {name=D2AP_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 3330 1180 3350 {lab=ca_TRN}
C {devices/lab_pin.sym} 1180 3350 0 0 {name=l233 sig_type=std_logic lab=ca_TRN}
N 1140 3300 1120 3300 {lab=p2}
C {devices/lab_pin.sym} 1120 3300 0 0 {name=l234 sig_type=std_logic lab=p2}
N 1180 3270 1180 3250 {lab=ca_TRN}
C {devices/lab_pin.sym} 1180 3250 0 0 {name=l235 sig_type=std_logic lab=ca_TRN}
N 1180 3300 1200 3300 {lab=VDD}
C {devices/lab_pin.sym} 1200 3300 0 1 {name=l236 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 3500 0 0 {name=S2BN_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 3470 220 3450 {lab=cb_TRN}
C {devices/lab_pin.sym} 220 3450 0 0 {name=l237 sig_type=std_logic lab=cb_TRN}
N 180 3500 160 3500 {lab=p2}
C {devices/lab_pin.sym} 160 3500 0 0 {name=l238 sig_type=std_logic lab=p2}
N 220 3530 220 3550 {lab=VCM}
C {devices/lab_pin.sym} 220 3550 0 0 {name=l239 sig_type=std_logic lab=VCM}
N 220 3500 240 3500 {lab=VSS}
C {devices/lab_pin.sym} 240 3500 0 1 {name=l240 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 3500 0 0 {name=S2BP_TRN L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 3530 540 3550 {lab=cb_TRN}
C {devices/lab_pin.sym} 540 3550 0 0 {name=l241 sig_type=std_logic lab=cb_TRN}
N 500 3500 480 3500 {lab=p2b}
C {devices/lab_pin.sym} 480 3500 0 0 {name=l242 sig_type=std_logic lab=p2b}
N 540 3470 540 3450 {lab=VCM}
C {devices/lab_pin.sym} 540 3450 0 0 {name=l243 sig_type=std_logic lab=VCM}
N 540 3500 560 3500 {lab=VDD}
C {devices/lab_pin.sym} 560 3500 0 1 {name=l244 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 3500 0 0 {name=D2BN_TRN L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 3470 860 3450 {lab=cb_TRN}
C {devices/lab_pin.sym} 860 3450 0 0 {name=l245 sig_type=std_logic lab=cb_TRN}
N 820 3500 800 3500 {lab=p2b}
C {devices/lab_pin.sym} 800 3500 0 0 {name=l246 sig_type=std_logic lab=p2b}
N 860 3530 860 3550 {lab=cb_TRN}
C {devices/lab_pin.sym} 860 3550 0 0 {name=l247 sig_type=std_logic lab=cb_TRN}
N 860 3500 880 3500 {lab=VSS}
C {devices/lab_pin.sym} 880 3500 0 1 {name=l248 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 3500 0 0 {name=D2BP_TRN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 3530 1180 3550 {lab=cb_TRN}
C {devices/lab_pin.sym} 1180 3550 0 0 {name=l249 sig_type=std_logic lab=cb_TRN}
N 1140 3500 1120 3500 {lab=p2}
C {devices/lab_pin.sym} 1120 3500 0 0 {name=l250 sig_type=std_logic lab=p2}
N 1180 3470 1180 3450 {lab=cb_TRN}
C {devices/lab_pin.sym} 1180 3450 0 0 {name=l251 sig_type=std_logic lab=cb_TRN}
N 1180 3500 1200 3500 {lab=VDD}
C {devices/lab_pin.sym} 1200 3500 0 1 {name=l252 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 200 3700 0 0 {name=CMA_TRN W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 3670 200 3650 {lab=ca_TRN}
C {devices/lab_pin.sym} 200 3650 0 0 {name=l253 sig_type=std_logic lab=ca_TRN}
N 200 3730 200 3750 {lab=cb_TRN}
C {devices/lab_pin.sym} 200 3750 0 0 {name=l254 sig_type=std_logic lab=cb_TRN}
C {symbols/cap_mim_2f0fF.sym} 520 3700 0 0 {name=CMB_TRN W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=2}
N 520 3670 520 3650 {lab=cb_TRN}
C {devices/lab_pin.sym} 520 3650 0 0 {name=l255 sig_type=std_logic lab=cb_TRN}
N 520 3730 520 3750 {lab=ca_TRN}
C {devices/lab_pin.sym} 520 3750 0 0 {name=l256 sig_type=std_logic lab=ca_TRN}
C {symbols/nfet_03v3.sym} 840 3700 0 0 {name=S1AN_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 3670 860 3650 {lab=sp}
C {devices/lab_pin.sym} 860 3650 0 0 {name=l257 sig_type=std_logic lab=sp}
N 820 3700 800 3700 {lab=p1w}
C {devices/lab_pin.sym} 800 3700 0 0 {name=l258 sig_type=std_logic lab=p1w}
N 860 3730 860 3750 {lab=ca_TRW}
C {devices/lab_pin.sym} 860 3750 0 0 {name=l259 sig_type=std_logic lab=ca_TRW}
N 860 3700 880 3700 {lab=VSS}
C {devices/lab_pin.sym} 880 3700 0 1 {name=l260 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 3700 0 0 {name=S1AP_TRW L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 3730 1180 3750 {lab=sp}
C {devices/lab_pin.sym} 1180 3750 0 0 {name=l261 sig_type=std_logic lab=sp}
N 1140 3700 1120 3700 {lab=p1w_b}
C {devices/lab_pin.sym} 1120 3700 0 0 {name=l262 sig_type=std_logic lab=p1w_b}
N 1180 3670 1180 3650 {lab=ca_TRW}
C {devices/lab_pin.sym} 1180 3650 0 0 {name=l263 sig_type=std_logic lab=ca_TRW}
N 1180 3700 1200 3700 {lab=VDD}
C {devices/lab_pin.sym} 1200 3700 0 1 {name=l264 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 3900 0 0 {name=D1AN_TRW L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 3870 220 3850 {lab=ca_TRW}
C {devices/lab_pin.sym} 220 3850 0 0 {name=l265 sig_type=std_logic lab=ca_TRW}
N 180 3900 160 3900 {lab=p1w_b}
C {devices/lab_pin.sym} 160 3900 0 0 {name=l266 sig_type=std_logic lab=p1w_b}
N 220 3930 220 3950 {lab=ca_TRW}
C {devices/lab_pin.sym} 220 3950 0 0 {name=l267 sig_type=std_logic lab=ca_TRW}
N 220 3900 240 3900 {lab=VSS}
C {devices/lab_pin.sym} 240 3900 0 1 {name=l268 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 3900 0 0 {name=D1AP_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 3930 540 3950 {lab=ca_TRW}
C {devices/lab_pin.sym} 540 3950 0 0 {name=l269 sig_type=std_logic lab=ca_TRW}
N 500 3900 480 3900 {lab=p1w}
C {devices/lab_pin.sym} 480 3900 0 0 {name=l270 sig_type=std_logic lab=p1w}
N 540 3870 540 3850 {lab=ca_TRW}
C {devices/lab_pin.sym} 540 3850 0 0 {name=l271 sig_type=std_logic lab=ca_TRW}
N 540 3900 560 3900 {lab=VDD}
C {devices/lab_pin.sym} 560 3900 0 1 {name=l272 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 3900 0 0 {name=S1BN_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 3870 860 3850 {lab=sn}
C {devices/lab_pin.sym} 860 3850 0 0 {name=l273 sig_type=std_logic lab=sn}
N 820 3900 800 3900 {lab=p1w}
C {devices/lab_pin.sym} 800 3900 0 0 {name=l274 sig_type=std_logic lab=p1w}
N 860 3930 860 3950 {lab=cb_TRW}
C {devices/lab_pin.sym} 860 3950 0 0 {name=l275 sig_type=std_logic lab=cb_TRW}
N 860 3900 880 3900 {lab=VSS}
C {devices/lab_pin.sym} 880 3900 0 1 {name=l276 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 3900 0 0 {name=S1BP_TRW L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 3930 1180 3950 {lab=sn}
C {devices/lab_pin.sym} 1180 3950 0 0 {name=l277 sig_type=std_logic lab=sn}
N 1140 3900 1120 3900 {lab=p1w_b}
C {devices/lab_pin.sym} 1120 3900 0 0 {name=l278 sig_type=std_logic lab=p1w_b}
N 1180 3870 1180 3850 {lab=cb_TRW}
C {devices/lab_pin.sym} 1180 3850 0 0 {name=l279 sig_type=std_logic lab=cb_TRW}
N 1180 3900 1200 3900 {lab=VDD}
C {devices/lab_pin.sym} 1200 3900 0 1 {name=l280 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 4100 0 0 {name=D1BN_TRW L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 4070 220 4050 {lab=cb_TRW}
C {devices/lab_pin.sym} 220 4050 0 0 {name=l281 sig_type=std_logic lab=cb_TRW}
N 180 4100 160 4100 {lab=p1w_b}
C {devices/lab_pin.sym} 160 4100 0 0 {name=l282 sig_type=std_logic lab=p1w_b}
N 220 4130 220 4150 {lab=cb_TRW}
C {devices/lab_pin.sym} 220 4150 0 0 {name=l283 sig_type=std_logic lab=cb_TRW}
N 220 4100 240 4100 {lab=VSS}
C {devices/lab_pin.sym} 240 4100 0 1 {name=l284 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 4100 0 0 {name=D1BP_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 4130 540 4150 {lab=cb_TRW}
C {devices/lab_pin.sym} 540 4150 0 0 {name=l285 sig_type=std_logic lab=cb_TRW}
N 500 4100 480 4100 {lab=p1w}
C {devices/lab_pin.sym} 480 4100 0 0 {name=l286 sig_type=std_logic lab=p1w}
N 540 4070 540 4050 {lab=cb_TRW}
C {devices/lab_pin.sym} 540 4050 0 0 {name=l287 sig_type=std_logic lab=cb_TRW}
N 540 4100 560 4100 {lab=VDD}
C {devices/lab_pin.sym} 560 4100 0 1 {name=l288 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 4100 0 0 {name=S2AN_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 4070 860 4050 {lab=ca_TRW}
C {devices/lab_pin.sym} 860 4050 0 0 {name=l289 sig_type=std_logic lab=ca_TRW}
N 820 4100 800 4100 {lab=p2}
C {devices/lab_pin.sym} 800 4100 0 0 {name=l290 sig_type=std_logic lab=p2}
N 860 4130 860 4150 {lab=VCM}
C {devices/lab_pin.sym} 860 4150 0 0 {name=l291 sig_type=std_logic lab=VCM}
N 860 4100 880 4100 {lab=VSS}
C {devices/lab_pin.sym} 880 4100 0 1 {name=l292 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 4100 0 0 {name=S2AP_TRW L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 4130 1180 4150 {lab=ca_TRW}
C {devices/lab_pin.sym} 1180 4150 0 0 {name=l293 sig_type=std_logic lab=ca_TRW}
N 1140 4100 1120 4100 {lab=p2b}
C {devices/lab_pin.sym} 1120 4100 0 0 {name=l294 sig_type=std_logic lab=p2b}
N 1180 4070 1180 4050 {lab=VCM}
C {devices/lab_pin.sym} 1180 4050 0 0 {name=l295 sig_type=std_logic lab=VCM}
N 1180 4100 1200 4100 {lab=VDD}
C {devices/lab_pin.sym} 1200 4100 0 1 {name=l296 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 4300 0 0 {name=D2AN_TRW L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 4270 220 4250 {lab=ca_TRW}
C {devices/lab_pin.sym} 220 4250 0 0 {name=l297 sig_type=std_logic lab=ca_TRW}
N 180 4300 160 4300 {lab=p2b}
C {devices/lab_pin.sym} 160 4300 0 0 {name=l298 sig_type=std_logic lab=p2b}
N 220 4330 220 4350 {lab=ca_TRW}
C {devices/lab_pin.sym} 220 4350 0 0 {name=l299 sig_type=std_logic lab=ca_TRW}
N 220 4300 240 4300 {lab=VSS}
C {devices/lab_pin.sym} 240 4300 0 1 {name=l300 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 4300 0 0 {name=D2AP_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 4330 540 4350 {lab=ca_TRW}
C {devices/lab_pin.sym} 540 4350 0 0 {name=l301 sig_type=std_logic lab=ca_TRW}
N 500 4300 480 4300 {lab=p2}
C {devices/lab_pin.sym} 480 4300 0 0 {name=l302 sig_type=std_logic lab=p2}
N 540 4270 540 4250 {lab=ca_TRW}
C {devices/lab_pin.sym} 540 4250 0 0 {name=l303 sig_type=std_logic lab=ca_TRW}
N 540 4300 560 4300 {lab=VDD}
C {devices/lab_pin.sym} 560 4300 0 1 {name=l304 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 4300 0 0 {name=S2BN_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 4270 860 4250 {lab=cb_TRW}
C {devices/lab_pin.sym} 860 4250 0 0 {name=l305 sig_type=std_logic lab=cb_TRW}
N 820 4300 800 4300 {lab=p2}
C {devices/lab_pin.sym} 800 4300 0 0 {name=l306 sig_type=std_logic lab=p2}
N 860 4330 860 4350 {lab=VCM}
C {devices/lab_pin.sym} 860 4350 0 0 {name=l307 sig_type=std_logic lab=VCM}
N 860 4300 880 4300 {lab=VSS}
C {devices/lab_pin.sym} 880 4300 0 1 {name=l308 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 4300 0 0 {name=S2BP_TRW L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 4330 1180 4350 {lab=cb_TRW}
C {devices/lab_pin.sym} 1180 4350 0 0 {name=l309 sig_type=std_logic lab=cb_TRW}
N 1140 4300 1120 4300 {lab=p2b}
C {devices/lab_pin.sym} 1120 4300 0 0 {name=l310 sig_type=std_logic lab=p2b}
N 1180 4270 1180 4250 {lab=VCM}
C {devices/lab_pin.sym} 1180 4250 0 0 {name=l311 sig_type=std_logic lab=VCM}
N 1180 4300 1200 4300 {lab=VDD}
C {devices/lab_pin.sym} 1200 4300 0 1 {name=l312 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 4500 0 0 {name=D2BN_TRW L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 4470 220 4450 {lab=cb_TRW}
C {devices/lab_pin.sym} 220 4450 0 0 {name=l313 sig_type=std_logic lab=cb_TRW}
N 180 4500 160 4500 {lab=p2b}
C {devices/lab_pin.sym} 160 4500 0 0 {name=l314 sig_type=std_logic lab=p2b}
N 220 4530 220 4550 {lab=cb_TRW}
C {devices/lab_pin.sym} 220 4550 0 0 {name=l315 sig_type=std_logic lab=cb_TRW}
N 220 4500 240 4500 {lab=VSS}
C {devices/lab_pin.sym} 240 4500 0 1 {name=l316 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 4500 0 0 {name=D2BP_TRW L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 4530 540 4550 {lab=cb_TRW}
C {devices/lab_pin.sym} 540 4550 0 0 {name=l317 sig_type=std_logic lab=cb_TRW}
N 500 4500 480 4500 {lab=p2}
C {devices/lab_pin.sym} 480 4500 0 0 {name=l318 sig_type=std_logic lab=p2}
N 540 4470 540 4450 {lab=cb_TRW}
C {devices/lab_pin.sym} 540 4450 0 0 {name=l319 sig_type=std_logic lab=cb_TRW}
N 540 4500 560 4500 {lab=VDD}
C {devices/lab_pin.sym} 560 4500 0 1 {name=l320 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 840 4500 0 0 {name=CMA_TRW W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 4470 840 4450 {lab=ca_TRW}
C {devices/lab_pin.sym} 840 4450 0 0 {name=l321 sig_type=std_logic lab=ca_TRW}
N 840 4530 840 4550 {lab=cb_TRW}
C {devices/lab_pin.sym} 840 4550 0 0 {name=l322 sig_type=std_logic lab=cb_TRW}
C {symbols/cap_mim_2f0fF.sym} 1160 4500 0 0 {name=CMB_TRW W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=2}
N 1160 4470 1160 4450 {lab=cb_TRW}
C {devices/lab_pin.sym} 1160 4450 0 0 {name=l323 sig_type=std_logic lab=cb_TRW}
N 1160 4530 1160 4550 {lab=ca_TRW}
C {devices/lab_pin.sym} 1160 4550 0 0 {name=l324 sig_type=std_logic lab=ca_TRW}
C {symbols/pfet_03v3.sym} 200 4700 0 0 {name=MEOT L=2u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 4730 220 4750 {lab=eot}
C {devices/lab_pin.sym} 220 4750 0 0 {name=l325 sig_type=std_logic lab=eot}
N 180 4700 160 4700 {lab=pb_loc}
C {devices/lab_pin.sym} 160 4700 0 0 {name=l326 sig_type=std_logic lab=pb_loc}
N 220 4670 220 4650 {lab=VDD}
C {devices/lab_pin.sym} 220 4650 0 0 {name=l327 sig_type=std_logic lab=VDD}
N 220 4700 240 4700 {lab=VDD}
C {devices/lab_pin.sym} 240 4700 0 1 {name=l328 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 4700 0 0 {name=MEM1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 4730 540 4750 {lab=eo1}
C {devices/lab_pin.sym} 540 4750 0 0 {name=l329 sig_type=std_logic lab=eo1}
N 500 4700 480 4700 {lab=gp}
C {devices/lab_pin.sym} 480 4700 0 0 {name=l330 sig_type=std_logic lab=gp}
N 540 4670 540 4650 {lab=eot}
C {devices/lab_pin.sym} 540 4650 0 0 {name=l331 sig_type=std_logic lab=eot}
N 540 4700 560 4700 {lab=VDD}
C {devices/lab_pin.sym} 560 4700 0 1 {name=l332 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 4700 0 0 {name=MEM2 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 4730 860 4750 {lab=VTN}
C {devices/lab_pin.sym} 860 4750 0 0 {name=l333 sig_type=std_logic lab=VTN}
N 820 4700 800 4700 {lab=sp}
C {devices/lab_pin.sym} 800 4700 0 0 {name=l334 sig_type=std_logic lab=sp}
N 860 4670 860 4650 {lab=eot}
C {devices/lab_pin.sym} 860 4650 0 0 {name=l335 sig_type=std_logic lab=eot}
N 860 4700 880 4700 {lab=VDD}
C {devices/lab_pin.sym} 880 4700 0 1 {name=l336 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 4700 0 0 {name=MEM3 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 4730 1180 4750 {lab=eo1}
C {devices/lab_pin.sym} 1180 4750 0 0 {name=l337 sig_type=std_logic lab=eo1}
N 1140 4700 1120 4700 {lab=sn}
C {devices/lab_pin.sym} 1120 4700 0 0 {name=l338 sig_type=std_logic lab=sn}
N 1180 4670 1180 4650 {lab=eot}
C {devices/lab_pin.sym} 1180 4650 0 0 {name=l339 sig_type=std_logic lab=eot}
N 1180 4700 1200 4700 {lab=VDD}
C {devices/lab_pin.sym} 1200 4700 0 1 {name=l340 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 4900 0 0 {name=MEM4 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 4930 220 4950 {lab=VTN}
C {devices/lab_pin.sym} 220 4950 0 0 {name=l341 sig_type=std_logic lab=VTN}
N 180 4900 160 4900 {lab=gn}
C {devices/lab_pin.sym} 160 4900 0 0 {name=l342 sig_type=std_logic lab=gn}
N 220 4870 220 4850 {lab=eot}
C {devices/lab_pin.sym} 220 4850 0 0 {name=l343 sig_type=std_logic lab=eot}
N 220 4900 240 4900 {lab=VDD}
C {devices/lab_pin.sym} 240 4900 0 1 {name=l344 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 520 4900 0 0 {name=MEL1 L=2u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 4870 540 4850 {lab=eo1}
C {devices/lab_pin.sym} 540 4850 0 0 {name=l345 sig_type=std_logic lab=eo1}
N 500 4900 480 4900 {lab=eo1}
C {devices/lab_pin.sym} 480 4900 0 0 {name=l346 sig_type=std_logic lab=eo1}
N 540 4930 540 4950 {lab=VSS}
C {devices/lab_pin.sym} 540 4950 0 0 {name=l347 sig_type=std_logic lab=VSS}
N 540 4900 560 4900 {lab=VSS}
C {devices/lab_pin.sym} 560 4900 0 1 {name=l348 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 4900 0 0 {name=MEL2 L=2u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 4870 860 4850 {lab=VTN}
C {devices/lab_pin.sym} 860 4850 0 0 {name=l349 sig_type=std_logic lab=VTN}
N 820 4900 800 4900 {lab=eo1}
C {devices/lab_pin.sym} 800 4900 0 0 {name=l350 sig_type=std_logic lab=eo1}
N 860 4930 860 4950 {lab=VSS}
C {devices/lab_pin.sym} 860 4950 0 0 {name=l351 sig_type=std_logic lab=VSS}
N 860 4900 880 4900 {lab=VSS}
C {devices/lab_pin.sym} 880 4900 0 1 {name=l352 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 4900 0 0 {name=CINT W=50e-6 L=50e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=3}
N 1160 4870 1160 4850 {lab=VTN}
C {devices/lab_pin.sym} 1160 4850 0 0 {name=l353 sig_type=std_logic lab=VTN}
N 1160 4930 1160 4950 {lab=VSS}
C {devices/lab_pin.sym} 1160 4950 0 0 {name=l354 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 5400 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
