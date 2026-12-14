v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {0.25x Gm Sub-Unit (exact matched scaling for complex BPF cross-coupling)} 100 80 0 0 0.6 0.6 {}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=VTN}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=VCM}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=OUTP}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=OUTN}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VDD}
C {devices/iopin.sym} -100 510 0 0 {name=p7 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MT1 L=2u W=5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=s1}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=s1}
N 180 300 160 300 {lab=VTN}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=VTN}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MT2 L=2u W=5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=s2}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=s2}
N 480 300 460 300 {lab=VTN}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=VTN}
N 520 330 520 350 {lab=VSS}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 300 0 0 {name=M1 L=1u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 270 820 250 {lab=OUTN}
C {devices/lab_pin.sym} 820 250 0 0 {name=l9 sig_type=std_logic lab=OUTN}
N 780 300 760 300 {lab=INP}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=INP}
N 820 330 820 350 {lab=s1}
C {devices/lab_pin.sym} 820 350 0 0 {name=l11 sig_type=std_logic lab=s1}
N 820 300 840 300 {lab=VSS}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 300 0 0 {name=M2 L=1u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 270 1120 250 {lab=OUTP}
C {devices/lab_pin.sym} 1120 250 0 0 {name=l13 sig_type=std_logic lab=OUTP}
N 1080 300 1060 300 {lab=INN}
C {devices/lab_pin.sym} 1060 300 0 0 {name=l14 sig_type=std_logic lab=INN}
N 1120 330 1120 350 {lab=s2}
C {devices/lab_pin.sym} 1120 350 0 0 {name=l15 sig_type=std_logic lab=s2}
N 1120 300 1140 300 {lab=VSS}
C {devices/lab_pin.sym} 1140 300 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=MDEG1A L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=s1}
C {devices/lab_pin.sym} 220 450 0 0 {name=l17 sig_type=std_logic lab=s1}
N 180 500 160 500 {lab=INP}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=INP}
N 220 530 220 550 {lab=md1a}
C {devices/lab_pin.sym} 220 550 0 0 {name=l19 sig_type=std_logic lab=md1a}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 500 0 0 {name=MDEG1B L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 470 520 450 {lab=md1a}
C {devices/lab_pin.sym} 520 450 0 0 {name=l21 sig_type=std_logic lab=md1a}
N 480 500 460 500 {lab=INP}
C {devices/lab_pin.sym} 460 500 0 0 {name=l22 sig_type=std_logic lab=INP}
N 520 530 520 550 {lab=md1b}
C {devices/lab_pin.sym} 520 550 0 0 {name=l23 sig_type=std_logic lab=md1b}
N 520 500 540 500 {lab=VSS}
C {devices/lab_pin.sym} 540 500 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 500 0 0 {name=MDEG1C L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 470 820 450 {lab=md1b}
C {devices/lab_pin.sym} 820 450 0 0 {name=l25 sig_type=std_logic lab=md1b}
N 780 500 760 500 {lab=INP}
C {devices/lab_pin.sym} 760 500 0 0 {name=l26 sig_type=std_logic lab=INP}
N 820 530 820 550 {lab=md1c}
C {devices/lab_pin.sym} 820 550 0 0 {name=l27 sig_type=std_logic lab=md1c}
N 820 500 840 500 {lab=VSS}
C {devices/lab_pin.sym} 840 500 0 1 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 500 0 0 {name=MDEG1D L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 470 1120 450 {lab=md1c}
C {devices/lab_pin.sym} 1120 450 0 0 {name=l29 sig_type=std_logic lab=md1c}
N 1080 500 1060 500 {lab=INP}
C {devices/lab_pin.sym} 1060 500 0 0 {name=l30 sig_type=std_logic lab=INP}
N 1120 530 1120 550 {lab=s2}
C {devices/lab_pin.sym} 1120 550 0 0 {name=l31 sig_type=std_logic lab=s2}
N 1120 500 1140 500 {lab=VSS}
C {devices/lab_pin.sym} 1140 500 0 1 {name=l32 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=MDEG2A L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=s1}
C {devices/lab_pin.sym} 220 650 0 0 {name=l33 sig_type=std_logic lab=s1}
N 180 700 160 700 {lab=INN}
C {devices/lab_pin.sym} 160 700 0 0 {name=l34 sig_type=std_logic lab=INN}
N 220 730 220 750 {lab=md2a}
C {devices/lab_pin.sym} 220 750 0 0 {name=l35 sig_type=std_logic lab=md2a}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l36 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 700 0 0 {name=MDEG2B L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 670 520 650 {lab=md2a}
C {devices/lab_pin.sym} 520 650 0 0 {name=l37 sig_type=std_logic lab=md2a}
N 480 700 460 700 {lab=INN}
C {devices/lab_pin.sym} 460 700 0 0 {name=l38 sig_type=std_logic lab=INN}
N 520 730 520 750 {lab=md2b}
C {devices/lab_pin.sym} 520 750 0 0 {name=l39 sig_type=std_logic lab=md2b}
N 520 700 540 700 {lab=VSS}
C {devices/lab_pin.sym} 540 700 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 700 0 0 {name=MDEG2C L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 670 820 650 {lab=md2b}
C {devices/lab_pin.sym} 820 650 0 0 {name=l41 sig_type=std_logic lab=md2b}
N 780 700 760 700 {lab=INN}
C {devices/lab_pin.sym} 760 700 0 0 {name=l42 sig_type=std_logic lab=INN}
N 820 730 820 750 {lab=md2c}
C {devices/lab_pin.sym} 820 750 0 0 {name=l43 sig_type=std_logic lab=md2c}
N 820 700 840 700 {lab=VSS}
C {devices/lab_pin.sym} 840 700 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 700 0 0 {name=MDEG2D L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 670 1120 650 {lab=md2c}
C {devices/lab_pin.sym} 1120 650 0 0 {name=l45 sig_type=std_logic lab=md2c}
N 1080 700 1060 700 {lab=INN}
C {devices/lab_pin.sym} 1060 700 0 0 {name=l46 sig_type=std_logic lab=INN}
N 1120 730 1120 750 {lab=s2}
C {devices/lab_pin.sym} 1120 750 0 0 {name=l47 sig_type=std_logic lab=s2}
N 1120 700 1140 700 {lab=VSS}
C {devices/lab_pin.sym} 1140 700 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 900 0 0 {name=MP1 L=2u W=5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 930 220 950 {lab=OUTN}
C {devices/lab_pin.sym} 220 950 0 0 {name=l49 sig_type=std_logic lab=OUTN}
N 180 900 160 900 {lab=vcmfb}
C {devices/lab_pin.sym} 160 900 0 0 {name=l50 sig_type=std_logic lab=vcmfb}
N 220 870 220 850 {lab=VDD}
C {devices/lab_pin.sym} 220 850 0 0 {name=l51 sig_type=std_logic lab=VDD}
N 220 900 240 900 {lab=VDD}
C {devices/lab_pin.sym} 240 900 0 1 {name=l52 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 900 0 0 {name=MP2 L=2u W=5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 930 520 950 {lab=OUTP}
C {devices/lab_pin.sym} 520 950 0 0 {name=l53 sig_type=std_logic lab=OUTP}
N 480 900 460 900 {lab=vcmfb}
C {devices/lab_pin.sym} 460 900 0 0 {name=l54 sig_type=std_logic lab=vcmfb}
N 520 870 520 850 {lab=VDD}
C {devices/lab_pin.sym} 520 850 0 0 {name=l55 sig_type=std_logic lab=VDD}
N 520 900 540 900 {lab=VDD}
C {devices/lab_pin.sym} 540 900 0 1 {name=l56 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 800 900 0 0 {name=MCT1 L=2u W=5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 870 820 850 {lab=ct1}
C {devices/lab_pin.sym} 820 850 0 0 {name=l57 sig_type=std_logic lab=ct1}
N 780 900 760 900 {lab=VTN}
C {devices/lab_pin.sym} 760 900 0 0 {name=l58 sig_type=std_logic lab=VTN}
N 820 930 820 950 {lab=VSS}
C {devices/lab_pin.sym} 820 950 0 0 {name=l59 sig_type=std_logic lab=VSS}
N 820 900 840 900 {lab=VSS}
C {devices/lab_pin.sym} 840 900 0 1 {name=l60 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 900 0 0 {name=MCT2 L=2u W=5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 870 1120 850 {lab=ct2}
C {devices/lab_pin.sym} 1120 850 0 0 {name=l61 sig_type=std_logic lab=ct2}
N 1080 900 1060 900 {lab=VTN}
C {devices/lab_pin.sym} 1060 900 0 0 {name=l62 sig_type=std_logic lab=VTN}
N 1120 930 1120 950 {lab=VSS}
C {devices/lab_pin.sym} 1120 950 0 0 {name=l63 sig_type=std_logic lab=VSS}
N 1120 900 1140 900 {lab=VSS}
C {devices/lab_pin.sym} 1140 900 0 1 {name=l64 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=MC1A L=1u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=VDD}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l65 sig_type=std_logic lab=VDD}
N 180 1100 160 1100 {lab=OUTP}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l66 sig_type=std_logic lab=OUTP}
N 220 1130 220 1150 {lab=ct1}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l67 sig_type=std_logic lab=ct1}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l68 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 1100 0 0 {name=MC2A L=1u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 1070 520 1050 {lab=vcmfb}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l69 sig_type=std_logic lab=vcmfb}
N 480 1100 460 1100 {lab=VCM}
C {devices/lab_pin.sym} 460 1100 0 0 {name=l70 sig_type=std_logic lab=VCM}
N 520 1130 520 1150 {lab=ct1}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l71 sig_type=std_logic lab=ct1}
N 520 1100 540 1100 {lab=VSS}
C {devices/lab_pin.sym} 540 1100 0 1 {name=l72 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 1100 0 0 {name=MC1B L=1u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1070 820 1050 {lab=VDD}
C {devices/lab_pin.sym} 820 1050 0 0 {name=l73 sig_type=std_logic lab=VDD}
N 780 1100 760 1100 {lab=OUTN}
C {devices/lab_pin.sym} 760 1100 0 0 {name=l74 sig_type=std_logic lab=OUTN}
N 820 1130 820 1150 {lab=ct2}
C {devices/lab_pin.sym} 820 1150 0 0 {name=l75 sig_type=std_logic lab=ct2}
N 820 1100 840 1100 {lab=VSS}
C {devices/lab_pin.sym} 840 1100 0 1 {name=l76 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 1100 0 0 {name=MC2B L=1u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 1070 1120 1050 {lab=vcmfb}
C {devices/lab_pin.sym} 1120 1050 0 0 {name=l77 sig_type=std_logic lab=vcmfb}
N 1080 1100 1060 1100 {lab=VCM}
C {devices/lab_pin.sym} 1060 1100 0 0 {name=l78 sig_type=std_logic lab=VCM}
N 1120 1130 1120 1150 {lab=ct2}
C {devices/lab_pin.sym} 1120 1150 0 0 {name=l79 sig_type=std_logic lab=ct2}
N 1120 1100 1140 1100 {lab=VSS}
C {devices/lab_pin.sym} 1140 1100 0 1 {name=l80 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 1300 0 0 {name=MPCML L=2u W=5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1330 220 1350 {lab=vcmfb}
C {devices/lab_pin.sym} 220 1350 0 0 {name=l81 sig_type=std_logic lab=vcmfb}
N 180 1300 160 1300 {lab=vcmfb}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l82 sig_type=std_logic lab=vcmfb}
N 220 1270 220 1250 {lab=VDD}
C {devices/lab_pin.sym} 220 1250 0 0 {name=l83 sig_type=std_logic lab=VDD}
N 220 1300 240 1300 {lab=VDD}
C {devices/lab_pin.sym} 240 1300 0 1 {name=l84 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 1800 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
