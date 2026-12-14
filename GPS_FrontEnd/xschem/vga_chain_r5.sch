v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {3-Stage All-MOS VGA Chain + Active DCOC Loop (11..42 dB, zero inter-stage caps)} 100 80 0 0 0.6 0.6 {}
T {local NB + PBV (1:8 diode replica) from 50 uA IREF} 100 190 0 0 0.4 0.4 {layer=8}
T {input AC coupling (cbpf -> VGA1, f_hp ~ 300 kHz) + 3 DC-coupled VGA stages} 100 590 0 0 0.4 0.4 {layer=8}
T {Active DCOC feedback (RC LPF ~30 kHz + low-Gm feedback OTA into a1p/a1n)} 100 1190 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=G1A}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=G1B}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=G2A}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=G2B}
C {devices/ipin.sym} -100 480 0 0 {name=p6 lab=G3A}
C {devices/ipin.sym} -100 510 0 0 {name=p7 lab=G3B}
C {devices/ipin.sym} -100 540 0 0 {name=p8 lab=IREF}
C {devices/opin.sym} -100 570 0 0 {name=p9 lab=OUTP}
C {devices/opin.sym} -100 600 0 0 {name=p10 lab=OUTN}
C {devices/iopin.sym} -100 630 0 0 {name=p11 lab=VDD}
C {devices/iopin.sym} -100 660 0 0 {name=p12 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=IREF}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=IREF}
N 180 300 160 300 {lab=IREF}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=IREF}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 580 300 0 0 {name=MTR L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 600 270 600 250 {lab=pbv}
C {devices/lab_pin.sym} 600 250 0 0 {name=l5 sig_type=std_logic lab=pbv}
N 560 300 540 300 {lab=IREF}
C {devices/lab_pin.sym} 540 300 0 0 {name=l6 sig_type=std_logic lab=IREF}
N 600 330 600 350 {lab=VSS}
C {devices/lab_pin.sym} 600 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 600 300 620 300 {lab=VSS}
C {devices/lab_pin.sym} 620 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 960 300 0 0 {name=MPR L=0.56u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 980 330 980 350 {lab=pbv}
C {devices/lab_pin.sym} 980 350 0 0 {name=l9 sig_type=std_logic lab=pbv}
N 940 300 920 300 {lab=pbv}
C {devices/lab_pin.sym} 920 300 0 0 {name=l10 sig_type=std_logic lab=pbv}
N 980 270 980 250 {lab=VDD}
C {devices/lab_pin.sym} 980 250 0 0 {name=l11 sig_type=std_logic lab=VDD}
N 980 300 1000 300 {lab=VDD}
C {devices/lab_pin.sym} 1000 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 200 500 0 0 {name=CPBV W=35e-6 L=35e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 470 200 450 {lab=pbv}
C {devices/lab_pin.sym} 200 450 0 0 {name=l13 sig_type=std_logic lab=pbv}
N 200 530 200 550 {lab=VDD}
C {devices/lab_pin.sym} 200 550 0 0 {name=l14 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 200 700 0 0 {name=CC1 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 670 200 650 {lab=g1p}
C {devices/lab_pin.sym} 200 650 0 0 {name=l15 sig_type=std_logic lab=g1p}
N 200 730 200 750 {lab=INP}
C {devices/lab_pin.sym} 200 750 0 0 {name=l16 sig_type=std_logic lab=INP}
C {symbols/cap_mim_2f0fF.sym} 580 700 0 0 {name=CC2 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 580 670 580 650 {lab=g1n}
C {devices/lab_pin.sym} 580 650 0 0 {name=l17 sig_type=std_logic lab=g1n}
N 580 730 580 750 {lab=INN}
C {devices/lab_pin.sym} 580 750 0 0 {name=l18 sig_type=std_logic lab=INN}
C {symbols/ppolyf_u_1k.sym} 960 700 0 0 {name=RB1 W=1u L=120u model=ppolyf_u_1k spiceprefix=X m=1}
N 960 730 960 750 {lab=pbv}
C {devices/lab_pin.sym} 960 750 0 0 {name=l19 sig_type=std_logic lab=pbv}
N 960 670 960 650 {lab=g1p}
C {devices/lab_pin.sym} 960 650 0 0 {name=l20 sig_type=std_logic lab=g1p}
N 940 700 920 700 {lab=VSS}
C {devices/lab_pin.sym} 920 700 0 0 {name=l21 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 900 0 0 {name=RB2 W=1u L=120u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 930 200 950 {lab=pbv}
C {devices/lab_pin.sym} 200 950 0 0 {name=l22 sig_type=std_logic lab=pbv}
N 200 870 200 850 {lab=g1n}
C {devices/lab_pin.sym} 200 850 0 0 {name=l23 sig_type=std_logic lab=g1n}
N 180 900 160 900 {lab=VSS}
C {devices/lab_pin.sym} 160 900 0 0 {name=l24 sig_type=std_logic lab=VSS}
C {vga_r5.sym} 580 900 0 0 {name=XV1 }
N 470 850 450 850 {lab=g1p}
C {devices/lab_pin.sym} 450 850 0 0 {name=l25 sig_type=std_logic lab=g1p}
N 470 870 450 870 {lab=g1n}
C {devices/lab_pin.sym} 450 870 0 0 {name=l26 sig_type=std_logic lab=g1n}
N 470 890 450 890 {lab=G1A}
C {devices/lab_pin.sym} 450 890 0 0 {name=l27 sig_type=std_logic lab=G1A}
N 470 910 450 910 {lab=G1B}
C {devices/lab_pin.sym} 450 910 0 0 {name=l28 sig_type=std_logic lab=G1B}
N 470 930 450 930 {lab=IREF}
C {devices/lab_pin.sym} 450 930 0 0 {name=l29 sig_type=std_logic lab=IREF}
N 470 950 450 950 {lab=pbv}
C {devices/lab_pin.sym} 450 950 0 0 {name=l30 sig_type=std_logic lab=pbv}
N 690 850 710 850 {lab=a1p}
C {devices/lab_pin.sym} 710 850 0 1 {name=l31 sig_type=std_logic lab=a1p}
N 690 870 710 870 {lab=a1n}
C {devices/lab_pin.sym} 710 870 0 1 {name=l32 sig_type=std_logic lab=a1n}
N 690 890 710 890 {lab=VDD}
C {devices/lab_pin.sym} 710 890 0 1 {name=l33 sig_type=std_logic lab=VDD}
N 690 910 710 910 {lab=VSS}
C {devices/lab_pin.sym} 710 910 0 1 {name=l34 sig_type=std_logic lab=VSS}
C {vga_r5.sym} 960 900 0 0 {name=XV2 }
N 850 850 830 850 {lab=a1p}
C {devices/lab_pin.sym} 830 850 0 0 {name=l35 sig_type=std_logic lab=a1p}
N 850 870 830 870 {lab=a1n}
C {devices/lab_pin.sym} 830 870 0 0 {name=l36 sig_type=std_logic lab=a1n}
N 850 890 830 890 {lab=G2A}
C {devices/lab_pin.sym} 830 890 0 0 {name=l37 sig_type=std_logic lab=G2A}
N 850 910 830 910 {lab=G2B}
C {devices/lab_pin.sym} 830 910 0 0 {name=l38 sig_type=std_logic lab=G2B}
N 850 930 830 930 {lab=IREF}
C {devices/lab_pin.sym} 830 930 0 0 {name=l39 sig_type=std_logic lab=IREF}
N 850 950 830 950 {lab=pbv}
C {devices/lab_pin.sym} 830 950 0 0 {name=l40 sig_type=std_logic lab=pbv}
N 1070 850 1090 850 {lab=a2p}
C {devices/lab_pin.sym} 1090 850 0 1 {name=l41 sig_type=std_logic lab=a2p}
N 1070 870 1090 870 {lab=a2n}
C {devices/lab_pin.sym} 1090 870 0 1 {name=l42 sig_type=std_logic lab=a2n}
N 1070 890 1090 890 {lab=VDD}
C {devices/lab_pin.sym} 1090 890 0 1 {name=l43 sig_type=std_logic lab=VDD}
N 1070 910 1090 910 {lab=VSS}
C {devices/lab_pin.sym} 1090 910 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {vga_r5.sym} 200 1100 0 0 {name=XV3 }
N 90 1050 70 1050 {lab=a2p}
C {devices/lab_pin.sym} 70 1050 0 0 {name=l45 sig_type=std_logic lab=a2p}
N 90 1070 70 1070 {lab=a2n}
C {devices/lab_pin.sym} 70 1070 0 0 {name=l46 sig_type=std_logic lab=a2n}
N 90 1090 70 1090 {lab=G3A}
C {devices/lab_pin.sym} 70 1090 0 0 {name=l47 sig_type=std_logic lab=G3A}
N 90 1110 70 1110 {lab=G3B}
C {devices/lab_pin.sym} 70 1110 0 0 {name=l48 sig_type=std_logic lab=G3B}
N 90 1130 70 1130 {lab=IREF}
C {devices/lab_pin.sym} 70 1130 0 0 {name=l49 sig_type=std_logic lab=IREF}
N 90 1150 70 1150 {lab=pbv}
C {devices/lab_pin.sym} 70 1150 0 0 {name=l50 sig_type=std_logic lab=pbv}
N 310 1050 330 1050 {lab=OUTP}
C {devices/lab_pin.sym} 330 1050 0 1 {name=l51 sig_type=std_logic lab=OUTP}
N 310 1070 330 1070 {lab=OUTN}
C {devices/lab_pin.sym} 330 1070 0 1 {name=l52 sig_type=std_logic lab=OUTN}
N 310 1090 330 1090 {lab=VDD}
C {devices/lab_pin.sym} 330 1090 0 1 {name=l53 sig_type=std_logic lab=VDD}
N 310 1110 330 1110 {lab=VSS}
C {devices/lab_pin.sym} 330 1110 0 1 {name=l54 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1300 0 0 {name=RDC1 W=1u L=200u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1330 200 1350 {lab=dcp}
C {devices/lab_pin.sym} 200 1350 0 0 {name=l55 sig_type=std_logic lab=dcp}
N 200 1270 200 1250 {lab=OUTP}
C {devices/lab_pin.sym} 200 1250 0 0 {name=l56 sig_type=std_logic lab=OUTP}
N 180 1300 160 1300 {lab=VSS}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l57 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 580 1300 0 0 {name=RDC2 W=1u L=200u model=ppolyf_u_1k spiceprefix=X m=1}
N 580 1330 580 1350 {lab=dcn}
C {devices/lab_pin.sym} 580 1350 0 0 {name=l58 sig_type=std_logic lab=dcn}
N 580 1270 580 1250 {lab=OUTN}
C {devices/lab_pin.sym} 580 1250 0 0 {name=l59 sig_type=std_logic lab=OUTN}
N 560 1300 540 1300 {lab=VSS}
C {devices/lab_pin.sym} 540 1300 0 0 {name=l60 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 960 1300 0 0 {name=CDC1 W=50e-6 L=50e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 960 1270 960 1250 {lab=dcp}
C {devices/lab_pin.sym} 960 1250 0 0 {name=l61 sig_type=std_logic lab=dcp}
N 960 1330 960 1350 {lab=dcn}
C {devices/lab_pin.sym} 960 1350 0 0 {name=l62 sig_type=std_logic lab=dcn}
C {symbols/cap_mim_2f0fF.sym} 200 1500 0 0 {name=CDC2 W=50e-6 L=50e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 1470 200 1450 {lab=dcn}
C {devices/lab_pin.sym} 200 1450 0 0 {name=l63 sig_type=std_logic lab=dcn}
N 200 1530 200 1550 {lab=dcp}
C {devices/lab_pin.sym} 200 1550 0 0 {name=l64 sig_type=std_logic lab=dcp}
C {symbols/nfet_03v3.sym} 580 1500 0 0 {name=MDC_T L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 600 1470 600 1450 {lab=dct}
C {devices/lab_pin.sym} 600 1450 0 0 {name=l65 sig_type=std_logic lab=dct}
N 560 1500 540 1500 {lab=IREF}
C {devices/lab_pin.sym} 540 1500 0 0 {name=l66 sig_type=std_logic lab=IREF}
N 600 1530 600 1550 {lab=VSS}
C {devices/lab_pin.sym} 600 1550 0 0 {name=l67 sig_type=std_logic lab=VSS}
N 600 1500 620 1500 {lab=VSS}
C {devices/lab_pin.sym} 620 1500 0 1 {name=l68 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 960 1500 0 0 {name=MDC1 L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 980 1470 980 1450 {lab=a1p}
C {devices/lab_pin.sym} 980 1450 0 0 {name=l69 sig_type=std_logic lab=a1p}
N 940 1500 920 1500 {lab=dcp}
C {devices/lab_pin.sym} 920 1500 0 0 {name=l70 sig_type=std_logic lab=dcp}
N 980 1530 980 1550 {lab=dct}
C {devices/lab_pin.sym} 980 1550 0 0 {name=l71 sig_type=std_logic lab=dct}
N 980 1500 1000 1500 {lab=VSS}
C {devices/lab_pin.sym} 1000 1500 0 1 {name=l72 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1700 0 0 {name=MDC2 L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1670 220 1650 {lab=a1n}
C {devices/lab_pin.sym} 220 1650 0 0 {name=l73 sig_type=std_logic lab=a1n}
N 180 1700 160 1700 {lab=dcn}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l74 sig_type=std_logic lab=dcn}
N 220 1730 220 1750 {lab=dct}
C {devices/lab_pin.sym} 220 1750 0 0 {name=l75 sig_type=std_logic lab=dct}
N 220 1700 240 1700 {lab=VSS}
C {devices/lab_pin.sym} 240 1700 0 1 {name=l76 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 2200 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
