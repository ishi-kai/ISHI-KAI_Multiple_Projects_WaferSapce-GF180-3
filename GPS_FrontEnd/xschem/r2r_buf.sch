v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Rail-to-Rail complementary-input unity-gain buffer (0.25 V .. VDD-0.25 V)} 100 80 0 0 0.6 0.6 {}
T {local bias mirrors from 50 uA IREF} 100 190 0 0 0.4 0.4 {layer=8}
T {PMOS input stage (active 0.0 V .. VDD-1.0 V, 100 uA) -> NMOS mirror load -> OUT} 100 390 0 0 0.4 0.4 {layer=8}
T {NMOS input stage (active 1.1 V .. VDD, 100 uA) -> PMOS mirror load -> OUT} 100 790 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=IN}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IREF}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=OUT}
C {devices/iopin.sym} -100 390 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=IREF}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=IREF}
N 180 300 160 300 {lab=IREF}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=IREF}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MN_P1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=pb}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=pb}
N 480 300 460 300 {lab=IREF}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=IREF}
N 520 330 520 350 {lab=VSS}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 300 0 0 {name=MP_LOC L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 330 820 350 {lab=pb}
C {devices/lab_pin.sym} 820 350 0 0 {name=l9 sig_type=std_logic lab=pb}
N 780 300 760 300 {lab=pb}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=pb}
N 820 270 820 250 {lab=VDD}
C {devices/lab_pin.sym} 820 250 0 0 {name=l11 sig_type=std_logic lab=VDD}
N 820 300 840 300 {lab=VDD}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 500 0 0 {name=MPT L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 530 220 550 {lab=pt}
C {devices/lab_pin.sym} 220 550 0 0 {name=l13 sig_type=std_logic lab=pt}
N 180 500 160 500 {lab=pb}
C {devices/lab_pin.sym} 160 500 0 0 {name=l14 sig_type=std_logic lab=pb}
N 220 470 220 450 {lab=VDD}
C {devices/lab_pin.sym} 220 450 0 0 {name=l15 sig_type=std_logic lab=VDD}
N 220 500 240 500 {lab=VDD}
C {devices/lab_pin.sym} 240 500 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 500 0 0 {name=MP1 L=1u W=48u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 530 520 550 {lab=n1}
C {devices/lab_pin.sym} 520 550 0 0 {name=l17 sig_type=std_logic lab=n1}
N 480 500 460 500 {lab=IN}
C {devices/lab_pin.sym} 460 500 0 0 {name=l18 sig_type=std_logic lab=IN}
N 520 470 520 450 {lab=pt}
C {devices/lab_pin.sym} 520 450 0 0 {name=l19 sig_type=std_logic lab=pt}
N 520 500 540 500 {lab=VDD}
C {devices/lab_pin.sym} 540 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 500 0 0 {name=MP2 L=1u W=48u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 530 820 550 {lab=OUT}
C {devices/lab_pin.sym} 820 550 0 0 {name=l21 sig_type=std_logic lab=OUT}
N 780 500 760 500 {lab=OUT}
C {devices/lab_pin.sym} 760 500 0 0 {name=l22 sig_type=std_logic lab=OUT}
N 820 470 820 450 {lab=pt}
C {devices/lab_pin.sym} 820 450 0 0 {name=l23 sig_type=std_logic lab=pt}
N 820 500 840 500 {lab=VDD}
C {devices/lab_pin.sym} 840 500 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1100 500 0 0 {name=MNL1 L=1u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 470 1120 450 {lab=n1}
C {devices/lab_pin.sym} 1120 450 0 0 {name=l25 sig_type=std_logic lab=n1}
N 1080 500 1060 500 {lab=n1}
C {devices/lab_pin.sym} 1060 500 0 0 {name=l26 sig_type=std_logic lab=n1}
N 1120 530 1120 550 {lab=VSS}
C {devices/lab_pin.sym} 1120 550 0 0 {name=l27 sig_type=std_logic lab=VSS}
N 1120 500 1140 500 {lab=VSS}
C {devices/lab_pin.sym} 1140 500 0 1 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=MNL2 L=1u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=OUT}
C {devices/lab_pin.sym} 220 650 0 0 {name=l29 sig_type=std_logic lab=OUT}
N 180 700 160 700 {lab=n1}
C {devices/lab_pin.sym} 160 700 0 0 {name=l30 sig_type=std_logic lab=n1}
N 220 730 220 750 {lab=VSS}
C {devices/lab_pin.sym} 220 750 0 0 {name=l31 sig_type=std_logic lab=VSS}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l32 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=MNT L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=nt}
C {devices/lab_pin.sym} 220 850 0 0 {name=l33 sig_type=std_logic lab=nt}
N 180 900 160 900 {lab=IREF}
C {devices/lab_pin.sym} 160 900 0 0 {name=l34 sig_type=std_logic lab=IREF}
N 220 930 220 950 {lab=VSS}
C {devices/lab_pin.sym} 220 950 0 0 {name=l35 sig_type=std_logic lab=VSS}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l36 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 900 0 0 {name=MN1 L=1u W=24u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 870 520 850 {lab=p1}
C {devices/lab_pin.sym} 520 850 0 0 {name=l37 sig_type=std_logic lab=p1}
N 480 900 460 900 {lab=IN}
C {devices/lab_pin.sym} 460 900 0 0 {name=l38 sig_type=std_logic lab=IN}
N 520 930 520 950 {lab=nt}
C {devices/lab_pin.sym} 520 950 0 0 {name=l39 sig_type=std_logic lab=nt}
N 520 900 540 900 {lab=VSS}
C {devices/lab_pin.sym} 540 900 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 900 0 0 {name=MN2 L=1u W=24u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 870 820 850 {lab=OUT}
C {devices/lab_pin.sym} 820 850 0 0 {name=l41 sig_type=std_logic lab=OUT}
N 780 900 760 900 {lab=OUT}
C {devices/lab_pin.sym} 760 900 0 0 {name=l42 sig_type=std_logic lab=OUT}
N 820 930 820 950 {lab=nt}
C {devices/lab_pin.sym} 820 950 0 0 {name=l43 sig_type=std_logic lab=nt}
N 820 900 840 900 {lab=VSS}
C {devices/lab_pin.sym} 840 900 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 900 0 0 {name=MPL1 L=1u W=32u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 930 1120 950 {lab=p1}
C {devices/lab_pin.sym} 1120 950 0 0 {name=l45 sig_type=std_logic lab=p1}
N 1080 900 1060 900 {lab=p1}
C {devices/lab_pin.sym} 1060 900 0 0 {name=l46 sig_type=std_logic lab=p1}
N 1120 870 1120 850 {lab=VDD}
C {devices/lab_pin.sym} 1120 850 0 0 {name=l47 sig_type=std_logic lab=VDD}
N 1120 900 1140 900 {lab=VDD}
C {devices/lab_pin.sym} 1140 900 0 1 {name=l48 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1100 0 0 {name=MPL2 L=1u W=32u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1130 220 1150 {lab=OUT}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l49 sig_type=std_logic lab=OUT}
N 180 1100 160 1100 {lab=p1}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l50 sig_type=std_logic lab=p1}
N 220 1070 220 1050 {lab=VDD}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l51 sig_type=std_logic lab=VDD}
N 220 1100 240 1100 {lab=VDD}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l52 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 500 1100 0 0 {name=COUT W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 500 1070 500 1050 {lab=OUT}
C {devices/lab_pin.sym} 500 1050 0 0 {name=l53 sig_type=std_logic lab=OUT}
N 500 1130 500 1150 {lab=VSS}
C {devices/lab_pin.sym} 500 1150 0 0 {name=l54 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1600 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
