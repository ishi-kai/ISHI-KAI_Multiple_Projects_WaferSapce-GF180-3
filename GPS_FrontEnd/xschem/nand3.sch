v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {NAND3} 100 80 0 0 0.6 0.6 {}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=A}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=B}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=C}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=Y}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VDD}
C {devices/iopin.sym} -100 450 0 0 {name=p5 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MN1 L=0.28u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=Y}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=Y}
N 180 300 160 300 {lab=A}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=A}
N 220 330 220 350 {lab=n1}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=n1}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 300 0 0 {name=MN2 L=0.28u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 270 540 250 {lab=n1}
C {devices/lab_pin.sym} 540 250 0 0 {name=l5 sig_type=std_logic lab=n1}
N 500 300 480 300 {lab=B}
C {devices/lab_pin.sym} 480 300 0 0 {name=l6 sig_type=std_logic lab=B}
N 540 330 540 350 {lab=n2}
C {devices/lab_pin.sym} 540 350 0 0 {name=l7 sig_type=std_logic lab=n2}
N 540 300 560 300 {lab=VSS}
C {devices/lab_pin.sym} 560 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 300 0 0 {name=MN3 L=0.28u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 270 860 250 {lab=n2}
C {devices/lab_pin.sym} 860 250 0 0 {name=l9 sig_type=std_logic lab=n2}
N 820 300 800 300 {lab=C}
C {devices/lab_pin.sym} 800 300 0 0 {name=l10 sig_type=std_logic lab=C}
N 860 330 860 350 {lab=VSS}
C {devices/lab_pin.sym} 860 350 0 0 {name=l11 sig_type=std_logic lab=VSS}
N 860 300 880 300 {lab=VSS}
C {devices/lab_pin.sym} 880 300 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 300 0 0 {name=MP1 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 330 1180 350 {lab=Y}
C {devices/lab_pin.sym} 1180 350 0 0 {name=l13 sig_type=std_logic lab=Y}
N 1140 300 1120 300 {lab=A}
C {devices/lab_pin.sym} 1120 300 0 0 {name=l14 sig_type=std_logic lab=A}
N 1180 270 1180 250 {lab=VDD}
C {devices/lab_pin.sym} 1180 250 0 0 {name=l15 sig_type=std_logic lab=VDD}
N 1180 300 1200 300 {lab=VDD}
C {devices/lab_pin.sym} 1200 300 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1480 300 0 0 {name=MP2 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1500 330 1500 350 {lab=Y}
C {devices/lab_pin.sym} 1500 350 0 0 {name=l17 sig_type=std_logic lab=Y}
N 1460 300 1440 300 {lab=B}
C {devices/lab_pin.sym} 1440 300 0 0 {name=l18 sig_type=std_logic lab=B}
N 1500 270 1500 250 {lab=VDD}
C {devices/lab_pin.sym} 1500 250 0 0 {name=l19 sig_type=std_logic lab=VDD}
N 1500 300 1520 300 {lab=VDD}
C {devices/lab_pin.sym} 1520 300 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1800 300 0 0 {name=MP3 L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1820 330 1820 350 {lab=Y}
C {devices/lab_pin.sym} 1820 350 0 0 {name=l21 sig_type=std_logic lab=Y}
N 1780 300 1760 300 {lab=C}
C {devices/lab_pin.sym} 1760 300 0 0 {name=l22 sig_type=std_logic lab=C}
N 1820 270 1820 250 {lab=VDD}
C {devices/lab_pin.sym} 1820 250 0 0 {name=l23 sig_type=std_logic lab=VDD}
N 1820 300 1840 300 {lab=VDD}
C {devices/lab_pin.sym} 1840 300 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 800 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
