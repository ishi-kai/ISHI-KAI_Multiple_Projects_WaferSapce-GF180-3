v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Static TG DFF rev.5 (zero floating nodes, high-speed Magic 8.3.709 PEX)} 100 80 0 0 0.6 0.6 {}
T {local complementary clock (L=0.28u inv_ck 4u/8u)} 100 190 0 0 0.4 0.4 {layer=8}
T {master latch} 100 390 0 0 0.4 0.4 {layer=8}
T {slave latch} 100 790 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=D}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=CK}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=Q}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=QB}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VDD}
C {devices/iopin.sym} -100 450 0 0 {name=p5 lab=VSS}
C {inv_ck.sym} 200 300 0 0 {name=XCK1 }
N 90 280 70 280 {lab=CK}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=CK}
N 310 280 330 280 {lab=ckb}
C {devices/lab_pin.sym} 330 280 0 1 {name=l2 sig_type=std_logic lab=ckb}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {inv_ck.sym} 500 300 0 0 {name=XCK2 }
N 390 280 370 280 {lab=ckb}
C {devices/lab_pin.sym} 370 280 0 0 {name=l5 sig_type=std_logic lab=ckb}
N 610 280 630 280 {lab=cki}
C {devices/lab_pin.sym} 630 280 0 1 {name=l6 sig_type=std_logic lab=cki}
N 610 300 630 300 {lab=VDD}
C {devices/lab_pin.sym} 630 300 0 1 {name=l7 sig_type=std_logic lab=VDD}
N 610 320 630 320 {lab=VSS}
C {devices/lab_pin.sym} 630 320 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=T1N L=0.28u W=3.0u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=D}
C {devices/lab_pin.sym} 220 450 0 0 {name=l9 sig_type=std_logic lab=D}
N 180 500 160 500 {lab=ckb}
C {devices/lab_pin.sym} 160 500 0 0 {name=l10 sig_type=std_logic lab=ckb}
N 220 530 220 550 {lab=m}
C {devices/lab_pin.sym} 220 550 0 0 {name=l11 sig_type=std_logic lab=m}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 500 0 0 {name=T1P L=0.28u W=4.0u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 530 520 550 {lab=D}
C {devices/lab_pin.sym} 520 550 0 0 {name=l13 sig_type=std_logic lab=D}
N 480 500 460 500 {lab=cki}
C {devices/lab_pin.sym} 460 500 0 0 {name=l14 sig_type=std_logic lab=cki}
N 520 470 520 450 {lab=m}
C {devices/lab_pin.sym} 520 450 0 0 {name=l15 sig_type=std_logic lab=m}
N 520 500 540 500 {lab=VDD}
C {devices/lab_pin.sym} 540 500 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {inv_ck.sym} 800 500 0 0 {name=XM1 }
N 690 480 670 480 {lab=m}
C {devices/lab_pin.sym} 670 480 0 0 {name=l17 sig_type=std_logic lab=m}
N 910 480 930 480 {lab=mb}
C {devices/lab_pin.sym} 930 480 0 1 {name=l18 sig_type=std_logic lab=mb}
N 910 500 930 500 {lab=VDD}
C {devices/lab_pin.sym} 930 500 0 1 {name=l19 sig_type=std_logic lab=VDD}
N 910 520 930 520 {lab=VSS}
C {devices/lab_pin.sym} 930 520 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1100 500 0 0 {name=XM2 }
N 990 480 970 480 {lab=mb}
C {devices/lab_pin.sym} 970 480 0 0 {name=l21 sig_type=std_logic lab=mb}
N 1210 480 1230 480 {lab=mf}
C {devices/lab_pin.sym} 1230 480 0 1 {name=l22 sig_type=std_logic lab=mf}
N 1210 500 1230 500 {lab=VDD}
C {devices/lab_pin.sym} 1230 500 0 1 {name=l23 sig_type=std_logic lab=VDD}
N 1210 520 1230 520 {lab=VSS}
C {devices/lab_pin.sym} 1230 520 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=T2N L=0.28u W=0.7u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=mf}
C {devices/lab_pin.sym} 220 650 0 0 {name=l25 sig_type=std_logic lab=mf}
N 180 700 160 700 {lab=cki}
C {devices/lab_pin.sym} 160 700 0 0 {name=l26 sig_type=std_logic lab=cki}
N 220 730 220 750 {lab=m}
C {devices/lab_pin.sym} 220 750 0 0 {name=l27 sig_type=std_logic lab=m}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 700 0 0 {name=T2P L=0.28u W=1.0u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 730 520 750 {lab=mf}
C {devices/lab_pin.sym} 520 750 0 0 {name=l29 sig_type=std_logic lab=mf}
N 480 700 460 700 {lab=ckb}
C {devices/lab_pin.sym} 460 700 0 0 {name=l30 sig_type=std_logic lab=ckb}
N 520 670 520 650 {lab=m}
C {devices/lab_pin.sym} 520 650 0 0 {name=l31 sig_type=std_logic lab=m}
N 520 700 540 700 {lab=VDD}
C {devices/lab_pin.sym} 540 700 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=T3N L=0.28u W=3.0u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=mb}
C {devices/lab_pin.sym} 220 850 0 0 {name=l33 sig_type=std_logic lab=mb}
N 180 900 160 900 {lab=cki}
C {devices/lab_pin.sym} 160 900 0 0 {name=l34 sig_type=std_logic lab=cki}
N 220 930 220 950 {lab=sl}
C {devices/lab_pin.sym} 220 950 0 0 {name=l35 sig_type=std_logic lab=sl}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l36 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 900 0 0 {name=T3P L=0.28u W=4.0u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 930 520 950 {lab=mb}
C {devices/lab_pin.sym} 520 950 0 0 {name=l37 sig_type=std_logic lab=mb}
N 480 900 460 900 {lab=ckb}
C {devices/lab_pin.sym} 460 900 0 0 {name=l38 sig_type=std_logic lab=ckb}
N 520 870 520 850 {lab=sl}
C {devices/lab_pin.sym} 520 850 0 0 {name=l39 sig_type=std_logic lab=sl}
N 520 900 540 900 {lab=VDD}
C {devices/lab_pin.sym} 540 900 0 1 {name=l40 sig_type=std_logic lab=VDD}
C {inv_ck.sym} 800 900 0 0 {name=XS1 }
N 690 880 670 880 {lab=sl}
C {devices/lab_pin.sym} 670 880 0 0 {name=l41 sig_type=std_logic lab=sl}
N 910 880 930 880 {lab=Q}
C {devices/lab_pin.sym} 930 880 0 1 {name=l42 sig_type=std_logic lab=Q}
N 910 900 930 900 {lab=VDD}
C {devices/lab_pin.sym} 930 900 0 1 {name=l43 sig_type=std_logic lab=VDD}
N 910 920 930 920 {lab=VSS}
C {devices/lab_pin.sym} 930 920 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {inv_ck.sym} 1100 900 0 0 {name=XS2 }
N 990 880 970 880 {lab=Q}
C {devices/lab_pin.sym} 970 880 0 0 {name=l45 sig_type=std_logic lab=Q}
N 1210 880 1230 880 {lab=QB}
C {devices/lab_pin.sym} 1230 880 0 1 {name=l46 sig_type=std_logic lab=QB}
N 1210 900 1230 900 {lab=VDD}
C {devices/lab_pin.sym} 1230 900 0 1 {name=l47 sig_type=std_logic lab=VDD}
N 1210 920 1230 920 {lab=VSS}
C {devices/lab_pin.sym} 1230 920 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=T4N L=0.28u W=0.7u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=QB}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l49 sig_type=std_logic lab=QB}
N 180 1100 160 1100 {lab=ckb}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l50 sig_type=std_logic lab=ckb}
N 220 1130 220 1150 {lab=sl}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l51 sig_type=std_logic lab=sl}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 1100 0 0 {name=T4P L=0.28u W=1.0u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1130 520 1150 {lab=QB}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l53 sig_type=std_logic lab=QB}
N 480 1100 460 1100 {lab=cki}
C {devices/lab_pin.sym} 460 1100 0 0 {name=l54 sig_type=std_logic lab=cki}
N 520 1070 520 1050 {lab=sl}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l55 sig_type=std_logic lab=sl}
N 520 1100 540 1100 {lab=VDD}
C {devices/lab_pin.sym} 540 1100 0 1 {name=l56 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 1600 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
