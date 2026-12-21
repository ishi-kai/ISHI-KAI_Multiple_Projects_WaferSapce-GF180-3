v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Linearized MOS-Degenerated Gm Cell + Exact-Ratio 2-Pair CMFB} 100 80 0 0 0.6 0.6 {}
T {Split tails (VTN-controlled, wide for deep saturation in SS 85C) + wide NMOS diff pair + triode MOS degeneration} 100 190 0 0 0.4 0.4 {layer=8}
T {Pure PMOS current-source loads (no negative-R cross-couple!)} 100 590 0 0 0.4 0.4 {layer=8}
T {Exact-ratio 2-diff-pair CMFB: 0.5*(10u+10u)=10u into MPCML(10u) x2 -> MP1(20u) == MT1(20u)!} 100 790 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=VTN}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=VCM}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=OUTP}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=OUTN}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VDD}
C {devices/iopin.sym} -100 510 0 0 {name=p7 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MT1 L=2u W=20u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=s1}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=s1}
N 180 300 160 300 {lab=VTN}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=VTN}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MT2 L=2u W=20u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=s2}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=s2}
N 480 300 460 300 {lab=VTN}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=VTN}
N 520 330 520 350 {lab=VSS}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 300 0 0 {name=M1 L=1u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 270 820 250 {lab=OUTN}
C {devices/lab_pin.sym} 820 250 0 0 {name=l9 sig_type=std_logic lab=OUTN}
N 780 300 760 300 {lab=INP}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=INP}
N 820 330 820 350 {lab=s1}
C {devices/lab_pin.sym} 820 350 0 0 {name=l11 sig_type=std_logic lab=s1}
N 820 300 840 300 {lab=VSS}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 300 0 0 {name=M2 L=1u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 270 1120 250 {lab=OUTP}
C {devices/lab_pin.sym} 1120 250 0 0 {name=l13 sig_type=std_logic lab=OUTP}
N 1080 300 1060 300 {lab=INN}
C {devices/lab_pin.sym} 1060 300 0 0 {name=l14 sig_type=std_logic lab=INN}
N 1120 330 1120 350 {lab=s2}
C {devices/lab_pin.sym} 1120 350 0 0 {name=l15 sig_type=std_logic lab=s2}
N 1120 300 1140 300 {lab=VSS}
C {devices/lab_pin.sym} 1140 300 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=MDEG1 L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=s1}
C {devices/lab_pin.sym} 220 450 0 0 {name=l17 sig_type=std_logic lab=s1}
N 180 500 160 500 {lab=INP}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=INP}
N 220 530 220 550 {lab=s2}
C {devices/lab_pin.sym} 220 550 0 0 {name=l19 sig_type=std_logic lab=s2}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 500 0 0 {name=MDEG2 L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 470 520 450 {lab=s1}
C {devices/lab_pin.sym} 520 450 0 0 {name=l21 sig_type=std_logic lab=s1}
N 480 500 460 500 {lab=INN}
C {devices/lab_pin.sym} 460 500 0 0 {name=l22 sig_type=std_logic lab=INN}
N 520 530 520 550 {lab=s2}
C {devices/lab_pin.sym} 520 550 0 0 {name=l23 sig_type=std_logic lab=s2}
N 520 500 540 500 {lab=VSS}
C {devices/lab_pin.sym} 540 500 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 700 0 0 {name=MP1 L=2u W=20u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 730 220 750 {lab=OUTN}
C {devices/lab_pin.sym} 220 750 0 0 {name=l25 sig_type=std_logic lab=OUTN}
N 180 700 160 700 {lab=vcmfb}
C {devices/lab_pin.sym} 160 700 0 0 {name=l26 sig_type=std_logic lab=vcmfb}
N 220 670 220 650 {lab=VDD}
C {devices/lab_pin.sym} 220 650 0 0 {name=l27 sig_type=std_logic lab=VDD}
N 220 700 240 700 {lab=VDD}
C {devices/lab_pin.sym} 240 700 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 700 0 0 {name=MP2 L=2u W=20u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 730 520 750 {lab=OUTP}
C {devices/lab_pin.sym} 520 750 0 0 {name=l29 sig_type=std_logic lab=OUTP}
N 480 700 460 700 {lab=vcmfb}
C {devices/lab_pin.sym} 460 700 0 0 {name=l30 sig_type=std_logic lab=vcmfb}
N 520 670 520 650 {lab=VDD}
C {devices/lab_pin.sym} 520 650 0 0 {name=l31 sig_type=std_logic lab=VDD}
N 520 700 540 700 {lab=VDD}
C {devices/lab_pin.sym} 540 700 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=MCT1 L=2u W=10u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=ct1}
C {devices/lab_pin.sym} 220 850 0 0 {name=l33 sig_type=std_logic lab=ct1}
N 180 900 160 900 {lab=VTN}
C {devices/lab_pin.sym} 160 900 0 0 {name=l34 sig_type=std_logic lab=VTN}
N 220 930 220 950 {lab=VSS}
C {devices/lab_pin.sym} 220 950 0 0 {name=l35 sig_type=std_logic lab=VSS}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l36 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 900 0 0 {name=MCT2 L=2u W=10u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 870 520 850 {lab=ct2}
C {devices/lab_pin.sym} 520 850 0 0 {name=l37 sig_type=std_logic lab=ct2}
N 480 900 460 900 {lab=VTN}
C {devices/lab_pin.sym} 460 900 0 0 {name=l38 sig_type=std_logic lab=VTN}
N 520 930 520 950 {lab=VSS}
C {devices/lab_pin.sym} 520 950 0 0 {name=l39 sig_type=std_logic lab=VSS}
N 520 900 540 900 {lab=VSS}
C {devices/lab_pin.sym} 540 900 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 900 0 0 {name=MC1A L=1u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 870 820 850 {lab=VDD}
C {devices/lab_pin.sym} 820 850 0 0 {name=l41 sig_type=std_logic lab=VDD}
N 780 900 760 900 {lab=OUTP}
C {devices/lab_pin.sym} 760 900 0 0 {name=l42 sig_type=std_logic lab=OUTP}
N 820 930 820 950 {lab=ct1}
C {devices/lab_pin.sym} 820 950 0 0 {name=l43 sig_type=std_logic lab=ct1}
N 820 900 840 900 {lab=VSS}
C {devices/lab_pin.sym} 840 900 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 900 0 0 {name=MC2A L=1u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 870 1120 850 {lab=vcmfb}
C {devices/lab_pin.sym} 1120 850 0 0 {name=l45 sig_type=std_logic lab=vcmfb}
N 1080 900 1060 900 {lab=VCM}
C {devices/lab_pin.sym} 1060 900 0 0 {name=l46 sig_type=std_logic lab=VCM}
N 1120 930 1120 950 {lab=ct1}
C {devices/lab_pin.sym} 1120 950 0 0 {name=l47 sig_type=std_logic lab=ct1}
N 1120 900 1140 900 {lab=VSS}
C {devices/lab_pin.sym} 1140 900 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=MC1B L=1u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=VDD}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l49 sig_type=std_logic lab=VDD}
N 180 1100 160 1100 {lab=OUTN}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l50 sig_type=std_logic lab=OUTN}
N 220 1130 220 1150 {lab=ct2}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l51 sig_type=std_logic lab=ct2}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 1100 0 0 {name=MC2B L=1u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 1070 520 1050 {lab=vcmfb}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l53 sig_type=std_logic lab=vcmfb}
N 480 1100 460 1100 {lab=VCM}
C {devices/lab_pin.sym} 460 1100 0 0 {name=l54 sig_type=std_logic lab=VCM}
N 520 1130 520 1150 {lab=ct2}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l55 sig_type=std_logic lab=ct2}
N 520 1100 540 1100 {lab=VSS}
C {devices/lab_pin.sym} 540 1100 0 1 {name=l56 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 1100 0 0 {name=MPCML L=2u W=10u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 1130 820 1150 {lab=vcmfb}
C {devices/lab_pin.sym} 820 1150 0 0 {name=l57 sig_type=std_logic lab=vcmfb}
N 780 1100 760 1100 {lab=vcmfb}
C {devices/lab_pin.sym} 760 1100 0 0 {name=l58 sig_type=std_logic lab=vcmfb}
N 820 1070 820 1050 {lab=VDD}
C {devices/lab_pin.sym} 820 1050 0 0 {name=l59 sig_type=std_logic lab=VDD}
N 820 1100 840 1100 {lab=VDD}
C {devices/lab_pin.sym} 840 1100 0 1 {name=l60 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 1600 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
