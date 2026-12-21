v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Noise-cancelling CG-CS balun LNA rev.5 (local IREF mirror, DNW_LNA)} 100 80 0 0 0.6 0.6 {}
T {local 50 uA mirror -> PB_LNA (eliminates IR-drop current shift)} 100 190 0 0 0.4 0.4 {layer=8}
T {CG matching M1 + RS (300 ohm) + R1 (200 ohm)} 100 390 0 0 0.4 0.4 {layer=8}
T {CS noise-cancelling M2 + R2 (32 parallel exact 2u/4.63u unit resistors = 72.3 ohm, rev.5b)} 100 590 0 0 0.4 0.4 {layer=8}
T {replica bias + decoupling + AC coupling out (exact 5u/finger & unit-resistor matching, rev.5b)} 100 790 0 0 0.4 0.4 {layer=8}
T {M2 bias loop: V(d2r) = V(rr)} 100 1190 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=RFIN}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IREF}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=OUTP}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=OUTN}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VDD}
C {devices/iopin.sym} -100 450 0 0 {name=p5 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=IREF}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=IREF}
N 180 300 160 300 {lab=IREF}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=IREF}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 480 300 0 0 {name=MN_P1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 500 270 500 250 {lab=pb}
C {devices/lab_pin.sym} 500 250 0 0 {name=l5 sig_type=std_logic lab=pb}
N 460 300 440 300 {lab=IREF}
C {devices/lab_pin.sym} 440 300 0 0 {name=l6 sig_type=std_logic lab=IREF}
N 500 330 500 350 {lab=VSS}
C {devices/lab_pin.sym} 500 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 500 300 520 300 {lab=VSS}
C {devices/lab_pin.sym} 520 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 760 300 0 0 {name=MP_LOC L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 780 330 780 350 {lab=pb}
C {devices/lab_pin.sym} 780 350 0 0 {name=l9 sig_type=std_logic lab=pb}
N 740 300 720 300 {lab=pb}
C {devices/lab_pin.sym} 720 300 0 0 {name=l10 sig_type=std_logic lab=pb}
N 780 270 780 250 {lab=VDD}
C {devices/lab_pin.sym} 780 250 0 0 {name=l11 sig_type=std_logic lab=VDD}
N 780 300 800 300 {lab=VDD}
C {devices/lab_pin.sym} 800 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=M1 L=0.28u W=40u nf=8 m=3 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=op_i}
C {devices/lab_pin.sym} 220 450 0 0 {name=l13 sig_type=std_logic lab=op_i}
N 180 500 160 500 {lab=vb1}
C {devices/lab_pin.sym} 160 500 0 0 {name=l14 sig_type=std_logic lab=vb1}
N 220 530 220 550 {lab=RFIN}
C {devices/lab_pin.sym} 220 550 0 0 {name=l15 sig_type=std_logic lab=RFIN}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 480 500 0 0 {name=RS W=10u L=3u model=ppolyf_u_1k spiceprefix=X m=1}
N 480 530 480 550 {lab=VSS}
C {devices/lab_pin.sym} 480 550 0 0 {name=l17 sig_type=std_logic lab=VSS}
N 480 470 480 450 {lab=RFIN}
C {devices/lab_pin.sym} 480 450 0 0 {name=l18 sig_type=std_logic lab=RFIN}
N 460 500 440 500 {lab=VSS}
C {devices/lab_pin.sym} 440 500 0 0 {name=l19 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 760 500 0 0 {name=R1 W=10u L=2u model=ppolyf_u_1k spiceprefix=X m=1}
N 760 530 760 550 {lab=op_i}
C {devices/lab_pin.sym} 760 550 0 0 {name=l20 sig_type=std_logic lab=op_i}
N 760 470 760 450 {lab=VDD}
C {devices/lab_pin.sym} 760 450 0 0 {name=l21 sig_type=std_logic lab=VDD}
N 740 500 720 500 {lab=VSS}
C {devices/lab_pin.sym} 720 500 0 0 {name=l22 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 700 0 0 {name=CC2 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 670 200 650 {lab=g2}
C {devices/lab_pin.sym} 200 650 0 0 {name=l23 sig_type=std_logic lab=g2}
N 200 730 200 750 {lab=RFIN}
C {devices/lab_pin.sym} 200 750 0 0 {name=l24 sig_type=std_logic lab=RFIN}
C {symbols/ppolyf_u_1k.sym} 480 700 0 0 {name=RB2 W=1u L=10u model=ppolyf_u_1k spiceprefix=X m=1}
N 480 730 480 750 {lab=vb2}
C {devices/lab_pin.sym} 480 750 0 0 {name=l25 sig_type=std_logic lab=vb2}
N 480 670 480 650 {lab=g2}
C {devices/lab_pin.sym} 480 650 0 0 {name=l26 sig_type=std_logic lab=g2}
N 460 700 440 700 {lab=VSS}
C {devices/lab_pin.sym} 440 700 0 0 {name=l27 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 760 700 0 0 {name=M2 L=0.28u W=40u nf=8 m=8 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 780 670 780 650 {lab=on_i}
C {devices/lab_pin.sym} 780 650 0 0 {name=l28 sig_type=std_logic lab=on_i}
N 740 700 720 700 {lab=g2}
C {devices/lab_pin.sym} 720 700 0 0 {name=l29 sig_type=std_logic lab=g2}
N 780 730 780 750 {lab=VSS}
C {devices/lab_pin.sym} 780 750 0 0 {name=l30 sig_type=std_logic lab=VSS}
N 780 700 800 700 {lab=VSS}
C {devices/lab_pin.sym} 800 700 0 1 {name=l31 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1040 700 0 0 {name=R2 W=2u L=4.63u model=ppolyf_u_1k spiceprefix=X m=32}
N 1040 730 1040 750 {lab=on_i}
C {devices/lab_pin.sym} 1040 750 0 0 {name=l32 sig_type=std_logic lab=on_i}
N 1040 670 1040 650 {lab=VDD}
C {devices/lab_pin.sym} 1040 650 0 0 {name=l33 sig_type=std_logic lab=VDD}
N 1020 700 1000 700 {lab=VSS}
C {devices/lab_pin.sym} 1000 700 0 0 {name=l34 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 900 0 0 {name=MP1 L=2u W=32u nf=4 m=5 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 930 220 950 {lab=vb1}
C {devices/lab_pin.sym} 220 950 0 0 {name=l35 sig_type=std_logic lab=vb1}
N 180 900 160 900 {lab=pb}
C {devices/lab_pin.sym} 160 900 0 0 {name=l36 sig_type=std_logic lab=pb}
N 220 870 220 850 {lab=VDD}
C {devices/lab_pin.sym} 220 850 0 0 {name=l37 sig_type=std_logic lab=VDD}
N 220 900 240 900 {lab=VDD}
C {devices/lab_pin.sym} 240 900 0 1 {name=l38 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 480 900 0 0 {name=M1R L=0.28u W=10u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 500 870 500 850 {lab=vb1}
C {devices/lab_pin.sym} 500 850 0 0 {name=l39 sig_type=std_logic lab=vb1}
N 460 900 440 900 {lab=vb1}
C {devices/lab_pin.sym} 440 900 0 0 {name=l40 sig_type=std_logic lab=vb1}
N 500 930 500 950 {lab=s1r}
C {devices/lab_pin.sym} 500 950 0 0 {name=l41 sig_type=std_logic lab=s1r}
N 500 900 520 900 {lab=VSS}
C {devices/lab_pin.sym} 520 900 0 1 {name=l42 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 760 900 0 0 {name=RSR W=1u L=3.6u model=ppolyf_u_1k spiceprefix=X m=1}
N 760 930 760 950 {lab=VSS}
C {devices/lab_pin.sym} 760 950 0 0 {name=l43 sig_type=std_logic lab=VSS}
N 760 870 760 850 {lab=s1r}
C {devices/lab_pin.sym} 760 850 0 0 {name=l44 sig_type=std_logic lab=s1r}
N 740 900 720 900 {lab=VSS}
C {devices/lab_pin.sym} 720 900 0 0 {name=l45 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1040 900 0 0 {name=M2R L=0.28u W=10u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1060 870 1060 850 {lab=d2r}
C {devices/lab_pin.sym} 1060 850 0 0 {name=l46 sig_type=std_logic lab=d2r}
N 1020 900 1000 900 {lab=vb2}
C {devices/lab_pin.sym} 1000 900 0 0 {name=l47 sig_type=std_logic lab=vb2}
N 1060 930 1060 950 {lab=VSS}
C {devices/lab_pin.sym} 1060 950 0 0 {name=l48 sig_type=std_logic lab=VSS}
N 1060 900 1080 900 {lab=VSS}
C {devices/lab_pin.sym} 1080 900 0 1 {name=l49 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1320 900 0 0 {name=RR W=2u L=4.63u model=ppolyf_u_1k spiceprefix=X m=1}
N 1320 930 1320 950 {lab=d2r}
C {devices/lab_pin.sym} 1320 950 0 0 {name=l50 sig_type=std_logic lab=d2r}
N 1320 870 1320 850 {lab=VDD}
C {devices/lab_pin.sym} 1320 850 0 0 {name=l51 sig_type=std_logic lab=VDD}
N 1300 900 1280 900 {lab=VSS}
C {devices/lab_pin.sym} 1280 900 0 0 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1100 0 0 {name=RF W=2u L=4.63u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1130 200 1150 {lab=rr}
C {devices/lab_pin.sym} 200 1150 0 0 {name=l53 sig_type=std_logic lab=rr}
N 200 1070 200 1050 {lab=VDD}
C {devices/lab_pin.sym} 200 1050 0 0 {name=l54 sig_type=std_logic lab=VDD}
N 180 1100 160 1100 {lab=VSS}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l55 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 480 1100 0 0 {name=MNR L=2u W=128u nf=16 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 500 1070 500 1050 {lab=rr}
C {devices/lab_pin.sym} 500 1050 0 0 {name=l56 sig_type=std_logic lab=rr}
N 460 1100 440 1100 {lab=IREF}
C {devices/lab_pin.sym} 440 1100 0 0 {name=l57 sig_type=std_logic lab=IREF}
N 500 1130 500 1150 {lab=VSS}
C {devices/lab_pin.sym} 500 1150 0 0 {name=l58 sig_type=std_logic lab=VSS}
N 500 1100 520 1100 {lab=VSS}
C {devices/lab_pin.sym} 520 1100 0 1 {name=l59 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1300 0 0 {name=MOT L=2u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1270 220 1250 {lab=ot}
C {devices/lab_pin.sym} 220 1250 0 0 {name=l60 sig_type=std_logic lab=ot}
N 180 1300 160 1300 {lab=IREF}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l61 sig_type=std_logic lab=IREF}
N 220 1330 220 1350 {lab=VSS}
C {devices/lab_pin.sym} 220 1350 0 0 {name=l62 sig_type=std_logic lab=VSS}
N 220 1300 240 1300 {lab=VSS}
C {devices/lab_pin.sym} 240 1300 0 1 {name=l63 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 480 1300 0 0 {name=MOA L=4u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 500 1270 500 1250 {lab=o1}
C {devices/lab_pin.sym} 500 1250 0 0 {name=l64 sig_type=std_logic lab=o1}
N 460 1300 440 1300 {lab=d2r}
C {devices/lab_pin.sym} 440 1300 0 0 {name=l65 sig_type=std_logic lab=d2r}
N 500 1330 500 1350 {lab=ot}
C {devices/lab_pin.sym} 500 1350 0 0 {name=l66 sig_type=std_logic lab=ot}
N 500 1300 520 1300 {lab=VSS}
C {devices/lab_pin.sym} 520 1300 0 1 {name=l67 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 760 1300 0 0 {name=MOB L=4u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 780 1270 780 1250 {lab=o2}
C {devices/lab_pin.sym} 780 1250 0 0 {name=l68 sig_type=std_logic lab=o2}
N 740 1300 720 1300 {lab=rr}
C {devices/lab_pin.sym} 720 1300 0 0 {name=l69 sig_type=std_logic lab=rr}
N 780 1330 780 1350 {lab=ot}
C {devices/lab_pin.sym} 780 1350 0 0 {name=l70 sig_type=std_logic lab=ot}
N 780 1300 800 1300 {lab=VSS}
C {devices/lab_pin.sym} 800 1300 0 1 {name=l71 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1040 1300 0 0 {name=MOP1 L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1060 1330 1060 1350 {lab=o1}
C {devices/lab_pin.sym} 1060 1350 0 0 {name=l72 sig_type=std_logic lab=o1}
N 1020 1300 1000 1300 {lab=o1}
C {devices/lab_pin.sym} 1000 1300 0 0 {name=l73 sig_type=std_logic lab=o1}
N 1060 1270 1060 1250 {lab=VDD}
C {devices/lab_pin.sym} 1060 1250 0 0 {name=l74 sig_type=std_logic lab=VDD}
N 1060 1300 1080 1300 {lab=VDD}
C {devices/lab_pin.sym} 1080 1300 0 1 {name=l75 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1320 1300 0 0 {name=MOP2 L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1340 1330 1340 1350 {lab=o2}
C {devices/lab_pin.sym} 1340 1350 0 0 {name=l76 sig_type=std_logic lab=o2}
N 1300 1300 1280 1300 {lab=o1}
C {devices/lab_pin.sym} 1280 1300 0 0 {name=l77 sig_type=std_logic lab=o1}
N 1340 1270 1340 1250 {lab=VDD}
C {devices/lab_pin.sym} 1340 1250 0 0 {name=l78 sig_type=std_logic lab=VDD}
N 1340 1300 1360 1300 {lab=VDD}
C {devices/lab_pin.sym} 1360 1300 0 1 {name=l79 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 200 1500 0 0 {name=CC W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 1470 200 1450 {lab=o2}
C {devices/lab_pin.sym} 200 1450 0 0 {name=l80 sig_type=std_logic lab=o2}
N 200 1530 200 1550 {lab=VSS}
C {devices/lab_pin.sym} 200 1550 0 0 {name=l81 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 480 1500 0 0 {name=MF L=0.6u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 500 1470 500 1450 {lab=VDD}
C {devices/lab_pin.sym} 500 1450 0 0 {name=l82 sig_type=std_logic lab=VDD}
N 460 1500 440 1500 {lab=o2}
C {devices/lab_pin.sym} 440 1500 0 0 {name=l83 sig_type=std_logic lab=o2}
N 500 1530 500 1550 {lab=vb2}
C {devices/lab_pin.sym} 500 1550 0 0 {name=l84 sig_type=std_logic lab=vb2}
N 500 1500 520 1500 {lab=VSS}
C {devices/lab_pin.sym} 520 1500 0 1 {name=l85 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 760 1500 0 0 {name=MFS L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 780 1470 780 1450 {lab=vb2}
C {devices/lab_pin.sym} 780 1450 0 0 {name=l86 sig_type=std_logic lab=vb2}
N 740 1500 720 1500 {lab=IREF}
C {devices/lab_pin.sym} 720 1500 0 0 {name=l87 sig_type=std_logic lab=IREF}
N 780 1530 780 1550 {lab=VSS}
C {devices/lab_pin.sym} 780 1550 0 0 {name=l88 sig_type=std_logic lab=VSS}
N 780 1500 800 1500 {lab=VSS}
C {devices/lab_pin.sym} 800 1500 0 1 {name=l89 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1040 1500 0 0 {name=CB1 W=50e-6 L=50e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1040 1470 1040 1450 {lab=vb1}
C {devices/lab_pin.sym} 1040 1450 0 0 {name=l90 sig_type=std_logic lab=vb1}
N 1040 1530 1040 1550 {lab=VSS}
C {devices/lab_pin.sym} 1040 1550 0 0 {name=l91 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1320 1500 0 0 {name=CB2 W=50e-6 L=50e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1320 1470 1320 1450 {lab=vb2}
C {devices/lab_pin.sym} 1320 1450 0 0 {name=l92 sig_type=std_logic lab=vb2}
N 1320 1530 1320 1550 {lab=VSS}
C {devices/lab_pin.sym} 1320 1550 0 0 {name=l93 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 1700 0 0 {name=COP W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 1670 200 1650 {lab=OUTP}
C {devices/lab_pin.sym} 200 1650 0 0 {name=l94 sig_type=std_logic lab=OUTP}
N 200 1730 200 1750 {lab=op_i}
C {devices/lab_pin.sym} 200 1750 0 0 {name=l95 sig_type=std_logic lab=op_i}
C {symbols/cap_mim_2f0fF.sym} 480 1700 0 0 {name=CON W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 480 1670 480 1650 {lab=OUTN}
C {devices/lab_pin.sym} 480 1650 0 0 {name=l96 sig_type=std_logic lab=OUTN}
N 480 1730 480 1750 {lab=on_i}
C {devices/lab_pin.sym} 480 1750 0 0 {name=l97 sig_type=std_logic lab=on_i}
C {devices/title.sym} 160 2200 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
