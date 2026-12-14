v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {IF test tap: TG + 2 pF + NMOS source follower (off: < 5 fF on the node)} 100 80 0 0 0.6 0.6 {}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=IN}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=VB}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=EN}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=ENB}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=OUT}
C {devices/iopin.sym} -100 450 0 0 {name=p5 lab=VDD}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MSN L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=x}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=x}
N 180 300 160 300 {lab=EN}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=EN}
N 220 330 220 350 {lab=IN}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=IN}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 300 0 0 {name=MSP L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 330 540 350 {lab=x}
C {devices/lab_pin.sym} 540 350 0 0 {name=l5 sig_type=std_logic lab=x}
N 500 300 480 300 {lab=ENB}
C {devices/lab_pin.sym} 480 300 0 0 {name=l6 sig_type=std_logic lab=ENB}
N 540 270 540 250 {lab=IN}
C {devices/lab_pin.sym} 540 250 0 0 {name=l7 sig_type=std_logic lab=IN}
N 540 300 560 300 {lab=VDD}
C {devices/lab_pin.sym} 560 300 0 1 {name=l8 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 840 300 0 0 {name=CAC W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 270 840 250 {lab=x}
C {devices/lab_pin.sym} 840 250 0 0 {name=l9 sig_type=std_logic lab=x}
N 840 330 840 350 {lab=g}
C {devices/lab_pin.sym} 840 350 0 0 {name=l10 sig_type=std_logic lab=g}
C {symbols/ppolyf_u_1k.sym} 1160 300 0 0 {name=RB W=1u L=200u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 330 1160 350 {lab=vbm}
C {devices/lab_pin.sym} 1160 350 0 0 {name=l11 sig_type=std_logic lab=vbm}
N 1160 270 1160 250 {lab=g}
C {devices/lab_pin.sym} 1160 250 0 0 {name=l12 sig_type=std_logic lab=g}
N 1140 300 1120 300 {lab=VSS}
C {devices/lab_pin.sym} 1120 300 0 0 {name=l13 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1480 300 0 0 {name=MBP L=0.28u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1500 330 1500 350 {lab=vbm}
C {devices/lab_pin.sym} 1500 350 0 0 {name=l14 sig_type=std_logic lab=vbm}
N 1460 300 1440 300 {lab=ENB}
C {devices/lab_pin.sym} 1440 300 0 0 {name=l15 sig_type=std_logic lab=ENB}
N 1500 270 1500 250 {lab=VB}
C {devices/lab_pin.sym} 1500 250 0 0 {name=l16 sig_type=std_logic lab=VB}
N 1500 300 1520 300 {lab=VDD}
C {devices/lab_pin.sym} 1520 300 0 1 {name=l17 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1800 300 0 0 {name=MBN L=0.28u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1820 270 1820 250 {lab=vbm}
C {devices/lab_pin.sym} 1820 250 0 0 {name=l18 sig_type=std_logic lab=vbm}
N 1780 300 1760 300 {lab=ENB}
C {devices/lab_pin.sym} 1760 300 0 0 {name=l19 sig_type=std_logic lab=ENB}
N 1820 330 1820 350 {lab=VSS}
C {devices/lab_pin.sym} 1820 350 0 0 {name=l20 sig_type=std_logic lab=VSS}
N 1820 300 1840 300 {lab=VSS}
C {devices/lab_pin.sym} 1840 300 0 1 {name=l21 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=MSF L=0.5u W=20u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=VDD}
C {devices/lab_pin.sym} 220 450 0 0 {name=l22 sig_type=std_logic lab=VDD}
N 180 500 160 500 {lab=g}
C {devices/lab_pin.sym} 160 500 0 0 {name=l23 sig_type=std_logic lab=g}
N 220 530 220 550 {lab=OUT}
C {devices/lab_pin.sym} 220 550 0 0 {name=l24 sig_type=std_logic lab=OUT}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l25 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1000 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
