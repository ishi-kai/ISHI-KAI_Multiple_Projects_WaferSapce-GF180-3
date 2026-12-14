v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Differential Limiting Reference Buffer (16.368 MHz, PSRR > 35 dB, VDDV)} 100 80 0 0 0.6 0.6 {}
T {local bias + VCM = VDD/2 + AC coupling (M4 bottom on IN)} 100 190 0 0 0.4 0.4 {layer=8}
T {Differential limiting amplifier (200 uA tail) + AC-coupled self-biased CMOS slicer} 100 590 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=IN}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IREF}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=OUT}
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
C {symbols/ppolyf_u_1k.sym} 500 300 0 0 {name=RVH W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 500 330 500 350 {lab=vcm}
C {devices/lab_pin.sym} 500 350 0 0 {name=l5 sig_type=std_logic lab=vcm}
N 500 270 500 250 {lab=VDD}
C {devices/lab_pin.sym} 500 250 0 0 {name=l6 sig_type=std_logic lab=VDD}
N 480 300 460 300 {lab=VSS}
C {devices/lab_pin.sym} 460 300 0 0 {name=l7 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 300 0 0 {name=RVL W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 330 800 350 {lab=VSS}
C {devices/lab_pin.sym} 800 350 0 0 {name=l8 sig_type=std_logic lab=VSS}
N 800 270 800 250 {lab=vcm}
C {devices/lab_pin.sym} 800 250 0 0 {name=l9 sig_type=std_logic lab=vcm}
N 780 300 760 300 {lab=VSS}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1100 300 0 0 {name=CVCM W=50e-6 L=50e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1100 270 1100 250 {lab=vcm}
C {devices/lab_pin.sym} 1100 250 0 0 {name=l11 sig_type=std_logic lab=vcm}
N 1100 330 1100 350 {lab=VSS}
C {devices/lab_pin.sym} 1100 350 0 0 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 500 0 0 {name=CIN W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 470 200 450 {lab=ip}
C {devices/lab_pin.sym} 200 450 0 0 {name=l13 sig_type=std_logic lab=ip}
N 200 530 200 550 {lab=IN}
C {devices/lab_pin.sym} 200 550 0 0 {name=l14 sig_type=std_logic lab=IN}
C {symbols/ppolyf_u_1k.sym} 500 500 0 0 {name=RIN W=1u L=200u model=ppolyf_u_1k spiceprefix=X m=1}
N 500 530 500 550 {lab=vcm}
C {devices/lab_pin.sym} 500 550 0 0 {name=l15 sig_type=std_logic lab=vcm}
N 500 470 500 450 {lab=ip}
C {devices/lab_pin.sym} 500 450 0 0 {name=l16 sig_type=std_logic lab=ip}
N 480 500 460 500 {lab=VSS}
C {devices/lab_pin.sym} 460 500 0 0 {name=l17 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=MT L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=t}
C {devices/lab_pin.sym} 220 650 0 0 {name=l18 sig_type=std_logic lab=t}
N 180 700 160 700 {lab=IREF}
C {devices/lab_pin.sym} 160 700 0 0 {name=l19 sig_type=std_logic lab=IREF}
N 220 730 220 750 {lab=VSS}
C {devices/lab_pin.sym} 220 750 0 0 {name=l20 sig_type=std_logic lab=VSS}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l21 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 700 0 0 {name=M1 L=0.5u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 670 520 650 {lab=d1}
C {devices/lab_pin.sym} 520 650 0 0 {name=l22 sig_type=std_logic lab=d1}
N 480 700 460 700 {lab=vcm}
C {devices/lab_pin.sym} 460 700 0 0 {name=l23 sig_type=std_logic lab=vcm}
N 520 730 520 750 {lab=t}
C {devices/lab_pin.sym} 520 750 0 0 {name=l24 sig_type=std_logic lab=t}
N 520 700 540 700 {lab=VSS}
C {devices/lab_pin.sym} 540 700 0 1 {name=l25 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 700 0 0 {name=M2 L=0.5u W=16u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 670 820 650 {lab=ao}
C {devices/lab_pin.sym} 820 650 0 0 {name=l26 sig_type=std_logic lab=ao}
N 780 700 760 700 {lab=ip}
C {devices/lab_pin.sym} 760 700 0 0 {name=l27 sig_type=std_logic lab=ip}
N 820 730 820 750 {lab=t}
C {devices/lab_pin.sym} 820 750 0 0 {name=l28 sig_type=std_logic lab=t}
N 820 700 840 700 {lab=VSS}
C {devices/lab_pin.sym} 840 700 0 1 {name=l29 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 700 0 0 {name=MP1 L=0.5u W=24u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 730 1120 750 {lab=d1}
C {devices/lab_pin.sym} 1120 750 0 0 {name=l30 sig_type=std_logic lab=d1}
N 1080 700 1060 700 {lab=d1}
C {devices/lab_pin.sym} 1060 700 0 0 {name=l31 sig_type=std_logic lab=d1}
N 1120 670 1120 650 {lab=VDD}
C {devices/lab_pin.sym} 1120 650 0 0 {name=l32 sig_type=std_logic lab=VDD}
N 1120 700 1140 700 {lab=VDD}
C {devices/lab_pin.sym} 1140 700 0 1 {name=l33 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 900 0 0 {name=MP2 L=0.5u W=24u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 930 220 950 {lab=ao}
C {devices/lab_pin.sym} 220 950 0 0 {name=l34 sig_type=std_logic lab=ao}
N 180 900 160 900 {lab=d1}
C {devices/lab_pin.sym} 160 900 0 0 {name=l35 sig_type=std_logic lab=d1}
N 220 870 220 850 {lab=VDD}
C {devices/lab_pin.sym} 220 850 0 0 {name=l36 sig_type=std_logic lab=VDD}
N 220 900 240 900 {lab=VDD}
C {devices/lab_pin.sym} 240 900 0 1 {name=l37 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 500 900 0 0 {name=CSL W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 500 870 500 850 {lab=ao_ac}
C {devices/lab_pin.sym} 500 850 0 0 {name=l38 sig_type=std_logic lab=ao_ac}
N 500 930 500 950 {lab=ao}
C {devices/lab_pin.sym} 500 950 0 0 {name=l39 sig_type=std_logic lab=ao}
C {symbols/ppolyf_u_1k.sym} 800 900 0 0 {name=RSL W=1u L=200u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 930 800 950 {lab=bo}
C {devices/lab_pin.sym} 800 950 0 0 {name=l40 sig_type=std_logic lab=bo}
N 800 870 800 850 {lab=ao_ac}
C {devices/lab_pin.sym} 800 850 0 0 {name=l41 sig_type=std_logic lab=ao_ac}
N 780 900 760 900 {lab=VSS}
C {devices/lab_pin.sym} 760 900 0 0 {name=l42 sig_type=std_logic lab=VSS}
C {inv_lo1.sym} 1100 900 0 0 {name=XS1 }
N 990 880 970 880 {lab=ao_ac}
C {devices/lab_pin.sym} 970 880 0 0 {name=l43 sig_type=std_logic lab=ao_ac}
N 1210 880 1230 880 {lab=bo}
C {devices/lab_pin.sym} 1230 880 0 1 {name=l44 sig_type=std_logic lab=bo}
N 1210 900 1230 900 {lab=VDD}
C {devices/lab_pin.sym} 1230 900 0 1 {name=l45 sig_type=std_logic lab=VDD}
N 1210 920 1230 920 {lab=VSS}
C {devices/lab_pin.sym} 1230 920 0 1 {name=l46 sig_type=std_logic lab=VSS}
C {inv_lo1.sym} 200 1100 0 0 {name=XS2 }
N 90 1080 70 1080 {lab=bo}
C {devices/lab_pin.sym} 70 1080 0 0 {name=l47 sig_type=std_logic lab=bo}
N 310 1080 330 1080 {lab=OUT}
C {devices/lab_pin.sym} 330 1080 0 1 {name=l48 sig_type=std_logic lab=OUT}
N 310 1100 330 1100 {lab=VDD}
C {devices/lab_pin.sym} 330 1100 0 1 {name=l49 sig_type=std_logic lab=VDD}
N 310 1120 330 1120 {lab=VSS}
C {devices/lab_pin.sym} 330 1120 0 1 {name=l50 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1580 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
