v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Symmetric 50%-duty Cross-Coupled 2-phase LO buffer (785.664 MHz)} 100 80 0 0 0.6 0.6 {}
T {OP path: IP > IN -> ap drops -> bp rises -> cp drops -> OP rises} 100 190 0 0 0.4 0.4 {layer=8}
T {ON path: IN > IP -> an drops -> ON rises (exact mirror)} 100 790 0 0 0.4 0.4 {layer=8}
T {Cross-coupled duty-cycle & 180-deg phase-locking inverters (bp<->bn, cp<->cn)} 100 1390 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=IP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=VBN}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=OP}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=ON}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=CKO}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VDD}
C {devices/iopin.sym} -100 510 0 0 {name=p7 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MT1 L=0.56u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=t1}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=t1}
N 180 300 160 300 {lab=VBN}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=VBN}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=M1A L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=d1a}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=d1a}
N 480 300 460 300 {lab=IN}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=IN}
N 520 330 520 350 {lab=t1}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=t1}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 300 0 0 {name=M1B L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 270 820 250 {lab=ap}
C {devices/lab_pin.sym} 820 250 0 0 {name=l9 sig_type=std_logic lab=ap}
N 780 300 760 300 {lab=IP}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=IP}
N 820 330 820 350 {lab=t1}
C {devices/lab_pin.sym} 820 350 0 0 {name=l11 sig_type=std_logic lab=t1}
N 820 300 840 300 {lab=VSS}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 300 0 0 {name=MP1A L=0.28u W=5.2u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 330 1120 350 {lab=d1a}
C {devices/lab_pin.sym} 1120 350 0 0 {name=l13 sig_type=std_logic lab=d1a}
N 1080 300 1060 300 {lab=d1a}
C {devices/lab_pin.sym} 1060 300 0 0 {name=l14 sig_type=std_logic lab=d1a}
N 1120 270 1120 250 {lab=VDD}
C {devices/lab_pin.sym} 1120 250 0 0 {name=l15 sig_type=std_logic lab=VDD}
N 1120 300 1140 300 {lab=VDD}
C {devices/lab_pin.sym} 1140 300 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 500 0 0 {name=MP1B L=0.28u W=5.2u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 530 220 550 {lab=ap}
C {devices/lab_pin.sym} 220 550 0 0 {name=l17 sig_type=std_logic lab=ap}
N 180 500 160 500 {lab=d1a}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=d1a}
N 220 470 220 450 {lab=VDD}
C {devices/lab_pin.sym} 220 450 0 0 {name=l19 sig_type=std_logic lab=VDD}
N 220 500 240 500 {lab=VDD}
C {devices/lab_pin.sym} 240 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 500 500 0 0 {name=IP1N L=0.28u W=4u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 470 520 450 {lab=bp}
C {devices/lab_pin.sym} 520 450 0 0 {name=l21 sig_type=std_logic lab=bp}
N 480 500 460 500 {lab=ap}
C {devices/lab_pin.sym} 460 500 0 0 {name=l22 sig_type=std_logic lab=ap}
N 520 530 520 550 {lab=VSS}
C {devices/lab_pin.sym} 520 550 0 0 {name=l23 sig_type=std_logic lab=VSS}
N 520 500 540 500 {lab=VSS}
C {devices/lab_pin.sym} 540 500 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 500 0 0 {name=IP1P L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 530 820 550 {lab=bp}
C {devices/lab_pin.sym} 820 550 0 0 {name=l25 sig_type=std_logic lab=bp}
N 780 500 760 500 {lab=ap}
C {devices/lab_pin.sym} 760 500 0 0 {name=l26 sig_type=std_logic lab=ap}
N 820 470 820 450 {lab=VDD}
C {devices/lab_pin.sym} 820 450 0 0 {name=l27 sig_type=std_logic lab=VDD}
N 820 500 840 500 {lab=VDD}
C {devices/lab_pin.sym} 840 500 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {inv_lo2n.sym} 1100 500 0 0 {name=XIP2 }
N 990 480 970 480 {lab=bp}
C {devices/lab_pin.sym} 970 480 0 0 {name=l29 sig_type=std_logic lab=bp}
N 1210 480 1230 480 {lab=cp}
C {devices/lab_pin.sym} 1230 480 0 1 {name=l30 sig_type=std_logic lab=cp}
N 1210 500 1230 500 {lab=VDD}
C {devices/lab_pin.sym} 1230 500 0 1 {name=l31 sig_type=std_logic lab=VDD}
N 1210 520 1230 520 {lab=VSS}
C {devices/lab_pin.sym} 1230 520 0 1 {name=l32 sig_type=std_logic lab=VSS}
C {inv_lo3p.sym} 200 700 0 0 {name=XIP3 }
N 90 680 70 680 {lab=cp}
C {devices/lab_pin.sym} 70 680 0 0 {name=l33 sig_type=std_logic lab=cp}
N 310 680 330 680 {lab=OP}
C {devices/lab_pin.sym} 330 680 0 1 {name=l34 sig_type=std_logic lab=OP}
N 310 700 330 700 {lab=VDD}
C {devices/lab_pin.sym} 330 700 0 1 {name=l35 sig_type=std_logic lab=VDD}
N 310 720 330 720 {lab=VSS}
C {devices/lab_pin.sym} 330 720 0 1 {name=l36 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=MT2 L=0.56u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=t2}
C {devices/lab_pin.sym} 220 850 0 0 {name=l37 sig_type=std_logic lab=t2}
N 180 900 160 900 {lab=VBN}
C {devices/lab_pin.sym} 160 900 0 0 {name=l38 sig_type=std_logic lab=VBN}
N 220 930 220 950 {lab=VSS}
C {devices/lab_pin.sym} 220 950 0 0 {name=l39 sig_type=std_logic lab=VSS}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 900 0 0 {name=M2A L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 870 520 850 {lab=d2a}
C {devices/lab_pin.sym} 520 850 0 0 {name=l41 sig_type=std_logic lab=d2a}
N 480 900 460 900 {lab=IP}
C {devices/lab_pin.sym} 460 900 0 0 {name=l42 sig_type=std_logic lab=IP}
N 520 930 520 950 {lab=t2}
C {devices/lab_pin.sym} 520 950 0 0 {name=l43 sig_type=std_logic lab=t2}
N 520 900 540 900 {lab=VSS}
C {devices/lab_pin.sym} 540 900 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 900 0 0 {name=M2B L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 870 820 850 {lab=an}
C {devices/lab_pin.sym} 820 850 0 0 {name=l45 sig_type=std_logic lab=an}
N 780 900 760 900 {lab=IN}
C {devices/lab_pin.sym} 760 900 0 0 {name=l46 sig_type=std_logic lab=IN}
N 820 930 820 950 {lab=t2}
C {devices/lab_pin.sym} 820 950 0 0 {name=l47 sig_type=std_logic lab=t2}
N 820 900 840 900 {lab=VSS}
C {devices/lab_pin.sym} 840 900 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 900 0 0 {name=MP2A L=0.28u W=5.2u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 930 1120 950 {lab=d2a}
C {devices/lab_pin.sym} 1120 950 0 0 {name=l49 sig_type=std_logic lab=d2a}
N 1080 900 1060 900 {lab=d2a}
C {devices/lab_pin.sym} 1060 900 0 0 {name=l50 sig_type=std_logic lab=d2a}
N 1120 870 1120 850 {lab=VDD}
C {devices/lab_pin.sym} 1120 850 0 0 {name=l51 sig_type=std_logic lab=VDD}
N 1120 900 1140 900 {lab=VDD}
C {devices/lab_pin.sym} 1140 900 0 1 {name=l52 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1100 0 0 {name=MP2B L=0.28u W=5.2u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1130 220 1150 {lab=an}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l53 sig_type=std_logic lab=an}
N 180 1100 160 1100 {lab=d2a}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l54 sig_type=std_logic lab=d2a}
N 220 1070 220 1050 {lab=VDD}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l55 sig_type=std_logic lab=VDD}
N 220 1100 240 1100 {lab=VDD}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l56 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 500 1100 0 0 {name=IN1N L=0.28u W=4u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 1070 520 1050 {lab=bn}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l57 sig_type=std_logic lab=bn}
N 480 1100 460 1100 {lab=an}
C {devices/lab_pin.sym} 460 1100 0 0 {name=l58 sig_type=std_logic lab=an}
N 520 1130 520 1150 {lab=VSS}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l59 sig_type=std_logic lab=VSS}
N 520 1100 540 1100 {lab=VSS}
C {devices/lab_pin.sym} 540 1100 0 1 {name=l60 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 1100 0 0 {name=IN1P L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 1130 820 1150 {lab=bn}
C {devices/lab_pin.sym} 820 1150 0 0 {name=l61 sig_type=std_logic lab=bn}
N 780 1100 760 1100 {lab=an}
C {devices/lab_pin.sym} 760 1100 0 0 {name=l62 sig_type=std_logic lab=an}
N 820 1070 820 1050 {lab=VDD}
C {devices/lab_pin.sym} 820 1050 0 0 {name=l63 sig_type=std_logic lab=VDD}
N 820 1100 840 1100 {lab=VDD}
C {devices/lab_pin.sym} 840 1100 0 1 {name=l64 sig_type=std_logic lab=VDD}
C {inv_lo2n.sym} 1100 1100 0 0 {name=XIN2 }
N 990 1080 970 1080 {lab=bn}
C {devices/lab_pin.sym} 970 1080 0 0 {name=l65 sig_type=std_logic lab=bn}
N 1210 1080 1230 1080 {lab=cn}
C {devices/lab_pin.sym} 1230 1080 0 1 {name=l66 sig_type=std_logic lab=cn}
N 1210 1100 1230 1100 {lab=VDD}
C {devices/lab_pin.sym} 1230 1100 0 1 {name=l67 sig_type=std_logic lab=VDD}
N 1210 1120 1230 1120 {lab=VSS}
C {devices/lab_pin.sym} 1230 1120 0 1 {name=l68 sig_type=std_logic lab=VSS}
C {inv_lo3p.sym} 200 1300 0 0 {name=XIN3 }
N 90 1280 70 1280 {lab=cn}
C {devices/lab_pin.sym} 70 1280 0 0 {name=l69 sig_type=std_logic lab=cn}
N 310 1280 330 1280 {lab=ON}
C {devices/lab_pin.sym} 330 1280 0 1 {name=l70 sig_type=std_logic lab=ON}
N 310 1300 330 1300 {lab=VDD}
C {devices/lab_pin.sym} 330 1300 0 1 {name=l71 sig_type=std_logic lab=VDD}
N 310 1320 330 1320 {lab=VSS}
C {devices/lab_pin.sym} 330 1320 0 1 {name=l72 sig_type=std_logic lab=VSS}
C {inv_ck.sym} 500 1300 0 0 {name=XCKP }
N 390 1280 370 1280 {lab=bp}
C {devices/lab_pin.sym} 370 1280 0 0 {name=l73 sig_type=std_logic lab=bp}
N 610 1280 630 1280 {lab=CKO}
C {devices/lab_pin.sym} 630 1280 0 1 {name=l74 sig_type=std_logic lab=CKO}
N 610 1300 630 1300 {lab=VDD}
C {devices/lab_pin.sym} 630 1300 0 1 {name=l75 sig_type=std_logic lab=VDD}
N 610 1320 630 1320 {lab=VSS}
C {devices/lab_pin.sym} 630 1320 0 1 {name=l76 sig_type=std_logic lab=VSS}
C {inv_ck.sym} 800 1300 0 0 {name=XCKN }
N 690 1280 670 1280 {lab=bn}
C {devices/lab_pin.sym} 670 1280 0 0 {name=l77 sig_type=std_logic lab=bn}
N 910 1280 930 1280 {lab=ckn}
C {devices/lab_pin.sym} 930 1280 0 1 {name=l78 sig_type=std_logic lab=ckn}
N 910 1300 930 1300 {lab=VDD}
C {devices/lab_pin.sym} 930 1300 0 1 {name=l79 sig_type=std_logic lab=VDD}
N 910 1320 930 1320 {lab=VSS}
C {devices/lab_pin.sym} 930 1320 0 1 {name=l80 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1500 0 0 {name=XX1N L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1470 220 1450 {lab=bp}
C {devices/lab_pin.sym} 220 1450 0 0 {name=l81 sig_type=std_logic lab=bp}
N 180 1500 160 1500 {lab=bn}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l82 sig_type=std_logic lab=bn}
N 220 1530 220 1550 {lab=VSS}
C {devices/lab_pin.sym} 220 1550 0 0 {name=l83 sig_type=std_logic lab=VSS}
N 220 1500 240 1500 {lab=VSS}
C {devices/lab_pin.sym} 240 1500 0 1 {name=l84 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 1500 0 0 {name=XX1P L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1530 520 1550 {lab=bp}
C {devices/lab_pin.sym} 520 1550 0 0 {name=l85 sig_type=std_logic lab=bp}
N 480 1500 460 1500 {lab=bn}
C {devices/lab_pin.sym} 460 1500 0 0 {name=l86 sig_type=std_logic lab=bn}
N 520 1470 520 1450 {lab=VDD}
C {devices/lab_pin.sym} 520 1450 0 0 {name=l87 sig_type=std_logic lab=VDD}
N 520 1500 540 1500 {lab=VDD}
C {devices/lab_pin.sym} 540 1500 0 1 {name=l88 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 800 1500 0 0 {name=XX2N L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1470 820 1450 {lab=bn}
C {devices/lab_pin.sym} 820 1450 0 0 {name=l89 sig_type=std_logic lab=bn}
N 780 1500 760 1500 {lab=bp}
C {devices/lab_pin.sym} 760 1500 0 0 {name=l90 sig_type=std_logic lab=bp}
N 820 1530 820 1550 {lab=VSS}
C {devices/lab_pin.sym} 820 1550 0 0 {name=l91 sig_type=std_logic lab=VSS}
N 820 1500 840 1500 {lab=VSS}
C {devices/lab_pin.sym} 840 1500 0 1 {name=l92 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 1500 0 0 {name=XX2P L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 1530 1120 1550 {lab=bn}
C {devices/lab_pin.sym} 1120 1550 0 0 {name=l93 sig_type=std_logic lab=bn}
N 1080 1500 1060 1500 {lab=bp}
C {devices/lab_pin.sym} 1060 1500 0 0 {name=l94 sig_type=std_logic lab=bp}
N 1120 1470 1120 1450 {lab=VDD}
C {devices/lab_pin.sym} 1120 1450 0 0 {name=l95 sig_type=std_logic lab=VDD}
N 1120 1500 1140 1500 {lab=VDD}
C {devices/lab_pin.sym} 1140 1500 0 1 {name=l96 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 1700 0 0 {name=XX3N L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1670 220 1650 {lab=cp}
C {devices/lab_pin.sym} 220 1650 0 0 {name=l97 sig_type=std_logic lab=cp}
N 180 1700 160 1700 {lab=cn}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l98 sig_type=std_logic lab=cn}
N 220 1730 220 1750 {lab=VSS}
C {devices/lab_pin.sym} 220 1750 0 0 {name=l99 sig_type=std_logic lab=VSS}
N 220 1700 240 1700 {lab=VSS}
C {devices/lab_pin.sym} 240 1700 0 1 {name=l100 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 1700 0 0 {name=XX3P L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1730 520 1750 {lab=cp}
C {devices/lab_pin.sym} 520 1750 0 0 {name=l101 sig_type=std_logic lab=cp}
N 480 1700 460 1700 {lab=cn}
C {devices/lab_pin.sym} 460 1700 0 0 {name=l102 sig_type=std_logic lab=cn}
N 520 1670 520 1650 {lab=VDD}
C {devices/lab_pin.sym} 520 1650 0 0 {name=l103 sig_type=std_logic lab=VDD}
N 520 1700 540 1700 {lab=VDD}
C {devices/lab_pin.sym} 540 1700 0 1 {name=l104 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 800 1700 0 0 {name=XX4N L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1670 820 1650 {lab=cn}
C {devices/lab_pin.sym} 820 1650 0 0 {name=l105 sig_type=std_logic lab=cn}
N 780 1700 760 1700 {lab=cp}
C {devices/lab_pin.sym} 760 1700 0 0 {name=l106 sig_type=std_logic lab=cp}
N 820 1730 820 1750 {lab=VSS}
C {devices/lab_pin.sym} 820 1750 0 0 {name=l107 sig_type=std_logic lab=VSS}
N 820 1700 840 1700 {lab=VSS}
C {devices/lab_pin.sym} 840 1700 0 1 {name=l108 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 1700 0 0 {name=XX4P L=0.28u W=5u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 1730 1120 1750 {lab=cn}
C {devices/lab_pin.sym} 1120 1750 0 0 {name=l109 sig_type=std_logic lab=cn}
N 1080 1700 1060 1700 {lab=cp}
C {devices/lab_pin.sym} 1060 1700 0 0 {name=l110 sig_type=std_logic lab=cp}
N 1120 1670 1120 1650 {lab=VDD}
C {devices/lab_pin.sym} 1120 1650 0 0 {name=l111 sig_type=std_logic lab=VDD}
N 1120 1700 1140 1700 {lab=VDD}
C {devices/lab_pin.sym} 1140 1700 0 1 {name=l112 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 2200 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
