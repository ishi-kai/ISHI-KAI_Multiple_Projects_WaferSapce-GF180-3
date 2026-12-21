v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Preamp-Isolated StrongARM Comparator rev.5 (low kickback, <3.63V stress)} 100 80 0 0 0.6 0.6 {}
T {Differential-difference preamp (Av ~ 3x, 60 uA tail -> blocks kickback & cuts offset 3x)} 100 190 0 0 0.4 0.4 {layer=8}
T {StrongARM dynamic latch (driven by preamp pp/pn)} 100 590 0 0 0.4 0.4 {layer=8}
T {Matched 2-inv buffers + NAND SR latch (isolates op/on from state-dependent SR kickback -> <2 mV hyst, rev.5b)} 100 1190 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=REFP}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=REFN}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=CLK}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=NB}
C {devices/opin.sym} -100 480 0 0 {name=p6 lab=Q}
C {devices/opin.sym} -100 510 0 0 {name=p7 lab=QB}
C {devices/iopin.sym} -100 540 0 0 {name=p8 lab=VDD}
C {devices/iopin.sym} -100 570 0 0 {name=p9 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MPT L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=pt}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=pt}
N 180 300 160 300 {lab=NB}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=NB}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MP1 L=0.5u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=pn}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=pn}
N 480 300 460 300 {lab=INP}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=INP}
N 520 330 520 350 {lab=pt}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=pt}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 300 0 0 {name=MP2 L=0.5u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 270 820 250 {lab=pp}
C {devices/lab_pin.sym} 820 250 0 0 {name=l9 sig_type=std_logic lab=pp}
N 780 300 760 300 {lab=INN}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=INN}
N 820 330 820 350 {lab=pt}
C {devices/lab_pin.sym} 820 350 0 0 {name=l11 sig_type=std_logic lab=pt}
N 820 300 840 300 {lab=VSS}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 300 0 0 {name=MP3 L=0.5u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 270 1120 250 {lab=pp}
C {devices/lab_pin.sym} 1120 250 0 0 {name=l13 sig_type=std_logic lab=pp}
N 1080 300 1060 300 {lab=REFP}
C {devices/lab_pin.sym} 1060 300 0 0 {name=l14 sig_type=std_logic lab=REFP}
N 1120 330 1120 350 {lab=pt}
C {devices/lab_pin.sym} 1120 350 0 0 {name=l15 sig_type=std_logic lab=pt}
N 1120 300 1140 300 {lab=VSS}
C {devices/lab_pin.sym} 1140 300 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=MP4 L=0.5u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=pn}
C {devices/lab_pin.sym} 220 450 0 0 {name=l17 sig_type=std_logic lab=pn}
N 180 500 160 500 {lab=REFN}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=REFN}
N 220 530 220 550 {lab=pt}
C {devices/lab_pin.sym} 220 550 0 0 {name=l19 sig_type=std_logic lab=pt}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 500 500 0 0 {name=RPL1 W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 500 530 500 550 {lab=pn}
C {devices/lab_pin.sym} 500 550 0 0 {name=l21 sig_type=std_logic lab=pn}
N 500 470 500 450 {lab=VDD}
C {devices/lab_pin.sym} 500 450 0 0 {name=l22 sig_type=std_logic lab=VDD}
N 480 500 460 500 {lab=VSS}
C {devices/lab_pin.sym} 460 500 0 0 {name=l23 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 500 0 0 {name=RPL2 W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 530 800 550 {lab=pp}
C {devices/lab_pin.sym} 800 550 0 0 {name=l24 sig_type=std_logic lab=pp}
N 800 470 800 450 {lab=VDD}
C {devices/lab_pin.sym} 800 450 0 0 {name=l25 sig_type=std_logic lab=VDD}
N 780 500 760 500 {lab=VSS}
C {devices/lab_pin.sym} 760 500 0 0 {name=l26 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=MT L=0.28u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=t}
C {devices/lab_pin.sym} 220 650 0 0 {name=l27 sig_type=std_logic lab=t}
N 180 700 160 700 {lab=CLK}
C {devices/lab_pin.sym} 160 700 0 0 {name=l28 sig_type=std_logic lab=CLK}
N 220 730 220 750 {lab=VSS}
C {devices/lab_pin.sym} 220 750 0 0 {name=l29 sig_type=std_logic lab=VSS}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l30 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 700 0 0 {name=M1 L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 670 520 650 {lab=x1}
C {devices/lab_pin.sym} 520 650 0 0 {name=l31 sig_type=std_logic lab=x1}
N 480 700 460 700 {lab=pp}
C {devices/lab_pin.sym} 460 700 0 0 {name=l32 sig_type=std_logic lab=pp}
N 520 730 520 750 {lab=t}
C {devices/lab_pin.sym} 520 750 0 0 {name=l33 sig_type=std_logic lab=t}
N 520 700 540 700 {lab=VSS}
C {devices/lab_pin.sym} 540 700 0 1 {name=l34 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 700 0 0 {name=M2 L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 670 820 650 {lab=x2}
C {devices/lab_pin.sym} 820 650 0 0 {name=l35 sig_type=std_logic lab=x2}
N 780 700 760 700 {lab=pn}
C {devices/lab_pin.sym} 760 700 0 0 {name=l36 sig_type=std_logic lab=pn}
N 820 730 820 750 {lab=t}
C {devices/lab_pin.sym} 820 750 0 0 {name=l37 sig_type=std_logic lab=t}
N 820 700 840 700 {lab=VSS}
C {devices/lab_pin.sym} 840 700 0 1 {name=l38 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 700 0 0 {name=M5 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 670 1120 650 {lab=on}
C {devices/lab_pin.sym} 1120 650 0 0 {name=l39 sig_type=std_logic lab=on}
N 1080 700 1060 700 {lab=op}
C {devices/lab_pin.sym} 1060 700 0 0 {name=l40 sig_type=std_logic lab=op}
N 1120 730 1120 750 {lab=x1}
C {devices/lab_pin.sym} 1120 750 0 0 {name=l41 sig_type=std_logic lab=x1}
N 1120 700 1140 700 {lab=VSS}
C {devices/lab_pin.sym} 1140 700 0 1 {name=l42 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=M6 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=op}
C {devices/lab_pin.sym} 220 850 0 0 {name=l43 sig_type=std_logic lab=op}
N 180 900 160 900 {lab=on}
C {devices/lab_pin.sym} 160 900 0 0 {name=l44 sig_type=std_logic lab=on}
N 220 930 220 950 {lab=x2}
C {devices/lab_pin.sym} 220 950 0 0 {name=l45 sig_type=std_logic lab=x2}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l46 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 900 0 0 {name=M7 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 930 520 950 {lab=on}
C {devices/lab_pin.sym} 520 950 0 0 {name=l47 sig_type=std_logic lab=on}
N 480 900 460 900 {lab=op}
C {devices/lab_pin.sym} 460 900 0 0 {name=l48 sig_type=std_logic lab=op}
N 520 870 520 850 {lab=VDD}
C {devices/lab_pin.sym} 520 850 0 0 {name=l49 sig_type=std_logic lab=VDD}
N 520 900 540 900 {lab=VDD}
C {devices/lab_pin.sym} 540 900 0 1 {name=l50 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 900 0 0 {name=M8 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 930 820 950 {lab=op}
C {devices/lab_pin.sym} 820 950 0 0 {name=l51 sig_type=std_logic lab=op}
N 780 900 760 900 {lab=on}
C {devices/lab_pin.sym} 760 900 0 0 {name=l52 sig_type=std_logic lab=on}
N 820 870 820 850 {lab=VDD}
C {devices/lab_pin.sym} 820 850 0 0 {name=l53 sig_type=std_logic lab=VDD}
N 820 900 840 900 {lab=VDD}
C {devices/lab_pin.sym} 840 900 0 1 {name=l54 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 900 0 0 {name=M9 L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 930 1120 950 {lab=on}
C {devices/lab_pin.sym} 1120 950 0 0 {name=l55 sig_type=std_logic lab=on}
N 1080 900 1060 900 {lab=CLK}
C {devices/lab_pin.sym} 1060 900 0 0 {name=l56 sig_type=std_logic lab=CLK}
N 1120 870 1120 850 {lab=VDD}
C {devices/lab_pin.sym} 1120 850 0 0 {name=l57 sig_type=std_logic lab=VDD}
N 1120 900 1140 900 {lab=VDD}
C {devices/lab_pin.sym} 1140 900 0 1 {name=l58 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1100 0 0 {name=M10 L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1130 220 1150 {lab=op}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l59 sig_type=std_logic lab=op}
N 180 1100 160 1100 {lab=CLK}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l60 sig_type=std_logic lab=CLK}
N 220 1070 220 1050 {lab=VDD}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l61 sig_type=std_logic lab=VDD}
N 220 1100 240 1100 {lab=VDD}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l62 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 1100 0 0 {name=M11 L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1130 520 1150 {lab=x1}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l63 sig_type=std_logic lab=x1}
N 480 1100 460 1100 {lab=CLK}
C {devices/lab_pin.sym} 460 1100 0 0 {name=l64 sig_type=std_logic lab=CLK}
N 520 1070 520 1050 {lab=VDD}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l65 sig_type=std_logic lab=VDD}
N 520 1100 540 1100 {lab=VDD}
C {devices/lab_pin.sym} 540 1100 0 1 {name=l66 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 1100 0 0 {name=M12 L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 1130 820 1150 {lab=x2}
C {devices/lab_pin.sym} 820 1150 0 0 {name=l67 sig_type=std_logic lab=x2}
N 780 1100 760 1100 {lab=CLK}
C {devices/lab_pin.sym} 760 1100 0 0 {name=l68 sig_type=std_logic lab=CLK}
N 820 1070 820 1050 {lab=VDD}
C {devices/lab_pin.sym} 820 1050 0 0 {name=l69 sig_type=std_logic lab=VDD}
N 820 1100 840 1100 {lab=VDD}
C {devices/lab_pin.sym} 840 1100 0 1 {name=l70 sig_type=std_logic lab=VDD}
C {inv_dig.sym} 200 1300 0 0 {name=XBN1 }
N 90 1280 70 1280 {lab=on}
C {devices/lab_pin.sym} 70 1280 0 0 {name=l71 sig_type=std_logic lab=on}
N 310 1280 330 1280 {lab=on1}
C {devices/lab_pin.sym} 330 1280 0 1 {name=l72 sig_type=std_logic lab=on1}
N 310 1300 330 1300 {lab=VDD}
C {devices/lab_pin.sym} 330 1300 0 1 {name=l73 sig_type=std_logic lab=VDD}
N 310 1320 330 1320 {lab=VSS}
C {devices/lab_pin.sym} 330 1320 0 1 {name=l74 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 500 1300 0 0 {name=XBN2 }
N 390 1280 370 1280 {lab=on1}
C {devices/lab_pin.sym} 370 1280 0 0 {name=l75 sig_type=std_logic lab=on1}
N 610 1280 630 1280 {lab=on2}
C {devices/lab_pin.sym} 630 1280 0 1 {name=l76 sig_type=std_logic lab=on2}
N 610 1300 630 1300 {lab=VDD}
C {devices/lab_pin.sym} 630 1300 0 1 {name=l77 sig_type=std_logic lab=VDD}
N 610 1320 630 1320 {lab=VSS}
C {devices/lab_pin.sym} 630 1320 0 1 {name=l78 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 800 1300 0 0 {name=XBP1 }
N 690 1280 670 1280 {lab=op}
C {devices/lab_pin.sym} 670 1280 0 0 {name=l79 sig_type=std_logic lab=op}
N 910 1280 930 1280 {lab=op1}
C {devices/lab_pin.sym} 930 1280 0 1 {name=l80 sig_type=std_logic lab=op1}
N 910 1300 930 1300 {lab=VDD}
C {devices/lab_pin.sym} 930 1300 0 1 {name=l81 sig_type=std_logic lab=VDD}
N 910 1320 930 1320 {lab=VSS}
C {devices/lab_pin.sym} 930 1320 0 1 {name=l82 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1100 1300 0 0 {name=XBP2 }
N 990 1280 970 1280 {lab=op1}
C {devices/lab_pin.sym} 970 1280 0 0 {name=l83 sig_type=std_logic lab=op1}
N 1210 1280 1230 1280 {lab=op2}
C {devices/lab_pin.sym} 1230 1280 0 1 {name=l84 sig_type=std_logic lab=op2}
N 1210 1300 1230 1300 {lab=VDD}
C {devices/lab_pin.sym} 1230 1300 0 1 {name=l85 sig_type=std_logic lab=VDD}
N 1210 1320 1230 1320 {lab=VSS}
C {devices/lab_pin.sym} 1230 1320 0 1 {name=l86 sig_type=std_logic lab=VSS}
C {nand2.sym} 200 1500 0 0 {name=XS1 }
N 90 1480 70 1480 {lab=on2}
C {devices/lab_pin.sym} 70 1480 0 0 {name=l87 sig_type=std_logic lab=on2}
N 90 1500 70 1500 {lab=QB}
C {devices/lab_pin.sym} 70 1500 0 0 {name=l88 sig_type=std_logic lab=QB}
N 310 1480 330 1480 {lab=Q}
C {devices/lab_pin.sym} 330 1480 0 1 {name=l89 sig_type=std_logic lab=Q}
N 310 1500 330 1500 {lab=VDD}
C {devices/lab_pin.sym} 330 1500 0 1 {name=l90 sig_type=std_logic lab=VDD}
N 310 1520 330 1520 {lab=VSS}
C {devices/lab_pin.sym} 330 1520 0 1 {name=l91 sig_type=std_logic lab=VSS}
C {nand2.sym} 500 1500 0 0 {name=XS2 }
N 390 1480 370 1480 {lab=op2}
C {devices/lab_pin.sym} 370 1480 0 0 {name=l92 sig_type=std_logic lab=op2}
N 390 1500 370 1500 {lab=Q}
C {devices/lab_pin.sym} 370 1500 0 0 {name=l93 sig_type=std_logic lab=Q}
N 610 1480 630 1480 {lab=QB}
C {devices/lab_pin.sym} 630 1480 0 1 {name=l94 sig_type=std_logic lab=QB}
N 610 1500 630 1500 {lab=VDD}
C {devices/lab_pin.sym} 630 1500 0 1 {name=l95 sig_type=std_logic lab=VDD}
N 610 1520 630 1520 {lab=VSS}
C {devices/lab_pin.sym} 630 1520 0 1 {name=l96 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1980 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
