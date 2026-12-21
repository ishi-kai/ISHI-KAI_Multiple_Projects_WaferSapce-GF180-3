v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Maneatis half-replica bias servo (locks V_low = VBP across PVT)} 100 80 0 0 0.6 0.6 {}
T {local 50 uA bias mirror} 100 190 0 0 0.4 0.4 {layer=8}
T {exact half-replica of maneatis_cell (one side fully ON: gate=VDD)} 100 390 0 0 0.4 0.4 {layer=8}
T {PMOS-input servo OTA (vrep > VBP -> oa falls -> VBN rises -> I_SS rises -> vrep drops)} 100 590 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=VBP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IREF}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=VBN}
C {devices/iopin.sym} -100 390 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=IREF}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=IREF}
N 180 300 160 300 {lab=IREF}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=IREF}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MN_P1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=pb}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=pb}
N 480 300 460 300 {lab=IREF}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=IREF}
N 520 330 520 350 {lab=VSS}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 300 0 0 {name=MP_LOC L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 330 820 350 {lab=pb}
C {devices/lab_pin.sym} 820 350 0 0 {name=l9 sig_type=std_logic lab=pb}
N 780 300 760 300 {lab=pb}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=pb}
N 820 270 820 250 {lab=VDD}
C {devices/lab_pin.sym} 820 250 0 0 {name=l11 sig_type=std_logic lab=VDD}
N 820 300 840 300 {lab=VDD}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=MTAIL L=0.56u W=192u nf=24 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=t}
C {devices/lab_pin.sym} 220 450 0 0 {name=l13 sig_type=std_logic lab=t}
N 180 500 160 500 {lab=VBN}
C {devices/lab_pin.sym} 160 500 0 0 {name=l14 sig_type=std_logic lab=VBN}
N 220 530 220 550 {lab=VSS}
C {devices/lab_pin.sym} 220 550 0 0 {name=l15 sig_type=std_logic lab=VSS}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 500 0 0 {name=MN_ON L=0.28u W=32u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 470 520 450 {lab=vrep}
C {devices/lab_pin.sym} 520 450 0 0 {name=l17 sig_type=std_logic lab=vrep}
N 480 500 460 500 {lab=VDD}
C {devices/lab_pin.sym} 460 500 0 0 {name=l18 sig_type=std_logic lab=VDD}
N 520 530 520 550 {lab=t}
C {devices/lab_pin.sym} 520 550 0 0 {name=l19 sig_type=std_logic lab=t}
N 520 500 540 500 {lab=VSS}
C {devices/lab_pin.sym} 540 500 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 500 0 0 {name=MPD L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 530 820 550 {lab=vrep}
C {devices/lab_pin.sym} 820 550 0 0 {name=l21 sig_type=std_logic lab=vrep}
N 780 500 760 500 {lab=vrep}
C {devices/lab_pin.sym} 760 500 0 0 {name=l22 sig_type=std_logic lab=vrep}
N 820 470 820 450 {lab=VDD}
C {devices/lab_pin.sym} 820 450 0 0 {name=l23 sig_type=std_logic lab=VDD}
N 820 500 840 500 {lab=VDD}
C {devices/lab_pin.sym} 840 500 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 500 0 0 {name=MPB L=0.28u W=14u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 530 1120 550 {lab=vrep}
C {devices/lab_pin.sym} 1120 550 0 0 {name=l25 sig_type=std_logic lab=vrep}
N 1080 500 1060 500 {lab=VBP}
C {devices/lab_pin.sym} 1060 500 0 0 {name=l26 sig_type=std_logic lab=VBP}
N 1120 470 1120 450 {lab=VDD}
C {devices/lab_pin.sym} 1120 450 0 0 {name=l27 sig_type=std_logic lab=VDD}
N 1120 500 1140 500 {lab=VDD}
C {devices/lab_pin.sym} 1140 500 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 700 0 0 {name=MOT L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 730 220 750 {lab=ot}
C {devices/lab_pin.sym} 220 750 0 0 {name=l29 sig_type=std_logic lab=ot}
N 180 700 160 700 {lab=pb}
C {devices/lab_pin.sym} 160 700 0 0 {name=l30 sig_type=std_logic lab=pb}
N 220 670 220 650 {lab=VDD}
C {devices/lab_pin.sym} 220 650 0 0 {name=l31 sig_type=std_logic lab=VDD}
N 220 700 240 700 {lab=VDD}
C {devices/lab_pin.sym} 240 700 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 700 0 0 {name=MO1 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 730 520 750 {lab=oa}
C {devices/lab_pin.sym} 520 750 0 0 {name=l33 sig_type=std_logic lab=oa}
N 480 700 460 700 {lab=vrep}
C {devices/lab_pin.sym} 460 700 0 0 {name=l34 sig_type=std_logic lab=vrep}
N 520 670 520 650 {lab=ot}
C {devices/lab_pin.sym} 520 650 0 0 {name=l35 sig_type=std_logic lab=ot}
N 520 700 540 700 {lab=VDD}
C {devices/lab_pin.sym} 540 700 0 1 {name=l36 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 700 0 0 {name=MO2 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 730 820 750 {lab=VBN}
C {devices/lab_pin.sym} 820 750 0 0 {name=l37 sig_type=std_logic lab=VBN}
N 780 700 760 700 {lab=VBP}
C {devices/lab_pin.sym} 760 700 0 0 {name=l38 sig_type=std_logic lab=VBP}
N 820 670 820 650 {lab=ot}
C {devices/lab_pin.sym} 820 650 0 0 {name=l39 sig_type=std_logic lab=ot}
N 820 700 840 700 {lab=VDD}
C {devices/lab_pin.sym} 840 700 0 1 {name=l40 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1100 700 0 0 {name=MOL1 L=1u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 670 1120 650 {lab=oa}
C {devices/lab_pin.sym} 1120 650 0 0 {name=l41 sig_type=std_logic lab=oa}
N 1080 700 1060 700 {lab=oa}
C {devices/lab_pin.sym} 1060 700 0 0 {name=l42 sig_type=std_logic lab=oa}
N 1120 730 1120 750 {lab=VSS}
C {devices/lab_pin.sym} 1120 750 0 0 {name=l43 sig_type=std_logic lab=VSS}
N 1120 700 1140 700 {lab=VSS}
C {devices/lab_pin.sym} 1140 700 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 900 0 0 {name=MOL2 L=1u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 870 220 850 {lab=VBN}
C {devices/lab_pin.sym} 220 850 0 0 {name=l45 sig_type=std_logic lab=VBN}
N 180 900 160 900 {lab=oa}
C {devices/lab_pin.sym} 160 900 0 0 {name=l46 sig_type=std_logic lab=oa}
N 220 930 220 950 {lab=VSS}
C {devices/lab_pin.sym} 220 950 0 0 {name=l47 sig_type=std_logic lab=VSS}
N 220 900 240 900 {lab=VSS}
C {devices/lab_pin.sym} 240 900 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 900 0 0 {name=MCL1 L=1u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 870 520 850 {lab=VBN}
C {devices/lab_pin.sym} 520 850 0 0 {name=l49 sig_type=std_logic lab=VBN}
N 480 900 460 900 {lab=VBN}
C {devices/lab_pin.sym} 460 900 0 0 {name=l50 sig_type=std_logic lab=VBN}
N 520 930 520 950 {lab=clm}
C {devices/lab_pin.sym} 520 950 0 0 {name=l51 sig_type=std_logic lab=clm}
N 520 900 540 900 {lab=VSS}
C {devices/lab_pin.sym} 540 900 0 1 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 900 0 0 {name=MCL2 L=1u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 870 820 850 {lab=clm}
C {devices/lab_pin.sym} 820 850 0 0 {name=l53 sig_type=std_logic lab=clm}
N 780 900 760 900 {lab=clm}
C {devices/lab_pin.sym} 760 900 0 0 {name=l54 sig_type=std_logic lab=clm}
N 820 930 820 950 {lab=VSS}
C {devices/lab_pin.sym} 820 950 0 0 {name=l55 sig_type=std_logic lab=VSS}
N 820 900 840 900 {lab=VSS}
C {devices/lab_pin.sym} 840 900 0 1 {name=l56 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1100 900 0 0 {name=CC_REP W=15e-6 L=15e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1100 870 1100 850 {lab=VBN}
C {devices/lab_pin.sym} 1100 850 0 0 {name=l57 sig_type=std_logic lab=VBN}
N 1100 930 1100 950 {lab=VSS}
C {devices/lab_pin.sym} 1100 950 0 0 {name=l58 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1400 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
