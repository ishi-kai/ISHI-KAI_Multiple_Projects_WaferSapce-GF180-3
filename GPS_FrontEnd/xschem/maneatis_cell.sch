v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Maneatis symmetric-load diff delay cell (fixed Av>2.5 + 2-bit switched MIM cap + DC bias)} 100 80 0 0 0.6 0.6 {}
T {NMOS diff pair + tail current source (high gm_P/C_N ratio for Magic 8.3.709 RC PEX SS > 860 MHz)} 100 190 0 0 0.4 0.4 {layer=8}
T {Fixed symmetric PMOS loads (diode // VBP-controlled)} 100 390 0 0 0.4 0.4 {layer=8}
T {2-bit switched differential unit-MIM cap bank + OFF/ON DC-bias switches (zero floating nodes)} 100 590 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=VBP}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=VBN}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=B0N}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=B1N}
C {devices/ipin.sym} -100 480 0 0 {name=p6 lab=VDC}
C {devices/opin.sym} -100 510 0 0 {name=p7 lab=OUTP}
C {devices/opin.sym} -100 540 0 0 {name=p8 lab=OUTN}
C {devices/iopin.sym} -100 570 0 0 {name=p9 lab=VDD}
C {devices/iopin.sym} -100 600 0 0 {name=p10 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MTAIL L=0.56u W=192u nf=24 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=t}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=t}
N 180 300 160 300 {lab=VBN}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=VBN}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MN1 L=0.28u W=32u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=OUTN}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=OUTN}
N 480 300 460 300 {lab=INP}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=INP}
N 520 330 520 350 {lab=t}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=t}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 300 0 0 {name=MN2 L=0.28u W=32u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 270 820 250 {lab=OUTP}
C {devices/lab_pin.sym} 820 250 0 0 {name=l9 sig_type=std_logic lab=OUTP}
N 780 300 760 300 {lab=INN}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=INN}
N 820 330 820 350 {lab=t}
C {devices/lab_pin.sym} 820 350 0 0 {name=l11 sig_type=std_logic lab=t}
N 820 300 840 300 {lab=VSS}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 500 0 0 {name=MP1D L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 530 220 550 {lab=OUTN}
C {devices/lab_pin.sym} 220 550 0 0 {name=l13 sig_type=std_logic lab=OUTN}
N 180 500 160 500 {lab=OUTN}
C {devices/lab_pin.sym} 160 500 0 0 {name=l14 sig_type=std_logic lab=OUTN}
N 220 470 220 450 {lab=VDD}
C {devices/lab_pin.sym} 220 450 0 0 {name=l15 sig_type=std_logic lab=VDD}
N 220 500 240 500 {lab=VDD}
C {devices/lab_pin.sym} 240 500 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 500 0 0 {name=MP1B L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 530 520 550 {lab=OUTN}
C {devices/lab_pin.sym} 520 550 0 0 {name=l17 sig_type=std_logic lab=OUTN}
N 480 500 460 500 {lab=VBP}
C {devices/lab_pin.sym} 460 500 0 0 {name=l18 sig_type=std_logic lab=VBP}
N 520 470 520 450 {lab=VDD}
C {devices/lab_pin.sym} 520 450 0 0 {name=l19 sig_type=std_logic lab=VDD}
N 520 500 540 500 {lab=VDD}
C {devices/lab_pin.sym} 540 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 500 0 0 {name=MP2D L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 530 820 550 {lab=OUTP}
C {devices/lab_pin.sym} 820 550 0 0 {name=l21 sig_type=std_logic lab=OUTP}
N 780 500 760 500 {lab=OUTP}
C {devices/lab_pin.sym} 760 500 0 0 {name=l22 sig_type=std_logic lab=OUTP}
N 820 470 820 450 {lab=VDD}
C {devices/lab_pin.sym} 820 450 0 0 {name=l23 sig_type=std_logic lab=VDD}
N 820 500 840 500 {lab=VDD}
C {devices/lab_pin.sym} 840 500 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 500 0 0 {name=MP2B L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 530 1120 550 {lab=OUTP}
C {devices/lab_pin.sym} 1120 550 0 0 {name=l25 sig_type=std_logic lab=OUTP}
N 1080 500 1060 500 {lab=VBP}
C {devices/lab_pin.sym} 1060 500 0 0 {name=l26 sig_type=std_logic lab=VBP}
N 1120 470 1120 450 {lab=VDD}
C {devices/lab_pin.sym} 1120 450 0 0 {name=l27 sig_type=std_logic lab=VDD}
N 1120 500 1140 500 {lab=VDD}
C {devices/lab_pin.sym} 1140 500 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 200 700 0 0 {name=CB0A W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 670 200 650 {lab=OUTP}
C {devices/lab_pin.sym} 200 650 0 0 {name=l29 sig_type=std_logic lab=OUTP}
N 200 730 200 750 {lab=c0a}
C {devices/lab_pin.sym} 200 750 0 0 {name=l30 sig_type=std_logic lab=c0a}
C {symbols/nfet_03v3.sym} 500 700 0 0 {name=SWB0 L=0.28u W=12u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 670 520 650 {lab=c0a}
C {devices/lab_pin.sym} 520 650 0 0 {name=l31 sig_type=std_logic lab=c0a}
N 480 700 460 700 {lab=B0N}
C {devices/lab_pin.sym} 460 700 0 0 {name=l32 sig_type=std_logic lab=B0N}
N 520 730 520 750 {lab=c0b}
C {devices/lab_pin.sym} 520 750 0 0 {name=l33 sig_type=std_logic lab=c0b}
N 520 700 540 700 {lab=VSS}
C {devices/lab_pin.sym} 540 700 0 1 {name=l34 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 800 700 0 0 {name=CB0B W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 800 670 800 650 {lab=OUTN}
C {devices/lab_pin.sym} 800 650 0 0 {name=l35 sig_type=std_logic lab=OUTN}
N 800 730 800 750 {lab=c0b}
C {devices/lab_pin.sym} 800 750 0 0 {name=l36 sig_type=std_logic lab=c0b}
C {symbols/pfet_03v3.sym} 1100 700 0 0 {name=MP_DC0A L=2u W=0.5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 730 1120 750 {lab=c0a}
C {devices/lab_pin.sym} 1120 750 0 0 {name=l37 sig_type=std_logic lab=c0a}
N 1080 700 1060 700 {lab=B0N}
C {devices/lab_pin.sym} 1060 700 0 0 {name=l38 sig_type=std_logic lab=B0N}
N 1120 670 1120 650 {lab=VDC}
C {devices/lab_pin.sym} 1120 650 0 0 {name=l39 sig_type=std_logic lab=VDC}
N 1120 700 1140 700 {lab=VDD}
C {devices/lab_pin.sym} 1140 700 0 1 {name=l40 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 900 0 0 {name=MP_DC0B L=2u W=0.5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 930 220 950 {lab=c0b}
C {devices/lab_pin.sym} 220 950 0 0 {name=l41 sig_type=std_logic lab=c0b}
N 180 900 160 900 {lab=B0N}
C {devices/lab_pin.sym} 160 900 0 0 {name=l42 sig_type=std_logic lab=B0N}
N 220 870 220 850 {lab=VDC}
C {devices/lab_pin.sym} 220 850 0 0 {name=l43 sig_type=std_logic lab=VDC}
N 220 900 240 900 {lab=VDD}
C {devices/lab_pin.sym} 240 900 0 1 {name=l44 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 500 900 0 0 {name=MN_DC0A L=1u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 870 520 850 {lab=c0a}
C {devices/lab_pin.sym} 520 850 0 0 {name=l45 sig_type=std_logic lab=c0a}
N 480 900 460 900 {lab=B0N}
C {devices/lab_pin.sym} 460 900 0 0 {name=l46 sig_type=std_logic lab=B0N}
N 520 930 520 950 {lab=VSS}
C {devices/lab_pin.sym} 520 950 0 0 {name=l47 sig_type=std_logic lab=VSS}
N 520 900 540 900 {lab=VSS}
C {devices/lab_pin.sym} 540 900 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 900 0 0 {name=MN_DC0B L=1u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 870 820 850 {lab=c0b}
C {devices/lab_pin.sym} 820 850 0 0 {name=l49 sig_type=std_logic lab=c0b}
N 780 900 760 900 {lab=B0N}
C {devices/lab_pin.sym} 760 900 0 0 {name=l50 sig_type=std_logic lab=B0N}
N 820 930 820 950 {lab=VSS}
C {devices/lab_pin.sym} 820 950 0 0 {name=l51 sig_type=std_logic lab=VSS}
N 820 900 840 900 {lab=VSS}
C {devices/lab_pin.sym} 840 900 0 1 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1100 900 0 0 {name=CB1A W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=2}
N 1100 870 1100 850 {lab=OUTP}
C {devices/lab_pin.sym} 1100 850 0 0 {name=l53 sig_type=std_logic lab=OUTP}
N 1100 930 1100 950 {lab=c1a}
C {devices/lab_pin.sym} 1100 950 0 0 {name=l54 sig_type=std_logic lab=c1a}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=SWB1 L=0.28u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=c1a}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l55 sig_type=std_logic lab=c1a}
N 180 1100 160 1100 {lab=B1N}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l56 sig_type=std_logic lab=B1N}
N 220 1130 220 1150 {lab=c1b}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l57 sig_type=std_logic lab=c1b}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l58 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 500 1100 0 0 {name=CB1B W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=2}
N 500 1070 500 1050 {lab=OUTN}
C {devices/lab_pin.sym} 500 1050 0 0 {name=l59 sig_type=std_logic lab=OUTN}
N 500 1130 500 1150 {lab=c1b}
C {devices/lab_pin.sym} 500 1150 0 0 {name=l60 sig_type=std_logic lab=c1b}
C {symbols/pfet_03v3.sym} 800 1100 0 0 {name=MP_DC1A L=2u W=0.5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 1130 820 1150 {lab=c1a}
C {devices/lab_pin.sym} 820 1150 0 0 {name=l61 sig_type=std_logic lab=c1a}
N 780 1100 760 1100 {lab=B1N}
C {devices/lab_pin.sym} 760 1100 0 0 {name=l62 sig_type=std_logic lab=B1N}
N 820 1070 820 1050 {lab=VDC}
C {devices/lab_pin.sym} 820 1050 0 0 {name=l63 sig_type=std_logic lab=VDC}
N 820 1100 840 1100 {lab=VDD}
C {devices/lab_pin.sym} 840 1100 0 1 {name=l64 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 1100 0 0 {name=MP_DC1B L=2u W=0.5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 1130 1120 1150 {lab=c1b}
C {devices/lab_pin.sym} 1120 1150 0 0 {name=l65 sig_type=std_logic lab=c1b}
N 1080 1100 1060 1100 {lab=B1N}
C {devices/lab_pin.sym} 1060 1100 0 0 {name=l66 sig_type=std_logic lab=B1N}
N 1120 1070 1120 1050 {lab=VDC}
C {devices/lab_pin.sym} 1120 1050 0 0 {name=l67 sig_type=std_logic lab=VDC}
N 1120 1100 1140 1100 {lab=VDD}
C {devices/lab_pin.sym} 1140 1100 0 1 {name=l68 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 1300 0 0 {name=MN_DC1A L=1u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1270 220 1250 {lab=c1a}
C {devices/lab_pin.sym} 220 1250 0 0 {name=l69 sig_type=std_logic lab=c1a}
N 180 1300 160 1300 {lab=B1N}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l70 sig_type=std_logic lab=B1N}
N 220 1330 220 1350 {lab=VSS}
C {devices/lab_pin.sym} 220 1350 0 0 {name=l71 sig_type=std_logic lab=VSS}
N 220 1300 240 1300 {lab=VSS}
C {devices/lab_pin.sym} 240 1300 0 1 {name=l72 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 1300 0 0 {name=MN_DC1B L=1u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 1270 520 1250 {lab=c1b}
C {devices/lab_pin.sym} 520 1250 0 0 {name=l73 sig_type=std_logic lab=c1b}
N 480 1300 460 1300 {lab=B1N}
C {devices/lab_pin.sym} 460 1300 0 0 {name=l74 sig_type=std_logic lab=B1N}
N 520 1330 520 1350 {lab=VSS}
C {devices/lab_pin.sym} 520 1350 0 0 {name=l75 sig_type=std_logic lab=VSS}
N 520 1300 540 1300 {lab=VSS}
C {devices/lab_pin.sym} 540 1300 0 1 {name=l76 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1800 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
