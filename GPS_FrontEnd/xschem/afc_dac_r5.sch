v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {8-bit Unit-Resistor R-2R AFC DAC (2R = 2x 1R, weighted MSB drivers)} 100 80 0 0 0.6 0.6 {}
T {Termination 2R (2x unit 1R)} 100 190 0 0 0.4 0.4 {layer=8}
T {bit 0 (driver weight 1x)} 100 390 0 0 0.4 0.4 {layer=8}
T {bit 1 (driver weight 1x)} 100 790 0 0 0.4 0.4 {layer=8}
T {bit 2 (driver weight 1x)} 100 1190 0 0 0.4 0.4 {layer=8}
T {bit 3 (driver weight 1x)} 100 1590 0 0 0.4 0.4 {layer=8}
T {bit 4 (driver weight 1x)} 100 1990 0 0 0.4 0.4 {layer=8}
T {bit 5 (driver weight 1x)} 100 2390 0 0 0.4 0.4 {layer=8}
T {bit 6 (driver weight 2x)} 100 2790 0 0 0.4 0.4 {layer=8}
T {bit 7 (driver weight 4x)} 100 3190 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=D0}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=D1}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=D2}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=D3}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=D4}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=D5}
C {devices/ipin.sym} -100 480 0 0 {name=p6 lab=D6}
C {devices/ipin.sym} -100 510 0 0 {name=p7 lab=D7}
C {devices/opin.sym} -100 540 0 0 {name=p8 lab=OUT}
C {devices/iopin.sym} -100 570 0 0 {name=p9 lab=VDD}
C {devices/iopin.sym} -100 600 0 0 {name=p10 lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 300 0 0 {name=RTA W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 330 200 350 {lab=nt0}
C {devices/lab_pin.sym} 200 350 0 0 {name=l1 sig_type=std_logic lab=nt0}
N 200 270 200 250 {lab=n0}
C {devices/lab_pin.sym} 200 250 0 0 {name=l2 sig_type=std_logic lab=n0}
N 180 300 160 300 {lab=VSS}
C {devices/lab_pin.sym} 160 300 0 0 {name=l3 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 500 300 0 0 {name=RTB W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 500 330 500 350 {lab=VSS}
C {devices/lab_pin.sym} 500 350 0 0 {name=l4 sig_type=std_logic lab=VSS}
N 500 270 500 250 {lab=nt0}
C {devices/lab_pin.sym} 500 250 0 0 {name=l5 sig_type=std_logic lab=nt0}
N 480 300 460 300 {lab=VSS}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 500 0 0 {name=XA0 }
N 90 480 70 480 {lab=D0}
C {devices/lab_pin.sym} 70 480 0 0 {name=l7 sig_type=std_logic lab=D0}
N 310 480 330 480 {lab=db0}
C {devices/lab_pin.sym} 330 480 0 1 {name=l8 sig_type=std_logic lab=db0}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l9 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l10 sig_type=std_logic lab=VSS}
C {inv_dac.sym} 500 500 0 0 {name=XB0 }
N 390 480 370 480 {lab=db0}
C {devices/lab_pin.sym} 370 480 0 0 {name=l11 sig_type=std_logic lab=db0}
N 610 480 630 480 {lab=dr0}
C {devices/lab_pin.sym} 630 480 0 1 {name=l12 sig_type=std_logic lab=dr0}
N 610 500 630 500 {lab=VDD}
C {devices/lab_pin.sym} 630 500 0 1 {name=l13 sig_type=std_logic lab=VDD}
N 610 520 630 520 {lab=VSS}
C {devices/lab_pin.sym} 630 520 0 1 {name=l14 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 500 0 0 {name=R2A_0 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 530 800 550 {lab=m2_0}
C {devices/lab_pin.sym} 800 550 0 0 {name=l15 sig_type=std_logic lab=m2_0}
N 800 470 800 450 {lab=dr0}
C {devices/lab_pin.sym} 800 450 0 0 {name=l16 sig_type=std_logic lab=dr0}
N 780 500 760 500 {lab=VSS}
C {devices/lab_pin.sym} 760 500 0 0 {name=l17 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 500 0 0 {name=R2B_0 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 530 1100 550 {lab=n0}
C {devices/lab_pin.sym} 1100 550 0 0 {name=l18 sig_type=std_logic lab=n0}
N 1100 470 1100 450 {lab=m2_0}
C {devices/lab_pin.sym} 1100 450 0 0 {name=l19 sig_type=std_logic lab=m2_0}
N 1080 500 1060 500 {lab=VSS}
C {devices/lab_pin.sym} 1060 500 0 0 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 700 0 0 {name=R1_0 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 730 200 750 {lab=n1}
C {devices/lab_pin.sym} 200 750 0 0 {name=l21 sig_type=std_logic lab=n1}
N 200 670 200 650 {lab=n0}
C {devices/lab_pin.sym} 200 650 0 0 {name=l22 sig_type=std_logic lab=n0}
N 180 700 160 700 {lab=VSS}
C {devices/lab_pin.sym} 160 700 0 0 {name=l23 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 900 0 0 {name=XA1 }
N 90 880 70 880 {lab=D1}
C {devices/lab_pin.sym} 70 880 0 0 {name=l24 sig_type=std_logic lab=D1}
N 310 880 330 880 {lab=db1}
C {devices/lab_pin.sym} 330 880 0 1 {name=l25 sig_type=std_logic lab=db1}
N 310 900 330 900 {lab=VDD}
C {devices/lab_pin.sym} 330 900 0 1 {name=l26 sig_type=std_logic lab=VDD}
N 310 920 330 920 {lab=VSS}
C {devices/lab_pin.sym} 330 920 0 1 {name=l27 sig_type=std_logic lab=VSS}
C {inv_dac.sym} 500 900 0 0 {name=XB1 }
N 390 880 370 880 {lab=db1}
C {devices/lab_pin.sym} 370 880 0 0 {name=l28 sig_type=std_logic lab=db1}
N 610 880 630 880 {lab=dr1}
C {devices/lab_pin.sym} 630 880 0 1 {name=l29 sig_type=std_logic lab=dr1}
N 610 900 630 900 {lab=VDD}
C {devices/lab_pin.sym} 630 900 0 1 {name=l30 sig_type=std_logic lab=VDD}
N 610 920 630 920 {lab=VSS}
C {devices/lab_pin.sym} 630 920 0 1 {name=l31 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 900 0 0 {name=R2A_1 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 930 800 950 {lab=m2_1}
C {devices/lab_pin.sym} 800 950 0 0 {name=l32 sig_type=std_logic lab=m2_1}
N 800 870 800 850 {lab=dr1}
C {devices/lab_pin.sym} 800 850 0 0 {name=l33 sig_type=std_logic lab=dr1}
N 780 900 760 900 {lab=VSS}
C {devices/lab_pin.sym} 760 900 0 0 {name=l34 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 900 0 0 {name=R2B_1 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 930 1100 950 {lab=n1}
C {devices/lab_pin.sym} 1100 950 0 0 {name=l35 sig_type=std_logic lab=n1}
N 1100 870 1100 850 {lab=m2_1}
C {devices/lab_pin.sym} 1100 850 0 0 {name=l36 sig_type=std_logic lab=m2_1}
N 1080 900 1060 900 {lab=VSS}
C {devices/lab_pin.sym} 1060 900 0 0 {name=l37 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1100 0 0 {name=R1_1 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1130 200 1150 {lab=n2}
C {devices/lab_pin.sym} 200 1150 0 0 {name=l38 sig_type=std_logic lab=n2}
N 200 1070 200 1050 {lab=n1}
C {devices/lab_pin.sym} 200 1050 0 0 {name=l39 sig_type=std_logic lab=n1}
N 180 1100 160 1100 {lab=VSS}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l40 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 1300 0 0 {name=XA2 }
N 90 1280 70 1280 {lab=D2}
C {devices/lab_pin.sym} 70 1280 0 0 {name=l41 sig_type=std_logic lab=D2}
N 310 1280 330 1280 {lab=db2}
C {devices/lab_pin.sym} 330 1280 0 1 {name=l42 sig_type=std_logic lab=db2}
N 310 1300 330 1300 {lab=VDD}
C {devices/lab_pin.sym} 330 1300 0 1 {name=l43 sig_type=std_logic lab=VDD}
N 310 1320 330 1320 {lab=VSS}
C {devices/lab_pin.sym} 330 1320 0 1 {name=l44 sig_type=std_logic lab=VSS}
C {inv_dac.sym} 500 1300 0 0 {name=XB2 }
N 390 1280 370 1280 {lab=db2}
C {devices/lab_pin.sym} 370 1280 0 0 {name=l45 sig_type=std_logic lab=db2}
N 610 1280 630 1280 {lab=dr2}
C {devices/lab_pin.sym} 630 1280 0 1 {name=l46 sig_type=std_logic lab=dr2}
N 610 1300 630 1300 {lab=VDD}
C {devices/lab_pin.sym} 630 1300 0 1 {name=l47 sig_type=std_logic lab=VDD}
N 610 1320 630 1320 {lab=VSS}
C {devices/lab_pin.sym} 630 1320 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 1300 0 0 {name=R2A_2 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 1330 800 1350 {lab=m2_2}
C {devices/lab_pin.sym} 800 1350 0 0 {name=l49 sig_type=std_logic lab=m2_2}
N 800 1270 800 1250 {lab=dr2}
C {devices/lab_pin.sym} 800 1250 0 0 {name=l50 sig_type=std_logic lab=dr2}
N 780 1300 760 1300 {lab=VSS}
C {devices/lab_pin.sym} 760 1300 0 0 {name=l51 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 1300 0 0 {name=R2B_2 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 1330 1100 1350 {lab=n2}
C {devices/lab_pin.sym} 1100 1350 0 0 {name=l52 sig_type=std_logic lab=n2}
N 1100 1270 1100 1250 {lab=m2_2}
C {devices/lab_pin.sym} 1100 1250 0 0 {name=l53 sig_type=std_logic lab=m2_2}
N 1080 1300 1060 1300 {lab=VSS}
C {devices/lab_pin.sym} 1060 1300 0 0 {name=l54 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1500 0 0 {name=R1_2 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1530 200 1550 {lab=n3}
C {devices/lab_pin.sym} 200 1550 0 0 {name=l55 sig_type=std_logic lab=n3}
N 200 1470 200 1450 {lab=n2}
C {devices/lab_pin.sym} 200 1450 0 0 {name=l56 sig_type=std_logic lab=n2}
N 180 1500 160 1500 {lab=VSS}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l57 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 1700 0 0 {name=XA3 }
N 90 1680 70 1680 {lab=D3}
C {devices/lab_pin.sym} 70 1680 0 0 {name=l58 sig_type=std_logic lab=D3}
N 310 1680 330 1680 {lab=db3}
C {devices/lab_pin.sym} 330 1680 0 1 {name=l59 sig_type=std_logic lab=db3}
N 310 1700 330 1700 {lab=VDD}
C {devices/lab_pin.sym} 330 1700 0 1 {name=l60 sig_type=std_logic lab=VDD}
N 310 1720 330 1720 {lab=VSS}
C {devices/lab_pin.sym} 330 1720 0 1 {name=l61 sig_type=std_logic lab=VSS}
C {inv_dac.sym} 500 1700 0 0 {name=XB3 }
N 390 1680 370 1680 {lab=db3}
C {devices/lab_pin.sym} 370 1680 0 0 {name=l62 sig_type=std_logic lab=db3}
N 610 1680 630 1680 {lab=dr3}
C {devices/lab_pin.sym} 630 1680 0 1 {name=l63 sig_type=std_logic lab=dr3}
N 610 1700 630 1700 {lab=VDD}
C {devices/lab_pin.sym} 630 1700 0 1 {name=l64 sig_type=std_logic lab=VDD}
N 610 1720 630 1720 {lab=VSS}
C {devices/lab_pin.sym} 630 1720 0 1 {name=l65 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 1700 0 0 {name=R2A_3 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 1730 800 1750 {lab=m2_3}
C {devices/lab_pin.sym} 800 1750 0 0 {name=l66 sig_type=std_logic lab=m2_3}
N 800 1670 800 1650 {lab=dr3}
C {devices/lab_pin.sym} 800 1650 0 0 {name=l67 sig_type=std_logic lab=dr3}
N 780 1700 760 1700 {lab=VSS}
C {devices/lab_pin.sym} 760 1700 0 0 {name=l68 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 1700 0 0 {name=R2B_3 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 1730 1100 1750 {lab=n3}
C {devices/lab_pin.sym} 1100 1750 0 0 {name=l69 sig_type=std_logic lab=n3}
N 1100 1670 1100 1650 {lab=m2_3}
C {devices/lab_pin.sym} 1100 1650 0 0 {name=l70 sig_type=std_logic lab=m2_3}
N 1080 1700 1060 1700 {lab=VSS}
C {devices/lab_pin.sym} 1060 1700 0 0 {name=l71 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1900 0 0 {name=R1_3 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1930 200 1950 {lab=n4}
C {devices/lab_pin.sym} 200 1950 0 0 {name=l72 sig_type=std_logic lab=n4}
N 200 1870 200 1850 {lab=n3}
C {devices/lab_pin.sym} 200 1850 0 0 {name=l73 sig_type=std_logic lab=n3}
N 180 1900 160 1900 {lab=VSS}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l74 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 2100 0 0 {name=XA4 }
N 90 2080 70 2080 {lab=D4}
C {devices/lab_pin.sym} 70 2080 0 0 {name=l75 sig_type=std_logic lab=D4}
N 310 2080 330 2080 {lab=db4}
C {devices/lab_pin.sym} 330 2080 0 1 {name=l76 sig_type=std_logic lab=db4}
N 310 2100 330 2100 {lab=VDD}
C {devices/lab_pin.sym} 330 2100 0 1 {name=l77 sig_type=std_logic lab=VDD}
N 310 2120 330 2120 {lab=VSS}
C {devices/lab_pin.sym} 330 2120 0 1 {name=l78 sig_type=std_logic lab=VSS}
C {inv_dac.sym} 500 2100 0 0 {name=XB4 }
N 390 2080 370 2080 {lab=db4}
C {devices/lab_pin.sym} 370 2080 0 0 {name=l79 sig_type=std_logic lab=db4}
N 610 2080 630 2080 {lab=dr4}
C {devices/lab_pin.sym} 630 2080 0 1 {name=l80 sig_type=std_logic lab=dr4}
N 610 2100 630 2100 {lab=VDD}
C {devices/lab_pin.sym} 630 2100 0 1 {name=l81 sig_type=std_logic lab=VDD}
N 610 2120 630 2120 {lab=VSS}
C {devices/lab_pin.sym} 630 2120 0 1 {name=l82 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 2100 0 0 {name=R2A_4 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 2130 800 2150 {lab=m2_4}
C {devices/lab_pin.sym} 800 2150 0 0 {name=l83 sig_type=std_logic lab=m2_4}
N 800 2070 800 2050 {lab=dr4}
C {devices/lab_pin.sym} 800 2050 0 0 {name=l84 sig_type=std_logic lab=dr4}
N 780 2100 760 2100 {lab=VSS}
C {devices/lab_pin.sym} 760 2100 0 0 {name=l85 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 2100 0 0 {name=R2B_4 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 2130 1100 2150 {lab=n4}
C {devices/lab_pin.sym} 1100 2150 0 0 {name=l86 sig_type=std_logic lab=n4}
N 1100 2070 1100 2050 {lab=m2_4}
C {devices/lab_pin.sym} 1100 2050 0 0 {name=l87 sig_type=std_logic lab=m2_4}
N 1080 2100 1060 2100 {lab=VSS}
C {devices/lab_pin.sym} 1060 2100 0 0 {name=l88 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 2300 0 0 {name=R1_4 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 2330 200 2350 {lab=n5}
C {devices/lab_pin.sym} 200 2350 0 0 {name=l89 sig_type=std_logic lab=n5}
N 200 2270 200 2250 {lab=n4}
C {devices/lab_pin.sym} 200 2250 0 0 {name=l90 sig_type=std_logic lab=n4}
N 180 2300 160 2300 {lab=VSS}
C {devices/lab_pin.sym} 160 2300 0 0 {name=l91 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 2500 0 0 {name=XA5 }
N 90 2480 70 2480 {lab=D5}
C {devices/lab_pin.sym} 70 2480 0 0 {name=l92 sig_type=std_logic lab=D5}
N 310 2480 330 2480 {lab=db5}
C {devices/lab_pin.sym} 330 2480 0 1 {name=l93 sig_type=std_logic lab=db5}
N 310 2500 330 2500 {lab=VDD}
C {devices/lab_pin.sym} 330 2500 0 1 {name=l94 sig_type=std_logic lab=VDD}
N 310 2520 330 2520 {lab=VSS}
C {devices/lab_pin.sym} 330 2520 0 1 {name=l95 sig_type=std_logic lab=VSS}
C {inv_dac.sym} 500 2500 0 0 {name=XB5 }
N 390 2480 370 2480 {lab=db5}
C {devices/lab_pin.sym} 370 2480 0 0 {name=l96 sig_type=std_logic lab=db5}
N 610 2480 630 2480 {lab=dr5}
C {devices/lab_pin.sym} 630 2480 0 1 {name=l97 sig_type=std_logic lab=dr5}
N 610 2500 630 2500 {lab=VDD}
C {devices/lab_pin.sym} 630 2500 0 1 {name=l98 sig_type=std_logic lab=VDD}
N 610 2520 630 2520 {lab=VSS}
C {devices/lab_pin.sym} 630 2520 0 1 {name=l99 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 2500 0 0 {name=R2A_5 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 2530 800 2550 {lab=m2_5}
C {devices/lab_pin.sym} 800 2550 0 0 {name=l100 sig_type=std_logic lab=m2_5}
N 800 2470 800 2450 {lab=dr5}
C {devices/lab_pin.sym} 800 2450 0 0 {name=l101 sig_type=std_logic lab=dr5}
N 780 2500 760 2500 {lab=VSS}
C {devices/lab_pin.sym} 760 2500 0 0 {name=l102 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 2500 0 0 {name=R2B_5 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 2530 1100 2550 {lab=n5}
C {devices/lab_pin.sym} 1100 2550 0 0 {name=l103 sig_type=std_logic lab=n5}
N 1100 2470 1100 2450 {lab=m2_5}
C {devices/lab_pin.sym} 1100 2450 0 0 {name=l104 sig_type=std_logic lab=m2_5}
N 1080 2500 1060 2500 {lab=VSS}
C {devices/lab_pin.sym} 1060 2500 0 0 {name=l105 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 2700 0 0 {name=R1_5 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 2730 200 2750 {lab=n6}
C {devices/lab_pin.sym} 200 2750 0 0 {name=l106 sig_type=std_logic lab=n6}
N 200 2670 200 2650 {lab=n5}
C {devices/lab_pin.sym} 200 2650 0 0 {name=l107 sig_type=std_logic lab=n5}
N 180 2700 160 2700 {lab=VSS}
C {devices/lab_pin.sym} 160 2700 0 0 {name=l108 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 2900 0 0 {name=XA6 }
N 90 2880 70 2880 {lab=D6}
C {devices/lab_pin.sym} 70 2880 0 0 {name=l109 sig_type=std_logic lab=D6}
N 310 2880 330 2880 {lab=db6}
C {devices/lab_pin.sym} 330 2880 0 1 {name=l110 sig_type=std_logic lab=db6}
N 310 2900 330 2900 {lab=VDD}
C {devices/lab_pin.sym} 330 2900 0 1 {name=l111 sig_type=std_logic lab=VDD}
N 310 2920 330 2920 {lab=VSS}
C {devices/lab_pin.sym} 330 2920 0 1 {name=l112 sig_type=std_logic lab=VSS}
C {inv_dac2.sym} 500 2900 0 0 {name=XB6 }
N 390 2880 370 2880 {lab=db6}
C {devices/lab_pin.sym} 370 2880 0 0 {name=l113 sig_type=std_logic lab=db6}
N 610 2880 630 2880 {lab=dr6}
C {devices/lab_pin.sym} 630 2880 0 1 {name=l114 sig_type=std_logic lab=dr6}
N 610 2900 630 2900 {lab=VDD}
C {devices/lab_pin.sym} 630 2900 0 1 {name=l115 sig_type=std_logic lab=VDD}
N 610 2920 630 2920 {lab=VSS}
C {devices/lab_pin.sym} 630 2920 0 1 {name=l116 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 2900 0 0 {name=R2A_6 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 2930 800 2950 {lab=m2_6}
C {devices/lab_pin.sym} 800 2950 0 0 {name=l117 sig_type=std_logic lab=m2_6}
N 800 2870 800 2850 {lab=dr6}
C {devices/lab_pin.sym} 800 2850 0 0 {name=l118 sig_type=std_logic lab=dr6}
N 780 2900 760 2900 {lab=VSS}
C {devices/lab_pin.sym} 760 2900 0 0 {name=l119 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 2900 0 0 {name=R2B_6 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 2930 1100 2950 {lab=n6}
C {devices/lab_pin.sym} 1100 2950 0 0 {name=l120 sig_type=std_logic lab=n6}
N 1100 2870 1100 2850 {lab=m2_6}
C {devices/lab_pin.sym} 1100 2850 0 0 {name=l121 sig_type=std_logic lab=m2_6}
N 1080 2900 1060 2900 {lab=VSS}
C {devices/lab_pin.sym} 1060 2900 0 0 {name=l122 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 3100 0 0 {name=R1_6 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 3130 200 3150 {lab=OUT}
C {devices/lab_pin.sym} 200 3150 0 0 {name=l123 sig_type=std_logic lab=OUT}
N 200 3070 200 3050 {lab=n6}
C {devices/lab_pin.sym} 200 3050 0 0 {name=l124 sig_type=std_logic lab=n6}
N 180 3100 160 3100 {lab=VSS}
C {devices/lab_pin.sym} 160 3100 0 0 {name=l125 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 3300 0 0 {name=XA7 }
N 90 3280 70 3280 {lab=D7}
C {devices/lab_pin.sym} 70 3280 0 0 {name=l126 sig_type=std_logic lab=D7}
N 310 3280 330 3280 {lab=db7}
C {devices/lab_pin.sym} 330 3280 0 1 {name=l127 sig_type=std_logic lab=db7}
N 310 3300 330 3300 {lab=VDD}
C {devices/lab_pin.sym} 330 3300 0 1 {name=l128 sig_type=std_logic lab=VDD}
N 310 3320 330 3320 {lab=VSS}
C {devices/lab_pin.sym} 330 3320 0 1 {name=l129 sig_type=std_logic lab=VSS}
C {inv_dac4.sym} 500 3300 0 0 {name=XB7 }
N 390 3280 370 3280 {lab=db7}
C {devices/lab_pin.sym} 370 3280 0 0 {name=l130 sig_type=std_logic lab=db7}
N 610 3280 630 3280 {lab=dr7}
C {devices/lab_pin.sym} 630 3280 0 1 {name=l131 sig_type=std_logic lab=dr7}
N 610 3300 630 3300 {lab=VDD}
C {devices/lab_pin.sym} 630 3300 0 1 {name=l132 sig_type=std_logic lab=VDD}
N 610 3320 630 3320 {lab=VSS}
C {devices/lab_pin.sym} 630 3320 0 1 {name=l133 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 3300 0 0 {name=R2A_7 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 3330 800 3350 {lab=m2_7}
C {devices/lab_pin.sym} 800 3350 0 0 {name=l134 sig_type=std_logic lab=m2_7}
N 800 3270 800 3250 {lab=dr7}
C {devices/lab_pin.sym} 800 3250 0 0 {name=l135 sig_type=std_logic lab=dr7}
N 780 3300 760 3300 {lab=VSS}
C {devices/lab_pin.sym} 760 3300 0 0 {name=l136 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 3300 0 0 {name=R2B_7 W=2u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 3330 1100 3350 {lab=OUT}
C {devices/lab_pin.sym} 1100 3350 0 0 {name=l137 sig_type=std_logic lab=OUT}
N 1100 3270 1100 3250 {lab=m2_7}
C {devices/lab_pin.sym} 1100 3250 0 0 {name=l138 sig_type=std_logic lab=m2_7}
N 1080 3300 1060 3300 {lab=VSS}
C {devices/lab_pin.sym} 1060 3300 0 0 {name=l139 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 3800 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
