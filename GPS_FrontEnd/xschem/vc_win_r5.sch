v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Maneatis VBP Window Comparator (HI: VBP<0.29VDD, LO: VBP>0.60VDD, ~50mV hyst)} 100 80 0 0 0.6 0.6 {}
T {Local 50 uA mirror -> nb/pb + VDDV ratiometric threshold ladder with hysteresis} 100 190 0 0 0.4 0.4 {layer=8}
T {HI comparator (PMOS input for ~0.96V low VBP): IN < t_hi -> HI = 1} 100 790 0 0 0.4 0.4 {layer=8}
T {LO comparator (NMOS input for ~1.98V high VBP): IN > t_lo -> LO = 1} 100 1390 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=IN}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IREF}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=HI}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=LO}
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
C {symbols/nfet_03v3.sym} 520 300 0 0 {name=MN_P1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 270 540 250 {lab=pb}
C {devices/lab_pin.sym} 540 250 0 0 {name=l5 sig_type=std_logic lab=pb}
N 500 300 480 300 {lab=IREF}
C {devices/lab_pin.sym} 480 300 0 0 {name=l6 sig_type=std_logic lab=IREF}
N 540 330 540 350 {lab=VSS}
C {devices/lab_pin.sym} 540 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 540 300 560 300 {lab=VSS}
C {devices/lab_pin.sym} 560 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 300 0 0 {name=MP_LOC L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 330 860 350 {lab=pb}
C {devices/lab_pin.sym} 860 350 0 0 {name=l9 sig_type=std_logic lab=pb}
N 820 300 800 300 {lab=pb}
C {devices/lab_pin.sym} 800 300 0 0 {name=l10 sig_type=std_logic lab=pb}
N 860 270 860 250 {lab=VDD}
C {devices/lab_pin.sym} 860 250 0 0 {name=l11 sig_type=std_logic lab=VDD}
N 860 300 880 300 {lab=VDD}
C {devices/lab_pin.sym} 880 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/ppolyf_u_1k.sym} 1160 300 0 0 {name=R1 W=1u L=39u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 330 1160 350 {lab=t_lo}
C {devices/lab_pin.sym} 1160 350 0 0 {name=l13 sig_type=std_logic lab=t_lo}
N 1160 270 1160 250 {lab=VDD}
C {devices/lab_pin.sym} 1160 250 0 0 {name=l14 sig_type=std_logic lab=VDD}
N 1140 300 1120 300 {lab=VSS}
C {devices/lab_pin.sym} 1120 300 0 0 {name=l15 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 500 0 0 {name=R2 W=1u L=30u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 530 200 550 {lab=t_hi}
C {devices/lab_pin.sym} 200 550 0 0 {name=l16 sig_type=std_logic lab=t_hi}
N 200 470 200 450 {lab=t_lo}
C {devices/lab_pin.sym} 200 450 0 0 {name=l17 sig_type=std_logic lab=t_lo}
N 180 500 160 500 {lab=VSS}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 500 0 0 {name=R3 W=1u L=27u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 530 520 550 {lab=ha}
C {devices/lab_pin.sym} 520 550 0 0 {name=l19 sig_type=std_logic lab=ha}
N 520 470 520 450 {lab=t_hi}
C {devices/lab_pin.sym} 520 450 0 0 {name=l20 sig_type=std_logic lab=t_hi}
N 500 500 480 500 {lab=VSS}
C {devices/lab_pin.sym} 480 500 0 0 {name=l21 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 500 0 0 {name=RHA W=1u L=2u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 530 840 550 {lab=hb}
C {devices/lab_pin.sym} 840 550 0 0 {name=l22 sig_type=std_logic lab=hb}
N 840 470 840 450 {lab=ha}
C {devices/lab_pin.sym} 840 450 0 0 {name=l23 sig_type=std_logic lab=ha}
N 820 500 800 500 {lab=VSS}
C {devices/lab_pin.sym} 800 500 0 0 {name=l24 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 500 0 0 {name=RHB W=1u L=2u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 530 1160 550 {lab=VSS}
C {devices/lab_pin.sym} 1160 550 0 0 {name=l25 sig_type=std_logic lab=VSS}
N 1160 470 1160 450 {lab=hb}
C {devices/lab_pin.sym} 1160 450 0 0 {name=l26 sig_type=std_logic lab=hb}
N 1140 500 1120 500 {lab=VSS}
C {devices/lab_pin.sym} 1120 500 0 0 {name=l27 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=MHA L=0.5u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=ha}
C {devices/lab_pin.sym} 220 650 0 0 {name=l28 sig_type=std_logic lab=ha}
N 180 700 160 700 {lab=hib}
C {devices/lab_pin.sym} 160 700 0 0 {name=l29 sig_type=std_logic lab=hib}
N 220 730 220 750 {lab=hb}
C {devices/lab_pin.sym} 220 750 0 0 {name=l30 sig_type=std_logic lab=hb}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l31 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 700 0 0 {name=MHB L=0.5u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 670 540 650 {lab=hb}
C {devices/lab_pin.sym} 540 650 0 0 {name=l32 sig_type=std_logic lab=hb}
N 500 700 480 700 {lab=LO}
C {devices/lab_pin.sym} 480 700 0 0 {name=l33 sig_type=std_logic lab=LO}
N 540 730 540 750 {lab=VSS}
C {devices/lab_pin.sym} 540 750 0 0 {name=l34 sig_type=std_logic lab=VSS}
N 540 700 560 700 {lab=VSS}
C {devices/lab_pin.sym} 560 700 0 1 {name=l35 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 700 0 0 {name=CTH W=15e-6 L=15e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 670 840 650 {lab=t_hi}
C {devices/lab_pin.sym} 840 650 0 0 {name=l36 sig_type=std_logic lab=t_hi}
N 840 730 840 750 {lab=VSS}
C {devices/lab_pin.sym} 840 750 0 0 {name=l37 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 700 0 0 {name=CTL W=15e-6 L=15e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 670 1160 650 {lab=t_lo}
C {devices/lab_pin.sym} 1160 650 0 0 {name=l38 sig_type=std_logic lab=t_lo}
N 1160 730 1160 750 {lab=VSS}
C {devices/lab_pin.sym} 1160 750 0 0 {name=l39 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 900 0 0 {name=MT1 L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 930 220 950 {lab=t1}
C {devices/lab_pin.sym} 220 950 0 0 {name=l40 sig_type=std_logic lab=t1}
N 180 900 160 900 {lab=pb}
C {devices/lab_pin.sym} 160 900 0 0 {name=l41 sig_type=std_logic lab=pb}
N 220 870 220 850 {lab=VDD}
C {devices/lab_pin.sym} 220 850 0 0 {name=l42 sig_type=std_logic lab=VDD}
N 220 900 240 900 {lab=VDD}
C {devices/lab_pin.sym} 240 900 0 1 {name=l43 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 900 0 0 {name=M1A L=1u W=24u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 930 540 950 {lab=x1}
C {devices/lab_pin.sym} 540 950 0 0 {name=l44 sig_type=std_logic lab=x1}
N 500 900 480 900 {lab=IN}
C {devices/lab_pin.sym} 480 900 0 0 {name=l45 sig_type=std_logic lab=IN}
N 540 870 540 850 {lab=t1}
C {devices/lab_pin.sym} 540 850 0 0 {name=l46 sig_type=std_logic lab=t1}
N 540 900 560 900 {lab=VDD}
C {devices/lab_pin.sym} 560 900 0 1 {name=l47 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 900 0 0 {name=M1B L=1u W=24u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 930 860 950 {lab=y1}
C {devices/lab_pin.sym} 860 950 0 0 {name=l48 sig_type=std_logic lab=y1}
N 820 900 800 900 {lab=t_hi}
C {devices/lab_pin.sym} 800 900 0 0 {name=l49 sig_type=std_logic lab=t_hi}
N 860 870 860 850 {lab=t1}
C {devices/lab_pin.sym} 860 850 0 0 {name=l50 sig_type=std_logic lab=t1}
N 860 900 880 900 {lab=VDD}
C {devices/lab_pin.sym} 880 900 0 1 {name=l51 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1160 900 0 0 {name=MN1A L=2u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1180 870 1180 850 {lab=x1}
C {devices/lab_pin.sym} 1180 850 0 0 {name=l52 sig_type=std_logic lab=x1}
N 1140 900 1120 900 {lab=x1}
C {devices/lab_pin.sym} 1120 900 0 0 {name=l53 sig_type=std_logic lab=x1}
N 1180 930 1180 950 {lab=VSS}
C {devices/lab_pin.sym} 1180 950 0 0 {name=l54 sig_type=std_logic lab=VSS}
N 1180 900 1200 900 {lab=VSS}
C {devices/lab_pin.sym} 1200 900 0 1 {name=l55 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=MN1B L=2u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=y1}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l56 sig_type=std_logic lab=y1}
N 180 1100 160 1100 {lab=x1}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l57 sig_type=std_logic lab=x1}
N 220 1130 220 1150 {lab=VSS}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l58 sig_type=std_logic lab=VSS}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l59 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1100 0 0 {name=MN1C L=0.5u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1070 540 1050 {lab=z1}
C {devices/lab_pin.sym} 540 1050 0 0 {name=l60 sig_type=std_logic lab=z1}
N 500 1100 480 1100 {lab=y1}
C {devices/lab_pin.sym} 480 1100 0 0 {name=l61 sig_type=std_logic lab=y1}
N 540 1130 540 1150 {lab=VSS}
C {devices/lab_pin.sym} 540 1150 0 0 {name=l62 sig_type=std_logic lab=VSS}
N 540 1100 560 1100 {lab=VSS}
C {devices/lab_pin.sym} 560 1100 0 1 {name=l63 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 1100 0 0 {name=MP1C L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1130 860 1150 {lab=z1}
C {devices/lab_pin.sym} 860 1150 0 0 {name=l64 sig_type=std_logic lab=z1}
N 820 1100 800 1100 {lab=pb}
C {devices/lab_pin.sym} 800 1100 0 0 {name=l65 sig_type=std_logic lab=pb}
N 860 1070 860 1050 {lab=VDD}
C {devices/lab_pin.sym} 860 1050 0 0 {name=l66 sig_type=std_logic lab=VDD}
N 860 1100 880 1100 {lab=VDD}
C {devices/lab_pin.sym} 880 1100 0 1 {name=l67 sig_type=std_logic lab=VDD}
C {inv_dig.sym} 1160 1100 0 0 {name=XH1 }
N 1050 1080 1030 1080 {lab=z1}
C {devices/lab_pin.sym} 1030 1080 0 0 {name=l68 sig_type=std_logic lab=z1}
N 1270 1080 1290 1080 {lab=hib}
C {devices/lab_pin.sym} 1290 1080 0 1 {name=l69 sig_type=std_logic lab=hib}
N 1270 1100 1290 1100 {lab=VDD}
C {devices/lab_pin.sym} 1290 1100 0 1 {name=l70 sig_type=std_logic lab=VDD}
N 1270 1120 1290 1120 {lab=VSS}
C {devices/lab_pin.sym} 1290 1120 0 1 {name=l71 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 1300 0 0 {name=XH2 }
N 90 1280 70 1280 {lab=hib}
C {devices/lab_pin.sym} 70 1280 0 0 {name=l72 sig_type=std_logic lab=hib}
N 310 1280 330 1280 {lab=HI}
C {devices/lab_pin.sym} 330 1280 0 1 {name=l73 sig_type=std_logic lab=HI}
N 310 1300 330 1300 {lab=VDD}
C {devices/lab_pin.sym} 330 1300 0 1 {name=l74 sig_type=std_logic lab=VDD}
N 310 1320 330 1320 {lab=VSS}
C {devices/lab_pin.sym} 330 1320 0 1 {name=l75 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1500 0 0 {name=MT2 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1470 220 1450 {lab=t2}
C {devices/lab_pin.sym} 220 1450 0 0 {name=l76 sig_type=std_logic lab=t2}
N 180 1500 160 1500 {lab=IREF}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l77 sig_type=std_logic lab=IREF}
N 220 1530 220 1550 {lab=VSS}
C {devices/lab_pin.sym} 220 1550 0 0 {name=l78 sig_type=std_logic lab=VSS}
N 220 1500 240 1500 {lab=VSS}
C {devices/lab_pin.sym} 240 1500 0 1 {name=l79 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1500 0 0 {name=M2A L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1470 540 1450 {lab=x2}
C {devices/lab_pin.sym} 540 1450 0 0 {name=l80 sig_type=std_logic lab=x2}
N 500 1500 480 1500 {lab=t_lo}
C {devices/lab_pin.sym} 480 1500 0 0 {name=l81 sig_type=std_logic lab=t_lo}
N 540 1530 540 1550 {lab=t2}
C {devices/lab_pin.sym} 540 1550 0 0 {name=l82 sig_type=std_logic lab=t2}
N 540 1500 560 1500 {lab=VSS}
C {devices/lab_pin.sym} 560 1500 0 1 {name=l83 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 1500 0 0 {name=M2B L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1470 860 1450 {lab=y2}
C {devices/lab_pin.sym} 860 1450 0 0 {name=l84 sig_type=std_logic lab=y2}
N 820 1500 800 1500 {lab=IN}
C {devices/lab_pin.sym} 800 1500 0 0 {name=l85 sig_type=std_logic lab=IN}
N 860 1530 860 1550 {lab=t2}
C {devices/lab_pin.sym} 860 1550 0 0 {name=l86 sig_type=std_logic lab=t2}
N 860 1500 880 1500 {lab=VSS}
C {devices/lab_pin.sym} 880 1500 0 1 {name=l87 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 1500 0 0 {name=MP2A L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 1530 1180 1550 {lab=x2}
C {devices/lab_pin.sym} 1180 1550 0 0 {name=l88 sig_type=std_logic lab=x2}
N 1140 1500 1120 1500 {lab=x2}
C {devices/lab_pin.sym} 1120 1500 0 0 {name=l89 sig_type=std_logic lab=x2}
N 1180 1470 1180 1450 {lab=VDD}
C {devices/lab_pin.sym} 1180 1450 0 0 {name=l90 sig_type=std_logic lab=VDD}
N 1180 1500 1200 1500 {lab=VDD}
C {devices/lab_pin.sym} 1200 1500 0 1 {name=l91 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1700 0 0 {name=MP2B L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1730 220 1750 {lab=y2}
C {devices/lab_pin.sym} 220 1750 0 0 {name=l92 sig_type=std_logic lab=y2}
N 180 1700 160 1700 {lab=x2}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l93 sig_type=std_logic lab=x2}
N 220 1670 220 1650 {lab=VDD}
C {devices/lab_pin.sym} 220 1650 0 0 {name=l94 sig_type=std_logic lab=VDD}
N 220 1700 240 1700 {lab=VDD}
C {devices/lab_pin.sym} 240 1700 0 1 {name=l95 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 1700 0 0 {name=MP2C L=0.5u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 1730 540 1750 {lab=z2}
C {devices/lab_pin.sym} 540 1750 0 0 {name=l96 sig_type=std_logic lab=z2}
N 500 1700 480 1700 {lab=y2}
C {devices/lab_pin.sym} 480 1700 0 0 {name=l97 sig_type=std_logic lab=y2}
N 540 1670 540 1650 {lab=VDD}
C {devices/lab_pin.sym} 540 1650 0 0 {name=l98 sig_type=std_logic lab=VDD}
N 540 1700 560 1700 {lab=VDD}
C {devices/lab_pin.sym} 560 1700 0 1 {name=l99 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 840 1700 0 0 {name=MN2C L=2u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1670 860 1650 {lab=z2}
C {devices/lab_pin.sym} 860 1650 0 0 {name=l100 sig_type=std_logic lab=z2}
N 820 1700 800 1700 {lab=IREF}
C {devices/lab_pin.sym} 800 1700 0 0 {name=l101 sig_type=std_logic lab=IREF}
N 860 1730 860 1750 {lab=VSS}
C {devices/lab_pin.sym} 860 1750 0 0 {name=l102 sig_type=std_logic lab=VSS}
N 860 1700 880 1700 {lab=VSS}
C {devices/lab_pin.sym} 880 1700 0 1 {name=l103 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1160 1700 0 0 {name=XL1 }
N 1050 1680 1030 1680 {lab=z2}
C {devices/lab_pin.sym} 1030 1680 0 0 {name=l104 sig_type=std_logic lab=z2}
N 1270 1680 1290 1680 {lab=lob}
C {devices/lab_pin.sym} 1290 1680 0 1 {name=l105 sig_type=std_logic lab=lob}
N 1270 1700 1290 1700 {lab=VDD}
C {devices/lab_pin.sym} 1290 1700 0 1 {name=l106 sig_type=std_logic lab=VDD}
N 1270 1720 1290 1720 {lab=VSS}
C {devices/lab_pin.sym} 1290 1720 0 1 {name=l107 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 1900 0 0 {name=XL2 }
N 90 1880 70 1880 {lab=lob}
C {devices/lab_pin.sym} 70 1880 0 0 {name=l108 sig_type=std_logic lab=lob}
N 310 1880 330 1880 {lab=LO}
C {devices/lab_pin.sym} 330 1880 0 1 {name=l109 sig_type=std_logic lab=LO}
N 310 1900 330 1900 {lab=VDD}
C {devices/lab_pin.sym} 330 1900 0 1 {name=l110 sig_type=std_logic lab=VDD}
N 310 1920 330 1920 {lab=VSS}
C {devices/lab_pin.sym} 330 1920 0 1 {name=l111 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 2380 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
