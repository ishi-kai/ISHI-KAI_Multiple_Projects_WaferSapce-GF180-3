v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {2-bit Sign/Magnitude ADC rev.5 (Preamp StrongARM, NAND SR Latch, <3.63V)} 100 80 0 0 0.6 0.6 {}
T {local 50 uA mirror for comparator preamps + input AC coupling to thm (~1.20 V)} 100 190 0 0 0.4 0.4 {layer=8}
T {Unit-resistor threshold ladder (24 x identical 2u/4u = 2k units -> Vcm=1.18V, +/-157mV diff)} 100 590 0 0 0.4 0.4 {layer=8}
T {3 preamp-isolated StrongARM comparators + MAG logic} 100 1990 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=CLK}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=IREF}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=SIGN}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=MAG}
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
C {symbols/cap_mim_2f0fF.sym} 520 300 0 0 {name=CC1 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 520 270 520 250 {lab=inp_i}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=inp_i}
N 520 330 520 350 {lab=INP}
C {devices/lab_pin.sym} 520 350 0 0 {name=l6 sig_type=std_logic lab=INP}
C {symbols/cap_mim_2f0fF.sym} 840 300 0 0 {name=CC2 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 270 840 250 {lab=inn_i}
C {devices/lab_pin.sym} 840 250 0 0 {name=l7 sig_type=std_logic lab=inn_i}
N 840 330 840 350 {lab=INN}
C {devices/lab_pin.sym} 840 350 0 0 {name=l8 sig_type=std_logic lab=INN}
C {symbols/ppolyf_u_1k.sym} 1160 300 0 0 {name=RB1 W=1u L=100u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 330 1160 350 {lab=thm}
C {devices/lab_pin.sym} 1160 350 0 0 {name=l9 sig_type=std_logic lab=thm}
N 1160 270 1160 250 {lab=inp_i}
C {devices/lab_pin.sym} 1160 250 0 0 {name=l10 sig_type=std_logic lab=inp_i}
N 1140 300 1120 300 {lab=VSS}
C {devices/lab_pin.sym} 1120 300 0 0 {name=l11 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 500 0 0 {name=RB2 W=1u L=100u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 530 200 550 {lab=thm}
C {devices/lab_pin.sym} 200 550 0 0 {name=l12 sig_type=std_logic lab=thm}
N 200 470 200 450 {lab=inn_i}
C {devices/lab_pin.sym} 200 450 0 0 {name=l13 sig_type=std_logic lab=inn_i}
N 180 500 160 500 {lab=VSS}
C {devices/lab_pin.sym} 160 500 0 0 {name=l14 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 700 0 0 {name=RL0_0 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 730 200 750 {lab=rl0_1}
C {devices/lab_pin.sym} 200 750 0 0 {name=l15 sig_type=std_logic lab=rl0_1}
N 200 670 200 650 {lab=VDD}
C {devices/lab_pin.sym} 200 650 0 0 {name=l16 sig_type=std_logic lab=VDD}
N 180 700 160 700 {lab=VSS}
C {devices/lab_pin.sym} 160 700 0 0 {name=l17 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 700 0 0 {name=RL0_1 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 730 520 750 {lab=rl0_2}
C {devices/lab_pin.sym} 520 750 0 0 {name=l18 sig_type=std_logic lab=rl0_2}
N 520 670 520 650 {lab=rl0_1}
C {devices/lab_pin.sym} 520 650 0 0 {name=l19 sig_type=std_logic lab=rl0_1}
N 500 700 480 700 {lab=VSS}
C {devices/lab_pin.sym} 480 700 0 0 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 700 0 0 {name=RL0_2 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 730 840 750 {lab=rl0_3}
C {devices/lab_pin.sym} 840 750 0 0 {name=l21 sig_type=std_logic lab=rl0_3}
N 840 670 840 650 {lab=rl0_2}
C {devices/lab_pin.sym} 840 650 0 0 {name=l22 sig_type=std_logic lab=rl0_2}
N 820 700 800 700 {lab=VSS}
C {devices/lab_pin.sym} 800 700 0 0 {name=l23 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 700 0 0 {name=RL0_3 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 730 1160 750 {lab=rl0_4}
C {devices/lab_pin.sym} 1160 750 0 0 {name=l24 sig_type=std_logic lab=rl0_4}
N 1160 670 1160 650 {lab=rl0_3}
C {devices/lab_pin.sym} 1160 650 0 0 {name=l25 sig_type=std_logic lab=rl0_3}
N 1140 700 1120 700 {lab=VSS}
C {devices/lab_pin.sym} 1120 700 0 0 {name=l26 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 900 0 0 {name=RL0_4 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 930 200 950 {lab=rl0_5}
C {devices/lab_pin.sym} 200 950 0 0 {name=l27 sig_type=std_logic lab=rl0_5}
N 200 870 200 850 {lab=rl0_4}
C {devices/lab_pin.sym} 200 850 0 0 {name=l28 sig_type=std_logic lab=rl0_4}
N 180 900 160 900 {lab=VSS}
C {devices/lab_pin.sym} 160 900 0 0 {name=l29 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 900 0 0 {name=RL0_5 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 930 520 950 {lab=rl0_6}
C {devices/lab_pin.sym} 520 950 0 0 {name=l30 sig_type=std_logic lab=rl0_6}
N 520 870 520 850 {lab=rl0_5}
C {devices/lab_pin.sym} 520 850 0 0 {name=l31 sig_type=std_logic lab=rl0_5}
N 500 900 480 900 {lab=VSS}
C {devices/lab_pin.sym} 480 900 0 0 {name=l32 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 900 0 0 {name=RL0_6 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 930 840 950 {lab=rl0_7}
C {devices/lab_pin.sym} 840 950 0 0 {name=l33 sig_type=std_logic lab=rl0_7}
N 840 870 840 850 {lab=rl0_6}
C {devices/lab_pin.sym} 840 850 0 0 {name=l34 sig_type=std_logic lab=rl0_6}
N 820 900 800 900 {lab=VSS}
C {devices/lab_pin.sym} 800 900 0 0 {name=l35 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 900 0 0 {name=RL0_7 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 930 1160 950 {lab=rl0_8}
C {devices/lab_pin.sym} 1160 950 0 0 {name=l36 sig_type=std_logic lab=rl0_8}
N 1160 870 1160 850 {lab=rl0_7}
C {devices/lab_pin.sym} 1160 850 0 0 {name=l37 sig_type=std_logic lab=rl0_7}
N 1140 900 1120 900 {lab=VSS}
C {devices/lab_pin.sym} 1120 900 0 0 {name=l38 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1100 0 0 {name=RL0_8 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1130 200 1150 {lab=rl0_9}
C {devices/lab_pin.sym} 200 1150 0 0 {name=l39 sig_type=std_logic lab=rl0_9}
N 200 1070 200 1050 {lab=rl0_8}
C {devices/lab_pin.sym} 200 1050 0 0 {name=l40 sig_type=std_logic lab=rl0_8}
N 180 1100 160 1100 {lab=VSS}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l41 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 1100 0 0 {name=RL0_9 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 1130 520 1150 {lab=rl0_10}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l42 sig_type=std_logic lab=rl0_10}
N 520 1070 520 1050 {lab=rl0_9}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l43 sig_type=std_logic lab=rl0_9}
N 500 1100 480 1100 {lab=VSS}
C {devices/lab_pin.sym} 480 1100 0 0 {name=l44 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 1100 0 0 {name=RL0_10 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 1130 840 1150 {lab=rl0_11}
C {devices/lab_pin.sym} 840 1150 0 0 {name=l45 sig_type=std_logic lab=rl0_11}
N 840 1070 840 1050 {lab=rl0_10}
C {devices/lab_pin.sym} 840 1050 0 0 {name=l46 sig_type=std_logic lab=rl0_10}
N 820 1100 800 1100 {lab=VSS}
C {devices/lab_pin.sym} 800 1100 0 0 {name=l47 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 1100 0 0 {name=RL0_11 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 1130 1160 1150 {lab=rl0_12}
C {devices/lab_pin.sym} 1160 1150 0 0 {name=l48 sig_type=std_logic lab=rl0_12}
N 1160 1070 1160 1050 {lab=rl0_11}
C {devices/lab_pin.sym} 1160 1050 0 0 {name=l49 sig_type=std_logic lab=rl0_11}
N 1140 1100 1120 1100 {lab=VSS}
C {devices/lab_pin.sym} 1120 1100 0 0 {name=l50 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1300 0 0 {name=RL0_12 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1330 200 1350 {lab=thp}
C {devices/lab_pin.sym} 200 1350 0 0 {name=l51 sig_type=std_logic lab=thp}
N 200 1270 200 1250 {lab=rl0_12}
C {devices/lab_pin.sym} 200 1250 0 0 {name=l52 sig_type=std_logic lab=rl0_12}
N 180 1300 160 1300 {lab=VSS}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l53 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 1300 0 0 {name=RL1 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=2}
N 520 1330 520 1350 {lab=thm}
C {devices/lab_pin.sym} 520 1350 0 0 {name=l54 sig_type=std_logic lab=thm}
N 520 1270 520 1250 {lab=thp}
C {devices/lab_pin.sym} 520 1250 0 0 {name=l55 sig_type=std_logic lab=thp}
N 500 1300 480 1300 {lab=VSS}
C {devices/lab_pin.sym} 480 1300 0 0 {name=l56 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 1300 0 0 {name=RL2 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=2}
N 840 1330 840 1350 {lab=thn}
C {devices/lab_pin.sym} 840 1350 0 0 {name=l57 sig_type=std_logic lab=thn}
N 840 1270 840 1250 {lab=thm}
C {devices/lab_pin.sym} 840 1250 0 0 {name=l58 sig_type=std_logic lab=thm}
N 820 1300 800 1300 {lab=VSS}
C {devices/lab_pin.sym} 800 1300 0 0 {name=l59 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 1300 0 0 {name=RL3_0 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 1330 1160 1350 {lab=rl3_1}
C {devices/lab_pin.sym} 1160 1350 0 0 {name=l60 sig_type=std_logic lab=rl3_1}
N 1160 1270 1160 1250 {lab=thn}
C {devices/lab_pin.sym} 1160 1250 0 0 {name=l61 sig_type=std_logic lab=thn}
N 1140 1300 1120 1300 {lab=VSS}
C {devices/lab_pin.sym} 1120 1300 0 0 {name=l62 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1500 0 0 {name=RL3_1 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1530 200 1550 {lab=rl3_2}
C {devices/lab_pin.sym} 200 1550 0 0 {name=l63 sig_type=std_logic lab=rl3_2}
N 200 1470 200 1450 {lab=rl3_1}
C {devices/lab_pin.sym} 200 1450 0 0 {name=l64 sig_type=std_logic lab=rl3_1}
N 180 1500 160 1500 {lab=VSS}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l65 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 1500 0 0 {name=RL3_2 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 1530 520 1550 {lab=rl3_3}
C {devices/lab_pin.sym} 520 1550 0 0 {name=l66 sig_type=std_logic lab=rl3_3}
N 520 1470 520 1450 {lab=rl3_2}
C {devices/lab_pin.sym} 520 1450 0 0 {name=l67 sig_type=std_logic lab=rl3_2}
N 500 1500 480 1500 {lab=VSS}
C {devices/lab_pin.sym} 480 1500 0 0 {name=l68 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 1500 0 0 {name=RL3_3 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 1530 840 1550 {lab=rl3_4}
C {devices/lab_pin.sym} 840 1550 0 0 {name=l69 sig_type=std_logic lab=rl3_4}
N 840 1470 840 1450 {lab=rl3_3}
C {devices/lab_pin.sym} 840 1450 0 0 {name=l70 sig_type=std_logic lab=rl3_3}
N 820 1500 800 1500 {lab=VSS}
C {devices/lab_pin.sym} 800 1500 0 0 {name=l71 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 1500 0 0 {name=RL3_4 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 1530 1160 1550 {lab=rl3_5}
C {devices/lab_pin.sym} 1160 1550 0 0 {name=l72 sig_type=std_logic lab=rl3_5}
N 1160 1470 1160 1450 {lab=rl3_4}
C {devices/lab_pin.sym} 1160 1450 0 0 {name=l73 sig_type=std_logic lab=rl3_4}
N 1140 1500 1120 1500 {lab=VSS}
C {devices/lab_pin.sym} 1120 1500 0 0 {name=l74 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1700 0 0 {name=RL3_5 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1730 200 1750 {lab=rl3_6}
C {devices/lab_pin.sym} 200 1750 0 0 {name=l75 sig_type=std_logic lab=rl3_6}
N 200 1670 200 1650 {lab=rl3_5}
C {devices/lab_pin.sym} 200 1650 0 0 {name=l76 sig_type=std_logic lab=rl3_5}
N 180 1700 160 1700 {lab=VSS}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l77 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 1700 0 0 {name=RL3_6 W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 1730 520 1750 {lab=VSS}
C {devices/lab_pin.sym} 520 1750 0 0 {name=l78 sig_type=std_logic lab=VSS}
N 520 1670 520 1650 {lab=rl3_6}
C {devices/lab_pin.sym} 520 1650 0 0 {name=l79 sig_type=std_logic lab=rl3_6}
N 500 1700 480 1700 {lab=VSS}
C {devices/lab_pin.sym} 480 1700 0 0 {name=l80 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 1700 0 0 {name=CT1 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 1670 840 1650 {lab=thp}
C {devices/lab_pin.sym} 840 1650 0 0 {name=l81 sig_type=std_logic lab=thp}
N 840 1730 840 1750 {lab=VSS}
C {devices/lab_pin.sym} 840 1750 0 0 {name=l82 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 1700 0 0 {name=CT2 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 1670 1160 1650 {lab=thm}
C {devices/lab_pin.sym} 1160 1650 0 0 {name=l83 sig_type=std_logic lab=thm}
N 1160 1730 1160 1750 {lab=VSS}
C {devices/lab_pin.sym} 1160 1750 0 0 {name=l84 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 1900 0 0 {name=CT3 W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 1870 200 1850 {lab=thn}
C {devices/lab_pin.sym} 200 1850 0 0 {name=l85 sig_type=std_logic lab=thn}
N 200 1930 200 1950 {lab=VSS}
C {devices/lab_pin.sym} 200 1950 0 0 {name=l86 sig_type=std_logic lab=VSS}
C {sa_comp_r5.sym} 200 2100 0 0 {name=XCS }
N 90 2050 70 2050 {lab=inp_i}
C {devices/lab_pin.sym} 70 2050 0 0 {name=l87 sig_type=std_logic lab=inp_i}
N 90 2070 70 2070 {lab=inn_i}
C {devices/lab_pin.sym} 70 2070 0 0 {name=l88 sig_type=std_logic lab=inn_i}
N 90 2090 70 2090 {lab=thm}
C {devices/lab_pin.sym} 70 2090 0 0 {name=l89 sig_type=std_logic lab=thm}
N 90 2110 70 2110 {lab=thm}
C {devices/lab_pin.sym} 70 2110 0 0 {name=l90 sig_type=std_logic lab=thm}
N 90 2130 70 2130 {lab=CLK}
C {devices/lab_pin.sym} 70 2130 0 0 {name=l91 sig_type=std_logic lab=CLK}
N 90 2150 70 2150 {lab=IREF}
C {devices/lab_pin.sym} 70 2150 0 0 {name=l92 sig_type=std_logic lab=IREF}
N 310 2050 330 2050 {lab=SIGN}
C {devices/lab_pin.sym} 330 2050 0 1 {name=l93 sig_type=std_logic lab=SIGN}
N 310 2070 330 2070 {lab=sb}
C {devices/lab_pin.sym} 330 2070 0 1 {name=l94 sig_type=std_logic lab=sb}
N 310 2090 330 2090 {lab=VDD}
C {devices/lab_pin.sym} 330 2090 0 1 {name=l95 sig_type=std_logic lab=VDD}
N 310 2110 330 2110 {lab=VSS}
C {devices/lab_pin.sym} 330 2110 0 1 {name=l96 sig_type=std_logic lab=VSS}
C {sa_comp_r5.sym} 520 2100 0 0 {name=XCH }
N 410 2050 390 2050 {lab=inp_i}
C {devices/lab_pin.sym} 390 2050 0 0 {name=l97 sig_type=std_logic lab=inp_i}
N 410 2070 390 2070 {lab=inn_i}
C {devices/lab_pin.sym} 390 2070 0 0 {name=l98 sig_type=std_logic lab=inn_i}
N 410 2090 390 2090 {lab=thp}
C {devices/lab_pin.sym} 390 2090 0 0 {name=l99 sig_type=std_logic lab=thp}
N 410 2110 390 2110 {lab=thn}
C {devices/lab_pin.sym} 390 2110 0 0 {name=l100 sig_type=std_logic lab=thn}
N 410 2130 390 2130 {lab=CLK}
C {devices/lab_pin.sym} 390 2130 0 0 {name=l101 sig_type=std_logic lab=CLK}
N 410 2150 390 2150 {lab=IREF}
C {devices/lab_pin.sym} 390 2150 0 0 {name=l102 sig_type=std_logic lab=IREF}
N 630 2050 650 2050 {lab=qh}
C {devices/lab_pin.sym} 650 2050 0 1 {name=l103 sig_type=std_logic lab=qh}
N 630 2070 650 2070 {lab=qhb}
C {devices/lab_pin.sym} 650 2070 0 1 {name=l104 sig_type=std_logic lab=qhb}
N 630 2090 650 2090 {lab=VDD}
C {devices/lab_pin.sym} 650 2090 0 1 {name=l105 sig_type=std_logic lab=VDD}
N 630 2110 650 2110 {lab=VSS}
C {devices/lab_pin.sym} 650 2110 0 1 {name=l106 sig_type=std_logic lab=VSS}
C {sa_comp_r5.sym} 840 2100 0 0 {name=XCL }
N 730 2050 710 2050 {lab=inp_i}
C {devices/lab_pin.sym} 710 2050 0 0 {name=l107 sig_type=std_logic lab=inp_i}
N 730 2070 710 2070 {lab=inn_i}
C {devices/lab_pin.sym} 710 2070 0 0 {name=l108 sig_type=std_logic lab=inn_i}
N 730 2090 710 2090 {lab=thn}
C {devices/lab_pin.sym} 710 2090 0 0 {name=l109 sig_type=std_logic lab=thn}
N 730 2110 710 2110 {lab=thp}
C {devices/lab_pin.sym} 710 2110 0 0 {name=l110 sig_type=std_logic lab=thp}
N 730 2130 710 2130 {lab=CLK}
C {devices/lab_pin.sym} 710 2130 0 0 {name=l111 sig_type=std_logic lab=CLK}
N 730 2150 710 2150 {lab=IREF}
C {devices/lab_pin.sym} 710 2150 0 0 {name=l112 sig_type=std_logic lab=IREF}
N 950 2050 970 2050 {lab=ql}
C {devices/lab_pin.sym} 970 2050 0 1 {name=l113 sig_type=std_logic lab=ql}
N 950 2070 970 2070 {lab=qlb}
C {devices/lab_pin.sym} 970 2070 0 1 {name=l114 sig_type=std_logic lab=qlb}
N 950 2090 970 2090 {lab=VDD}
C {devices/lab_pin.sym} 970 2090 0 1 {name=l115 sig_type=std_logic lab=VDD}
N 950 2110 970 2110 {lab=VSS}
C {devices/lab_pin.sym} 970 2110 0 1 {name=l116 sig_type=std_logic lab=VSS}
C {nand2.sym} 1160 2100 0 0 {name=XM }
N 1050 2080 1030 2080 {lab=qhb}
C {devices/lab_pin.sym} 1030 2080 0 0 {name=l117 sig_type=std_logic lab=qhb}
N 1050 2100 1030 2100 {lab=ql}
C {devices/lab_pin.sym} 1030 2100 0 0 {name=l118 sig_type=std_logic lab=ql}
N 1270 2080 1290 2080 {lab=MAG}
C {devices/lab_pin.sym} 1290 2080 0 1 {name=l119 sig_type=std_logic lab=MAG}
N 1270 2100 1290 2100 {lab=VDD}
C {devices/lab_pin.sym} 1290 2100 0 1 {name=l120 sig_type=std_logic lab=VDD}
N 1270 2120 1290 2120 {lab=VSS}
C {devices/lab_pin.sym} 1290 2120 0 1 {name=l121 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 2640 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
