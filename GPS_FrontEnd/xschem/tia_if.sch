v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Virtual-Ground Differential TIA (PMOS-in, Rf=8k//Cf=1.5p, Diode CMFB, VCM=1.15V)} 100 80 0 0 0.6 0.6 {}
T {local bias mirrors from 50 uA IREF} 100 190 0 0 0.4 0.4 {layer=8}
T {Stage 1: PMOS diff pair (1.6 mA tail, >0.8 V headroom at VCM=1.15V, 100% ON at 0V) + NMOS load} 100 390 0 0 0.4 0.4 {layer=8}
T {Stage 2: CS NMOS output stage (0.4 mA/side) + PMOS loads + Miller RC compensation} 100 1190 0 0 0.4 0.4 {layer=8}
T {Stage-2 Diode-Clamped CMFB + Lead Zero: locks OUTP/OUTN CM = VCM (PM > 68 deg all PVT + PEX)} 100 1590 0 0 0.4 0.4 {layer=8}
T {TIA feedback (Rf=8k // Cf=1.5p unit MIM) + RF bypass Cbp=4p at virtual ground} 100 2190 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=IREF}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=VCM}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=OUTP}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=OUTN}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VDD}
C {devices/iopin.sym} -100 510 0 0 {name=p7 lab=VSS}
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
C {symbols/pfet_03v3.sym} 200 500 0 0 {name=MT1 L=1u W=128u nf=8 m=4 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 530 220 550 {lab=t1}
C {devices/lab_pin.sym} 220 550 0 0 {name=l13 sig_type=std_logic lab=t1}
N 180 500 160 500 {lab=pb}
C {devices/lab_pin.sym} 160 500 0 0 {name=l14 sig_type=std_logic lab=pb}
N 220 470 220 450 {lab=VDD}
C {devices/lab_pin.sym} 220 450 0 0 {name=l15 sig_type=std_logic lab=VDD}
N 220 500 240 500 {lab=VDD}
C {devices/lab_pin.sym} 240 500 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 500 0 0 {name=M1P L=0.5u W=320u nf=16 m=2 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 530 540 550 {lab=s1n}
C {devices/lab_pin.sym} 540 550 0 0 {name=l17 sig_type=std_logic lab=s1n}
N 500 500 480 500 {lab=INP}
C {devices/lab_pin.sym} 480 500 0 0 {name=l18 sig_type=std_logic lab=INP}
N 540 470 540 450 {lab=t1}
C {devices/lab_pin.sym} 540 450 0 0 {name=l19 sig_type=std_logic lab=t1}
N 540 500 560 500 {lab=VDD}
C {devices/lab_pin.sym} 560 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 500 0 0 {name=M1N L=0.5u W=320u nf=16 m=2 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 530 860 550 {lab=s1p}
C {devices/lab_pin.sym} 860 550 0 0 {name=l21 sig_type=std_logic lab=s1p}
N 820 500 800 500 {lab=INN}
C {devices/lab_pin.sym} 800 500 0 0 {name=l22 sig_type=std_logic lab=INN}
N 860 470 860 450 {lab=t1}
C {devices/lab_pin.sym} 860 450 0 0 {name=l23 sig_type=std_logic lab=t1}
N 860 500 880 500 {lab=VDD}
C {devices/lab_pin.sym} 880 500 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1160 500 0 0 {name=ML1P L=1u W=128u nf=16 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1180 470 1180 450 {lab=s1n}
C {devices/lab_pin.sym} 1180 450 0 0 {name=l25 sig_type=std_logic lab=s1n}
N 1140 500 1120 500 {lab=vcm1}
C {devices/lab_pin.sym} 1120 500 0 0 {name=l26 sig_type=std_logic lab=vcm1}
N 1180 530 1180 550 {lab=VSS}
C {devices/lab_pin.sym} 1180 550 0 0 {name=l27 sig_type=std_logic lab=VSS}
N 1180 500 1200 500 {lab=VSS}
C {devices/lab_pin.sym} 1200 500 0 1 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=ML1N L=1u W=128u nf=16 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=s1p}
C {devices/lab_pin.sym} 220 650 0 0 {name=l29 sig_type=std_logic lab=s1p}
N 180 700 160 700 {lab=vcm1}
C {devices/lab_pin.sym} 160 700 0 0 {name=l30 sig_type=std_logic lab=vcm1}
N 220 730 220 750 {lab=VSS}
C {devices/lab_pin.sym} 220 750 0 0 {name=l31 sig_type=std_logic lab=VSS}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l32 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 700 0 0 {name=RS1A W=1u L=30u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 730 520 750 {lab=s1cm}
C {devices/lab_pin.sym} 520 750 0 0 {name=l33 sig_type=std_logic lab=s1cm}
N 520 670 520 650 {lab=s1p}
C {devices/lab_pin.sym} 520 650 0 0 {name=l34 sig_type=std_logic lab=s1p}
N 500 700 480 700 {lab=VSS}
C {devices/lab_pin.sym} 480 700 0 0 {name=l35 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 700 0 0 {name=RS1B W=1u L=30u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 730 840 750 {lab=s1cm}
C {devices/lab_pin.sym} 840 750 0 0 {name=l36 sig_type=std_logic lab=s1cm}
N 840 670 840 650 {lab=s1n}
C {devices/lab_pin.sym} 840 650 0 0 {name=l37 sig_type=std_logic lab=s1n}
N 820 700 800 700 {lab=VSS}
C {devices/lab_pin.sym} 800 700 0 0 {name=l38 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 700 0 0 {name=M2R_P L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 730 1180 750 {lab=vcm1_ref}
C {devices/lab_pin.sym} 1180 750 0 0 {name=l39 sig_type=std_logic lab=vcm1_ref}
N 1140 700 1120 700 {lab=pb}
C {devices/lab_pin.sym} 1120 700 0 0 {name=l40 sig_type=std_logic lab=pb}
N 1180 670 1180 650 {lab=VDD}
C {devices/lab_pin.sym} 1180 650 0 0 {name=l41 sig_type=std_logic lab=VDD}
N 1180 700 1200 700 {lab=VDD}
C {devices/lab_pin.sym} 1200 700 0 1 {name=l42 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=M2R_N L=0.35u W=12u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=vcm1_ref}
C {devices/lab_pin.sym} 220 850 0 0 {name=l43 sig_type=std_logic lab=vcm1_ref}
N 180 900 160 900 {lab=vcm1_ref}
C {devices/lab_pin.sym} 160 900 0 0 {name=l44 sig_type=std_logic lab=vcm1_ref}
N 220 930 220 950 {lab=VSS}
C {devices/lab_pin.sym} 220 950 0 0 {name=l45 sig_type=std_logic lab=VSS}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l46 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 900 0 0 {name=MC1T L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 930 540 950 {lab=c1t}
C {devices/lab_pin.sym} 540 950 0 0 {name=l47 sig_type=std_logic lab=c1t}
N 500 900 480 900 {lab=pb}
C {devices/lab_pin.sym} 480 900 0 0 {name=l48 sig_type=std_logic lab=pb}
N 540 870 540 850 {lab=VDD}
C {devices/lab_pin.sym} 540 850 0 0 {name=l49 sig_type=std_logic lab=VDD}
N 540 900 560 900 {lab=VDD}
C {devices/lab_pin.sym} 560 900 0 1 {name=l50 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 900 0 0 {name=MC1A L=1u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 930 860 950 {lab=c1oa}
C {devices/lab_pin.sym} 860 950 0 0 {name=l51 sig_type=std_logic lab=c1oa}
N 820 900 800 900 {lab=s1cm}
C {devices/lab_pin.sym} 800 900 0 0 {name=l52 sig_type=std_logic lab=s1cm}
N 860 870 860 850 {lab=c1t}
C {devices/lab_pin.sym} 860 850 0 0 {name=l53 sig_type=std_logic lab=c1t}
N 860 900 880 900 {lab=VDD}
C {devices/lab_pin.sym} 880 900 0 1 {name=l54 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 900 0 0 {name=MC1B L=1u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 930 1180 950 {lab=vcm1}
C {devices/lab_pin.sym} 1180 950 0 0 {name=l55 sig_type=std_logic lab=vcm1}
N 1140 900 1120 900 {lab=vcm1_ref}
C {devices/lab_pin.sym} 1120 900 0 0 {name=l56 sig_type=std_logic lab=vcm1_ref}
N 1180 870 1180 850 {lab=c1t}
C {devices/lab_pin.sym} 1180 850 0 0 {name=l57 sig_type=std_logic lab=c1t}
N 1180 900 1200 900 {lab=VDD}
C {devices/lab_pin.sym} 1200 900 0 1 {name=l58 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=MNC1A L=1u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=c1oa}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l59 sig_type=std_logic lab=c1oa}
N 180 1100 160 1100 {lab=c1oa}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l60 sig_type=std_logic lab=c1oa}
N 220 1130 220 1150 {lab=VSS}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l61 sig_type=std_logic lab=VSS}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l62 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1100 0 0 {name=MNC1B L=1u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1070 540 1050 {lab=vcm1}
C {devices/lab_pin.sym} 540 1050 0 0 {name=l63 sig_type=std_logic lab=vcm1}
N 500 1100 480 1100 {lab=c1oa}
C {devices/lab_pin.sym} 480 1100 0 0 {name=l64 sig_type=std_logic lab=c1oa}
N 540 1130 540 1150 {lab=VSS}
C {devices/lab_pin.sym} 540 1150 0 0 {name=l65 sig_type=std_logic lab=VSS}
N 540 1100 560 1100 {lab=VSS}
C {devices/lab_pin.sym} 560 1100 0 1 {name=l66 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 1100 0 0 {name=RCM1 W=1u L=8u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 1130 840 1150 {lab=cm1z}
C {devices/lab_pin.sym} 840 1150 0 0 {name=l67 sig_type=std_logic lab=cm1z}
N 840 1070 840 1050 {lab=vcm1}
C {devices/lab_pin.sym} 840 1050 0 0 {name=l68 sig_type=std_logic lab=vcm1}
N 820 1100 800 1100 {lab=VSS}
C {devices/lab_pin.sym} 800 1100 0 0 {name=l69 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 1100 0 0 {name=CC_CM1 W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 1070 1160 1050 {lab=cm1z}
C {devices/lab_pin.sym} 1160 1050 0 0 {name=l70 sig_type=std_logic lab=cm1z}
N 1160 1130 1160 1150 {lab=VSS}
C {devices/lab_pin.sym} 1160 1150 0 0 {name=l71 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1300 0 0 {name=M2P L=0.35u W=48u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1270 220 1250 {lab=OUTP}
C {devices/lab_pin.sym} 220 1250 0 0 {name=l72 sig_type=std_logic lab=OUTP}
N 180 1300 160 1300 {lab=s1n}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l73 sig_type=std_logic lab=s1n}
N 220 1330 220 1350 {lab=VSS}
C {devices/lab_pin.sym} 220 1350 0 0 {name=l74 sig_type=std_logic lab=VSS}
N 220 1300 240 1300 {lab=VSS}
C {devices/lab_pin.sym} 240 1300 0 1 {name=l75 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1300 0 0 {name=M2N L=0.35u W=48u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1270 540 1250 {lab=OUTN}
C {devices/lab_pin.sym} 540 1250 0 0 {name=l76 sig_type=std_logic lab=OUTN}
N 500 1300 480 1300 {lab=s1p}
C {devices/lab_pin.sym} 480 1300 0 0 {name=l77 sig_type=std_logic lab=s1p}
N 540 1330 540 1350 {lab=VSS}
C {devices/lab_pin.sym} 540 1350 0 0 {name=l78 sig_type=std_logic lab=VSS}
N 540 1300 560 1300 {lab=VSS}
C {devices/lab_pin.sym} 560 1300 0 1 {name=l79 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 1300 0 0 {name=MP2P L=1u W=128u nf=16 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1330 860 1350 {lab=OUTP}
C {devices/lab_pin.sym} 860 1350 0 0 {name=l80 sig_type=std_logic lab=OUTP}
N 820 1300 800 1300 {lab=vcm2}
C {devices/lab_pin.sym} 800 1300 0 0 {name=l81 sig_type=std_logic lab=vcm2}
N 860 1270 860 1250 {lab=VDD}
C {devices/lab_pin.sym} 860 1250 0 0 {name=l82 sig_type=std_logic lab=VDD}
N 860 1300 880 1300 {lab=VDD}
C {devices/lab_pin.sym} 880 1300 0 1 {name=l83 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 1300 0 0 {name=MP2N L=1u W=128u nf=16 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 1330 1180 1350 {lab=OUTN}
C {devices/lab_pin.sym} 1180 1350 0 0 {name=l84 sig_type=std_logic lab=OUTN}
N 1140 1300 1120 1300 {lab=vcm2}
C {devices/lab_pin.sym} 1120 1300 0 0 {name=l85 sig_type=std_logic lab=vcm2}
N 1180 1270 1180 1250 {lab=VDD}
C {devices/lab_pin.sym} 1180 1250 0 0 {name=l86 sig_type=std_logic lab=VDD}
N 1180 1300 1200 1300 {lab=VDD}
C {devices/lab_pin.sym} 1200 1300 0 1 {name=l87 sig_type=std_logic lab=VDD}
C {symbols/ppolyf_u_1k.sym} 200 1500 0 0 {name=RZ_P W=4u L=1.6u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1530 200 1550 {lab=mzp}
C {devices/lab_pin.sym} 200 1550 0 0 {name=l88 sig_type=std_logic lab=mzp}
N 200 1470 200 1450 {lab=s1n}
C {devices/lab_pin.sym} 200 1450 0 0 {name=l89 sig_type=std_logic lab=s1n}
N 180 1500 160 1500 {lab=VSS}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l90 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 520 1500 0 0 {name=CC_P W=24e-6 L=24e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 520 1470 520 1450 {lab=OUTP}
C {devices/lab_pin.sym} 520 1450 0 0 {name=l91 sig_type=std_logic lab=OUTP}
N 520 1530 520 1550 {lab=mzp}
C {devices/lab_pin.sym} 520 1550 0 0 {name=l92 sig_type=std_logic lab=mzp}
C {symbols/ppolyf_u_1k.sym} 840 1500 0 0 {name=RZ_N W=4u L=1.6u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 1530 840 1550 {lab=mzn}
C {devices/lab_pin.sym} 840 1550 0 0 {name=l93 sig_type=std_logic lab=mzn}
N 840 1470 840 1450 {lab=s1p}
C {devices/lab_pin.sym} 840 1450 0 0 {name=l94 sig_type=std_logic lab=s1p}
N 820 1500 800 1500 {lab=VSS}
C {devices/lab_pin.sym} 800 1500 0 0 {name=l95 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 1500 0 0 {name=CC_N W=24e-6 L=24e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 1470 1160 1450 {lab=OUTN}
C {devices/lab_pin.sym} 1160 1450 0 0 {name=l96 sig_type=std_logic lab=OUTN}
N 1160 1530 1160 1550 {lab=mzn}
C {devices/lab_pin.sym} 1160 1550 0 0 {name=l97 sig_type=std_logic lab=mzn}
C {symbols/ppolyf_u_1k.sym} 200 1700 0 0 {name=ROCM1 W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1730 200 1750 {lab=ocm}
C {devices/lab_pin.sym} 200 1750 0 0 {name=l98 sig_type=std_logic lab=ocm}
N 200 1670 200 1650 {lab=OUTP}
C {devices/lab_pin.sym} 200 1650 0 0 {name=l99 sig_type=std_logic lab=OUTP}
N 180 1700 160 1700 {lab=VSS}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l100 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 1700 0 0 {name=ROCM2 W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 1730 520 1750 {lab=ocm}
C {devices/lab_pin.sym} 520 1750 0 0 {name=l101 sig_type=std_logic lab=ocm}
N 520 1670 520 1650 {lab=OUTN}
C {devices/lab_pin.sym} 520 1650 0 0 {name=l102 sig_type=std_logic lab=OUTN}
N 500 1700 480 1700 {lab=VSS}
C {devices/lab_pin.sym} 480 1700 0 0 {name=l103 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 1700 0 0 {name=CLEAD1 W=15e-6 L=15e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 1670 840 1650 {lab=OUTP}
C {devices/lab_pin.sym} 840 1650 0 0 {name=l104 sig_type=std_logic lab=OUTP}
N 840 1730 840 1750 {lab=ocm}
C {devices/lab_pin.sym} 840 1750 0 0 {name=l105 sig_type=std_logic lab=ocm}
C {symbols/cap_mim_2f0fF.sym} 1160 1700 0 0 {name=CLEAD2 W=15e-6 L=15e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 1670 1160 1650 {lab=OUTN}
C {devices/lab_pin.sym} 1160 1650 0 0 {name=l106 sig_type=std_logic lab=OUTN}
N 1160 1730 1160 1750 {lab=ocm}
C {devices/lab_pin.sym} 1160 1750 0 0 {name=l107 sig_type=std_logic lab=ocm}
C {symbols/pfet_03v3.sym} 200 1900 0 0 {name=MC2T L=2u W=128u nf=16 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1930 220 1950 {lab=c2t}
C {devices/lab_pin.sym} 220 1950 0 0 {name=l108 sig_type=std_logic lab=c2t}
N 180 1900 160 1900 {lab=pb}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l109 sig_type=std_logic lab=pb}
N 220 1870 220 1850 {lab=VDD}
C {devices/lab_pin.sym} 220 1850 0 0 {name=l110 sig_type=std_logic lab=VDD}
N 220 1900 240 1900 {lab=VDD}
C {devices/lab_pin.sym} 240 1900 0 1 {name=l111 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 1900 0 0 {name=MC2A L=1u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 1930 540 1950 {lab=c2oa}
C {devices/lab_pin.sym} 540 1950 0 0 {name=l112 sig_type=std_logic lab=c2oa}
N 500 1900 480 1900 {lab=ocm}
C {devices/lab_pin.sym} 480 1900 0 0 {name=l113 sig_type=std_logic lab=ocm}
N 540 1870 540 1850 {lab=c2t}
C {devices/lab_pin.sym} 540 1850 0 0 {name=l114 sig_type=std_logic lab=c2t}
N 540 1900 560 1900 {lab=VDD}
C {devices/lab_pin.sym} 560 1900 0 1 {name=l115 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 1900 0 0 {name=MC2B L=1u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1930 860 1950 {lab=VSS}
C {devices/lab_pin.sym} 860 1950 0 0 {name=l116 sig_type=std_logic lab=VSS}
N 820 1900 800 1900 {lab=VCM}
C {devices/lab_pin.sym} 800 1900 0 0 {name=l117 sig_type=std_logic lab=VCM}
N 860 1870 860 1850 {lab=c2t}
C {devices/lab_pin.sym} 860 1850 0 0 {name=l118 sig_type=std_logic lab=c2t}
N 860 1900 880 1900 {lab=VDD}
C {devices/lab_pin.sym} 880 1900 0 1 {name=l119 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1160 1900 0 0 {name=MNC2A L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1180 1870 1180 1850 {lab=c2oa}
C {devices/lab_pin.sym} 1180 1850 0 0 {name=l120 sig_type=std_logic lab=c2oa}
N 1140 1900 1120 1900 {lab=c2oa}
C {devices/lab_pin.sym} 1120 1900 0 0 {name=l121 sig_type=std_logic lab=c2oa}
N 1180 1930 1180 1950 {lab=VSS}
C {devices/lab_pin.sym} 1180 1950 0 0 {name=l122 sig_type=std_logic lab=VSS}
N 1180 1900 1200 1900 {lab=VSS}
C {devices/lab_pin.sym} 1200 1900 0 1 {name=l123 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 2100 0 0 {name=MNC2B L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 2070 220 2050 {lab=vcm2}
C {devices/lab_pin.sym} 220 2050 0 0 {name=l124 sig_type=std_logic lab=vcm2}
N 180 2100 160 2100 {lab=c2oa}
C {devices/lab_pin.sym} 160 2100 0 0 {name=l125 sig_type=std_logic lab=c2oa}
N 220 2130 220 2150 {lab=VSS}
C {devices/lab_pin.sym} 220 2150 0 0 {name=l126 sig_type=std_logic lab=VSS}
N 220 2100 240 2100 {lab=VSS}
C {devices/lab_pin.sym} 240 2100 0 1 {name=l127 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 520 2100 0 0 {name=MPCML L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2130 540 2150 {lab=vcm2}
C {devices/lab_pin.sym} 540 2150 0 0 {name=l128 sig_type=std_logic lab=vcm2}
N 500 2100 480 2100 {lab=vcm2}
C {devices/lab_pin.sym} 480 2100 0 0 {name=l129 sig_type=std_logic lab=vcm2}
N 540 2070 540 2050 {lab=VDD}
C {devices/lab_pin.sym} 540 2050 0 0 {name=l130 sig_type=std_logic lab=VDD}
N 540 2100 560 2100 {lab=VDD}
C {devices/lab_pin.sym} 560 2100 0 1 {name=l131 sig_type=std_logic lab=VDD}
C {symbols/ppolyf_u_1k.sym} 200 2300 0 0 {name=RF_P W=4u L=32u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 2330 200 2350 {lab=OUTN}
C {devices/lab_pin.sym} 200 2350 0 0 {name=l132 sig_type=std_logic lab=OUTN}
N 200 2270 200 2250 {lab=INP}
C {devices/lab_pin.sym} 200 2250 0 0 {name=l133 sig_type=std_logic lab=INP}
N 180 2300 160 2300 {lab=VSS}
C {devices/lab_pin.sym} 160 2300 0 0 {name=l134 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 2300 0 0 {name=RF_N W=4u L=32u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 2330 520 2350 {lab=OUTP}
C {devices/lab_pin.sym} 520 2350 0 0 {name=l135 sig_type=std_logic lab=OUTP}
N 520 2270 520 2250 {lab=INN}
C {devices/lab_pin.sym} 520 2250 0 0 {name=l136 sig_type=std_logic lab=INN}
N 500 2300 480 2300 {lab=VSS}
C {devices/lab_pin.sym} 480 2300 0 0 {name=l137 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 2300 0 0 {name=CF_P W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=27}
N 840 2270 840 2250 {lab=INP}
C {devices/lab_pin.sym} 840 2250 0 0 {name=l138 sig_type=std_logic lab=INP}
N 840 2330 840 2350 {lab=OUTN}
C {devices/lab_pin.sym} 840 2350 0 0 {name=l139 sig_type=std_logic lab=OUTN}
C {symbols/cap_mim_2f0fF.sym} 1160 2300 0 0 {name=CF_N W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=27}
N 1160 2270 1160 2250 {lab=INN}
C {devices/lab_pin.sym} 1160 2250 0 0 {name=l140 sig_type=std_logic lab=INN}
N 1160 2330 1160 2350 {lab=OUTP}
C {devices/lab_pin.sym} 1160 2350 0 0 {name=l141 sig_type=std_logic lab=OUTP}
C {symbols/cap_mim_2f0fF.sym} 200 2500 0 0 {name=CBP_P W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 2470 200 2450 {lab=INP}
C {devices/lab_pin.sym} 200 2450 0 0 {name=l142 sig_type=std_logic lab=INP}
N 200 2530 200 2550 {lab=VSS}
C {devices/lab_pin.sym} 200 2550 0 0 {name=l143 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 520 2500 0 0 {name=CBP_N W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 520 2470 520 2450 {lab=INN}
C {devices/lab_pin.sym} 520 2450 0 0 {name=l144 sig_type=std_logic lab=INN}
N 520 2530 520 2550 {lab=VSS}
C {devices/lab_pin.sym} 520 2550 0 0 {name=l145 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 3000 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
