v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {GNSS AFE rev.5 Analog Macro (Passive Mixer+TIA, Complex BPF, Maneatis VCO, BGR, DNWELL)} 100 80 0 0 0.6 0.6 {}
T {CDM protection on all 17 VDDA-domain digital control inputs (B0/B1 clamped inside VCO)} 100 190 0 0 0.4 0.4 {layer=8}
T {BGR + 8-channel 50 uA current distribution} 100 4350 0 0 0.4 0.4 {layer=8}
T {VCO (Maneatis 4-stage) + Diff refbuf + R2R vmon_buf + VBP vc_win (VDDV domain) + PLL Core} 100 5910 0 0 0.4 0.4 {layer=8}
T {RF Front-End: NC-LNA -> Complementary RF Gm -> 25% Passive Sub-Harmonic Mixer -> I/Q TIA} 100 7210 0 0 0.4 0.4 {layer=8}
T {Complex IF: SC Master Auto-Tuner + 4th-Order Complex Polyphase BPF + I/Q VGA+DCOC} 100 7730 0 0 0.4 0.4 {layer=8}
T {2-bit Preamp-StrongARM ADCs + CLKOUT + Unit R-2R AFC DAC + VDDA Decap} 100 8250 0 0 0.4 0.4 {layer=8}
T {test ports (2026-11-30)} 100 8770 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=RFIN}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=REFIN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=IG1A}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=IG1B}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=IG2A}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=IG2B}
C {devices/ipin.sym} -100 480 0 0 {name=p6 lab=IG3A}
C {devices/ipin.sym} -100 510 0 0 {name=p7 lab=IG3B}
C {devices/ipin.sym} -100 540 0 0 {name=p8 lab=B0}
C {devices/ipin.sym} -100 570 0 0 {name=p9 lab=B1}
C {devices/ipin.sym} -100 600 0 0 {name=p10 lab=AFC0}
C {devices/ipin.sym} -100 630 0 0 {name=p11 lab=AFC1}
C {devices/ipin.sym} -100 660 0 0 {name=p12 lab=AFC2}
C {devices/ipin.sym} -100 690 0 0 {name=p13 lab=AFC3}
C {devices/ipin.sym} -100 720 0 0 {name=p14 lab=AFC4}
C {devices/ipin.sym} -100 750 0 0 {name=p15 lab=AFC5}
C {devices/ipin.sym} -100 780 0 0 {name=p16 lab=AFC6}
C {devices/ipin.sym} -100 810 0 0 {name=p17 lab=AFC7}
C {devices/ipin.sym} -100 840 0 0 {name=p18 lab=ICP2}
C {devices/ipin.sym} -100 870 0 0 {name=p19 lab=BWK}
C {devices/ipin.sym} -100 900 0 0 {name=p20 lab=BWN}
C {devices/ipin.sym} -100 930 0 0 {name=p21 lab=TA0}
C {devices/ipin.sym} -100 960 0 0 {name=p22 lab=TA1}
C {devices/ipin.sym} -100 990 0 0 {name=p23 lab=TA2}
C {devices/ipin.sym} -100 1020 0 0 {name=p24 lab=AM0}
C {devices/ipin.sym} -100 1050 0 0 {name=p25 lab=AM1}
C {devices/ipin.sym} -100 1080 0 0 {name=p26 lab=AM2}
C {devices/ipin.sym} -100 1110 0 0 {name=p27 lab=AM3}
C {devices/opin.sym} -100 1140 0 0 {name=p28 lab=I_SIGN}
C {devices/opin.sym} -100 1170 0 0 {name=p29 lab=I_MAG}
C {devices/opin.sym} -100 1200 0 0 {name=p30 lab=Q_SIGN}
C {devices/opin.sym} -100 1230 0 0 {name=p31 lab=Q_MAG}
C {devices/opin.sym} -100 1260 0 0 {name=p32 lab=CLKOUT}
C {devices/opin.sym} -100 1290 0 0 {name=p33 lab=AFCOUT}
C {devices/opin.sym} -100 1320 0 0 {name=p34 lab=VCTRL}
C {devices/opin.sym} -100 1350 0 0 {name=p35 lab=VC_HI}
C {devices/opin.sym} -100 1380 0 0 {name=p36 lab=VC_LO}
C {devices/opin.sym} -100 1410 0 0 {name=p37 lab=ATI}
C {devices/opin.sym} -100 1440 0 0 {name=p38 lab=ATQ}
C {devices/opin.sym} -100 1470 0 0 {name=p39 lab=AMUX}
C {devices/opin.sym} -100 1500 0 0 {name=p40 lab=VBGT}
C {devices/opin.sym} -100 1530 0 0 {name=p41 lab=IBIAS}
C {devices/opin.sym} -100 1560 0 0 {name=p42 lab=FBT}
C {devices/opin.sym} -100 1590 0 0 {name=p43 lab=REFT}
C {devices/iopin.sym} -100 1620 0 0 {name=p44 lab=VDDV}
C {devices/iopin.sym} -100 1650 0 0 {name=p45 lab=VDD}
C {devices/iopin.sym} -100 1680 0 0 {name=p46 lab=VSS}
C {cdm_clamp.sym} 200 300 0 0 {name=XC_IG1A }
N 90 280 70 280 {lab=IG1A}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=IG1A}
N 310 280 330 280 {lab=ig1a_c}
C {devices/lab_pin.sym} 330 280 0 1 {name=l2 sig_type=std_logic lab=ig1a_c}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 300 0 0 {name=DA_IG1A model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 270 620 250 {lab=VSS}
C {devices/lab_pin.sym} 620 250 0 0 {name=l5 sig_type=std_logic lab=VSS}
N 620 330 620 350 {lab=ig1a_c}
C {devices/lab_pin.sym} 620 350 0 0 {name=l6 sig_type=std_logic lab=ig1a_c}
C {cdm_clamp.sym} 1040 300 0 0 {name=XC_IG1B }
N 930 280 910 280 {lab=IG1B}
C {devices/lab_pin.sym} 910 280 0 0 {name=l7 sig_type=std_logic lab=IG1B}
N 1150 280 1170 280 {lab=ig1b_c}
C {devices/lab_pin.sym} 1170 280 0 1 {name=l8 sig_type=std_logic lab=ig1b_c}
N 1150 300 1170 300 {lab=VDD}
C {devices/lab_pin.sym} 1170 300 0 1 {name=l9 sig_type=std_logic lab=VDD}
N 1150 320 1170 320 {lab=VSS}
C {devices/lab_pin.sym} 1170 320 0 1 {name=l10 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 560 0 0 {name=DA_IG1B model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 530 200 510 {lab=VSS}
C {devices/lab_pin.sym} 200 510 0 0 {name=l11 sig_type=std_logic lab=VSS}
N 200 590 200 610 {lab=ig1b_c}
C {devices/lab_pin.sym} 200 610 0 0 {name=l12 sig_type=std_logic lab=ig1b_c}
C {cdm_clamp.sym} 620 560 0 0 {name=XC_IG2A }
N 510 540 490 540 {lab=IG2A}
C {devices/lab_pin.sym} 490 540 0 0 {name=l13 sig_type=std_logic lab=IG2A}
N 730 540 750 540 {lab=ig2a_c}
C {devices/lab_pin.sym} 750 540 0 1 {name=l14 sig_type=std_logic lab=ig2a_c}
N 730 560 750 560 {lab=VDD}
C {devices/lab_pin.sym} 750 560 0 1 {name=l15 sig_type=std_logic lab=VDD}
N 730 580 750 580 {lab=VSS}
C {devices/lab_pin.sym} 750 580 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 560 0 0 {name=DA_IG2A model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 530 1040 510 {lab=VSS}
C {devices/lab_pin.sym} 1040 510 0 0 {name=l17 sig_type=std_logic lab=VSS}
N 1040 590 1040 610 {lab=ig2a_c}
C {devices/lab_pin.sym} 1040 610 0 0 {name=l18 sig_type=std_logic lab=ig2a_c}
C {cdm_clamp.sym} 200 820 0 0 {name=XC_IG2B }
N 90 800 70 800 {lab=IG2B}
C {devices/lab_pin.sym} 70 800 0 0 {name=l19 sig_type=std_logic lab=IG2B}
N 310 800 330 800 {lab=ig2b_c}
C {devices/lab_pin.sym} 330 800 0 1 {name=l20 sig_type=std_logic lab=ig2b_c}
N 310 820 330 820 {lab=VDD}
C {devices/lab_pin.sym} 330 820 0 1 {name=l21 sig_type=std_logic lab=VDD}
N 310 840 330 840 {lab=VSS}
C {devices/lab_pin.sym} 330 840 0 1 {name=l22 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 820 0 0 {name=DA_IG2B model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 790 620 770 {lab=VSS}
C {devices/lab_pin.sym} 620 770 0 0 {name=l23 sig_type=std_logic lab=VSS}
N 620 850 620 870 {lab=ig2b_c}
C {devices/lab_pin.sym} 620 870 0 0 {name=l24 sig_type=std_logic lab=ig2b_c}
C {cdm_clamp.sym} 1040 820 0 0 {name=XC_IG3A }
N 930 800 910 800 {lab=IG3A}
C {devices/lab_pin.sym} 910 800 0 0 {name=l25 sig_type=std_logic lab=IG3A}
N 1150 800 1170 800 {lab=ig3a_c}
C {devices/lab_pin.sym} 1170 800 0 1 {name=l26 sig_type=std_logic lab=ig3a_c}
N 1150 820 1170 820 {lab=VDD}
C {devices/lab_pin.sym} 1170 820 0 1 {name=l27 sig_type=std_logic lab=VDD}
N 1150 840 1170 840 {lab=VSS}
C {devices/lab_pin.sym} 1170 840 0 1 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 1080 0 0 {name=DA_IG3A model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 1050 200 1030 {lab=VSS}
C {devices/lab_pin.sym} 200 1030 0 0 {name=l29 sig_type=std_logic lab=VSS}
N 200 1110 200 1130 {lab=ig3a_c}
C {devices/lab_pin.sym} 200 1130 0 0 {name=l30 sig_type=std_logic lab=ig3a_c}
C {cdm_clamp.sym} 620 1080 0 0 {name=XC_IG3B }
N 510 1060 490 1060 {lab=IG3B}
C {devices/lab_pin.sym} 490 1060 0 0 {name=l31 sig_type=std_logic lab=IG3B}
N 730 1060 750 1060 {lab=ig3b_c}
C {devices/lab_pin.sym} 750 1060 0 1 {name=l32 sig_type=std_logic lab=ig3b_c}
N 730 1080 750 1080 {lab=VDD}
C {devices/lab_pin.sym} 750 1080 0 1 {name=l33 sig_type=std_logic lab=VDD}
N 730 1100 750 1100 {lab=VSS}
C {devices/lab_pin.sym} 750 1100 0 1 {name=l34 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 1080 0 0 {name=DA_IG3B model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 1050 1040 1030 {lab=VSS}
C {devices/lab_pin.sym} 1040 1030 0 0 {name=l35 sig_type=std_logic lab=VSS}
N 1040 1110 1040 1130 {lab=ig3b_c}
C {devices/lab_pin.sym} 1040 1130 0 0 {name=l36 sig_type=std_logic lab=ig3b_c}
C {cdm_clamp.sym} 200 1340 0 0 {name=XC_AFC0 }
N 90 1320 70 1320 {lab=AFC0}
C {devices/lab_pin.sym} 70 1320 0 0 {name=l37 sig_type=std_logic lab=AFC0}
N 310 1320 330 1320 {lab=afc0_c}
C {devices/lab_pin.sym} 330 1320 0 1 {name=l38 sig_type=std_logic lab=afc0_c}
N 310 1340 330 1340 {lab=VDD}
C {devices/lab_pin.sym} 330 1340 0 1 {name=l39 sig_type=std_logic lab=VDD}
N 310 1360 330 1360 {lab=VSS}
C {devices/lab_pin.sym} 330 1360 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 1340 0 0 {name=DA_AFC0 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 1310 620 1290 {lab=VSS}
C {devices/lab_pin.sym} 620 1290 0 0 {name=l41 sig_type=std_logic lab=VSS}
N 620 1370 620 1390 {lab=afc0_c}
C {devices/lab_pin.sym} 620 1390 0 0 {name=l42 sig_type=std_logic lab=afc0_c}
C {cdm_clamp.sym} 1040 1340 0 0 {name=XC_AFC1 }
N 930 1320 910 1320 {lab=AFC1}
C {devices/lab_pin.sym} 910 1320 0 0 {name=l43 sig_type=std_logic lab=AFC1}
N 1150 1320 1170 1320 {lab=afc1_c}
C {devices/lab_pin.sym} 1170 1320 0 1 {name=l44 sig_type=std_logic lab=afc1_c}
N 1150 1340 1170 1340 {lab=VDD}
C {devices/lab_pin.sym} 1170 1340 0 1 {name=l45 sig_type=std_logic lab=VDD}
N 1150 1360 1170 1360 {lab=VSS}
C {devices/lab_pin.sym} 1170 1360 0 1 {name=l46 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 1600 0 0 {name=DA_AFC1 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 1570 200 1550 {lab=VSS}
C {devices/lab_pin.sym} 200 1550 0 0 {name=l47 sig_type=std_logic lab=VSS}
N 200 1630 200 1650 {lab=afc1_c}
C {devices/lab_pin.sym} 200 1650 0 0 {name=l48 sig_type=std_logic lab=afc1_c}
C {cdm_clamp.sym} 620 1600 0 0 {name=XC_AFC2 }
N 510 1580 490 1580 {lab=AFC2}
C {devices/lab_pin.sym} 490 1580 0 0 {name=l49 sig_type=std_logic lab=AFC2}
N 730 1580 750 1580 {lab=afc2_c}
C {devices/lab_pin.sym} 750 1580 0 1 {name=l50 sig_type=std_logic lab=afc2_c}
N 730 1600 750 1600 {lab=VDD}
C {devices/lab_pin.sym} 750 1600 0 1 {name=l51 sig_type=std_logic lab=VDD}
N 730 1620 750 1620 {lab=VSS}
C {devices/lab_pin.sym} 750 1620 0 1 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 1600 0 0 {name=DA_AFC2 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 1570 1040 1550 {lab=VSS}
C {devices/lab_pin.sym} 1040 1550 0 0 {name=l53 sig_type=std_logic lab=VSS}
N 1040 1630 1040 1650 {lab=afc2_c}
C {devices/lab_pin.sym} 1040 1650 0 0 {name=l54 sig_type=std_logic lab=afc2_c}
C {cdm_clamp.sym} 200 1860 0 0 {name=XC_AFC3 }
N 90 1840 70 1840 {lab=AFC3}
C {devices/lab_pin.sym} 70 1840 0 0 {name=l55 sig_type=std_logic lab=AFC3}
N 310 1840 330 1840 {lab=afc3_c}
C {devices/lab_pin.sym} 330 1840 0 1 {name=l56 sig_type=std_logic lab=afc3_c}
N 310 1860 330 1860 {lab=VDD}
C {devices/lab_pin.sym} 330 1860 0 1 {name=l57 sig_type=std_logic lab=VDD}
N 310 1880 330 1880 {lab=VSS}
C {devices/lab_pin.sym} 330 1880 0 1 {name=l58 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 1860 0 0 {name=DA_AFC3 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 1830 620 1810 {lab=VSS}
C {devices/lab_pin.sym} 620 1810 0 0 {name=l59 sig_type=std_logic lab=VSS}
N 620 1890 620 1910 {lab=afc3_c}
C {devices/lab_pin.sym} 620 1910 0 0 {name=l60 sig_type=std_logic lab=afc3_c}
C {cdm_clamp.sym} 1040 1860 0 0 {name=XC_AFC4 }
N 930 1840 910 1840 {lab=AFC4}
C {devices/lab_pin.sym} 910 1840 0 0 {name=l61 sig_type=std_logic lab=AFC4}
N 1150 1840 1170 1840 {lab=afc4_c}
C {devices/lab_pin.sym} 1170 1840 0 1 {name=l62 sig_type=std_logic lab=afc4_c}
N 1150 1860 1170 1860 {lab=VDD}
C {devices/lab_pin.sym} 1170 1860 0 1 {name=l63 sig_type=std_logic lab=VDD}
N 1150 1880 1170 1880 {lab=VSS}
C {devices/lab_pin.sym} 1170 1880 0 1 {name=l64 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 2120 0 0 {name=DA_AFC4 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 2090 200 2070 {lab=VSS}
C {devices/lab_pin.sym} 200 2070 0 0 {name=l65 sig_type=std_logic lab=VSS}
N 200 2150 200 2170 {lab=afc4_c}
C {devices/lab_pin.sym} 200 2170 0 0 {name=l66 sig_type=std_logic lab=afc4_c}
C {cdm_clamp.sym} 620 2120 0 0 {name=XC_AFC5 }
N 510 2100 490 2100 {lab=AFC5}
C {devices/lab_pin.sym} 490 2100 0 0 {name=l67 sig_type=std_logic lab=AFC5}
N 730 2100 750 2100 {lab=afc5_c}
C {devices/lab_pin.sym} 750 2100 0 1 {name=l68 sig_type=std_logic lab=afc5_c}
N 730 2120 750 2120 {lab=VDD}
C {devices/lab_pin.sym} 750 2120 0 1 {name=l69 sig_type=std_logic lab=VDD}
N 730 2140 750 2140 {lab=VSS}
C {devices/lab_pin.sym} 750 2140 0 1 {name=l70 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 2120 0 0 {name=DA_AFC5 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 2090 1040 2070 {lab=VSS}
C {devices/lab_pin.sym} 1040 2070 0 0 {name=l71 sig_type=std_logic lab=VSS}
N 1040 2150 1040 2170 {lab=afc5_c}
C {devices/lab_pin.sym} 1040 2170 0 0 {name=l72 sig_type=std_logic lab=afc5_c}
C {cdm_clamp.sym} 200 2380 0 0 {name=XC_AFC6 }
N 90 2360 70 2360 {lab=AFC6}
C {devices/lab_pin.sym} 70 2360 0 0 {name=l73 sig_type=std_logic lab=AFC6}
N 310 2360 330 2360 {lab=afc6_c}
C {devices/lab_pin.sym} 330 2360 0 1 {name=l74 sig_type=std_logic lab=afc6_c}
N 310 2380 330 2380 {lab=VDD}
C {devices/lab_pin.sym} 330 2380 0 1 {name=l75 sig_type=std_logic lab=VDD}
N 310 2400 330 2400 {lab=VSS}
C {devices/lab_pin.sym} 330 2400 0 1 {name=l76 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 2380 0 0 {name=DA_AFC6 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 2350 620 2330 {lab=VSS}
C {devices/lab_pin.sym} 620 2330 0 0 {name=l77 sig_type=std_logic lab=VSS}
N 620 2410 620 2430 {lab=afc6_c}
C {devices/lab_pin.sym} 620 2430 0 0 {name=l78 sig_type=std_logic lab=afc6_c}
C {cdm_clamp.sym} 1040 2380 0 0 {name=XC_AFC7 }
N 930 2360 910 2360 {lab=AFC7}
C {devices/lab_pin.sym} 910 2360 0 0 {name=l79 sig_type=std_logic lab=AFC7}
N 1150 2360 1170 2360 {lab=afc7_c}
C {devices/lab_pin.sym} 1170 2360 0 1 {name=l80 sig_type=std_logic lab=afc7_c}
N 1150 2380 1170 2380 {lab=VDD}
C {devices/lab_pin.sym} 1170 2380 0 1 {name=l81 sig_type=std_logic lab=VDD}
N 1150 2400 1170 2400 {lab=VSS}
C {devices/lab_pin.sym} 1170 2400 0 1 {name=l82 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 2640 0 0 {name=DA_AFC7 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 2610 200 2590 {lab=VSS}
C {devices/lab_pin.sym} 200 2590 0 0 {name=l83 sig_type=std_logic lab=VSS}
N 200 2670 200 2690 {lab=afc7_c}
C {devices/lab_pin.sym} 200 2690 0 0 {name=l84 sig_type=std_logic lab=afc7_c}
C {cdm_clamp.sym} 620 2640 0 0 {name=XC_ICP2 }
N 510 2620 490 2620 {lab=ICP2}
C {devices/lab_pin.sym} 490 2620 0 0 {name=l85 sig_type=std_logic lab=ICP2}
N 730 2620 750 2620 {lab=icp2_c}
C {devices/lab_pin.sym} 750 2620 0 1 {name=l86 sig_type=std_logic lab=icp2_c}
N 730 2640 750 2640 {lab=VDD}
C {devices/lab_pin.sym} 750 2640 0 1 {name=l87 sig_type=std_logic lab=VDD}
N 730 2660 750 2660 {lab=VSS}
C {devices/lab_pin.sym} 750 2660 0 1 {name=l88 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 2640 0 0 {name=DA_ICP2 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 2610 1040 2590 {lab=VSS}
C {devices/lab_pin.sym} 1040 2590 0 0 {name=l89 sig_type=std_logic lab=VSS}
N 1040 2670 1040 2690 {lab=icp2_c}
C {devices/lab_pin.sym} 1040 2690 0 0 {name=l90 sig_type=std_logic lab=icp2_c}
C {cdm_clamp.sym} 200 2900 0 0 {name=XC_BWK }
N 90 2880 70 2880 {lab=BWK}
C {devices/lab_pin.sym} 70 2880 0 0 {name=l91 sig_type=std_logic lab=BWK}
N 310 2880 330 2880 {lab=bwk_c}
C {devices/lab_pin.sym} 330 2880 0 1 {name=l92 sig_type=std_logic lab=bwk_c}
N 310 2900 330 2900 {lab=VDD}
C {devices/lab_pin.sym} 330 2900 0 1 {name=l93 sig_type=std_logic lab=VDD}
N 310 2920 330 2920 {lab=VSS}
C {devices/lab_pin.sym} 330 2920 0 1 {name=l94 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 2900 0 0 {name=DA_BWK model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 2870 620 2850 {lab=VSS}
C {devices/lab_pin.sym} 620 2850 0 0 {name=l95 sig_type=std_logic lab=VSS}
N 620 2930 620 2950 {lab=bwk_c}
C {devices/lab_pin.sym} 620 2950 0 0 {name=l96 sig_type=std_logic lab=bwk_c}
C {cdm_clamp.sym} 1040 2900 0 0 {name=XC_BWN }
N 930 2880 910 2880 {lab=BWN}
C {devices/lab_pin.sym} 910 2880 0 0 {name=l97 sig_type=std_logic lab=BWN}
N 1150 2880 1170 2880 {lab=bwn_c}
C {devices/lab_pin.sym} 1170 2880 0 1 {name=l98 sig_type=std_logic lab=bwn_c}
N 1150 2900 1170 2900 {lab=VDD}
C {devices/lab_pin.sym} 1170 2900 0 1 {name=l99 sig_type=std_logic lab=VDD}
N 1150 2920 1170 2920 {lab=VSS}
C {devices/lab_pin.sym} 1170 2920 0 1 {name=l100 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 3160 0 0 {name=DA_BWN model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 3130 200 3110 {lab=VSS}
C {devices/lab_pin.sym} 200 3110 0 0 {name=l101 sig_type=std_logic lab=VSS}
N 200 3190 200 3210 {lab=bwn_c}
C {devices/lab_pin.sym} 200 3210 0 0 {name=l102 sig_type=std_logic lab=bwn_c}
C {cdm_clamp.sym} 620 3160 0 0 {name=XC_TA0 }
N 510 3140 490 3140 {lab=TA0}
C {devices/lab_pin.sym} 490 3140 0 0 {name=l103 sig_type=std_logic lab=TA0}
N 730 3140 750 3140 {lab=ta0_c}
C {devices/lab_pin.sym} 750 3140 0 1 {name=l104 sig_type=std_logic lab=ta0_c}
N 730 3160 750 3160 {lab=VDD}
C {devices/lab_pin.sym} 750 3160 0 1 {name=l105 sig_type=std_logic lab=VDD}
N 730 3180 750 3180 {lab=VSS}
C {devices/lab_pin.sym} 750 3180 0 1 {name=l106 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 3160 0 0 {name=DA_TA0 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 3130 1040 3110 {lab=VSS}
C {devices/lab_pin.sym} 1040 3110 0 0 {name=l107 sig_type=std_logic lab=VSS}
N 1040 3190 1040 3210 {lab=ta0_c}
C {devices/lab_pin.sym} 1040 3210 0 0 {name=l108 sig_type=std_logic lab=ta0_c}
C {cdm_clamp.sym} 200 3420 0 0 {name=XC_TA1 }
N 90 3400 70 3400 {lab=TA1}
C {devices/lab_pin.sym} 70 3400 0 0 {name=l109 sig_type=std_logic lab=TA1}
N 310 3400 330 3400 {lab=ta1_c}
C {devices/lab_pin.sym} 330 3400 0 1 {name=l110 sig_type=std_logic lab=ta1_c}
N 310 3420 330 3420 {lab=VDD}
C {devices/lab_pin.sym} 330 3420 0 1 {name=l111 sig_type=std_logic lab=VDD}
N 310 3440 330 3440 {lab=VSS}
C {devices/lab_pin.sym} 330 3440 0 1 {name=l112 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 3420 0 0 {name=DA_TA1 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 3390 620 3370 {lab=VSS}
C {devices/lab_pin.sym} 620 3370 0 0 {name=l113 sig_type=std_logic lab=VSS}
N 620 3450 620 3470 {lab=ta1_c}
C {devices/lab_pin.sym} 620 3470 0 0 {name=l114 sig_type=std_logic lab=ta1_c}
C {cdm_clamp.sym} 1040 3420 0 0 {name=XC_TA2 }
N 930 3400 910 3400 {lab=TA2}
C {devices/lab_pin.sym} 910 3400 0 0 {name=l115 sig_type=std_logic lab=TA2}
N 1150 3400 1170 3400 {lab=ta2_c}
C {devices/lab_pin.sym} 1170 3400 0 1 {name=l116 sig_type=std_logic lab=ta2_c}
N 1150 3420 1170 3420 {lab=VDD}
C {devices/lab_pin.sym} 1170 3420 0 1 {name=l117 sig_type=std_logic lab=VDD}
N 1150 3440 1170 3440 {lab=VSS}
C {devices/lab_pin.sym} 1170 3440 0 1 {name=l118 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 3680 0 0 {name=DA_TA2 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 3650 200 3630 {lab=VSS}
C {devices/lab_pin.sym} 200 3630 0 0 {name=l119 sig_type=std_logic lab=VSS}
N 200 3710 200 3730 {lab=ta2_c}
C {devices/lab_pin.sym} 200 3730 0 0 {name=l120 sig_type=std_logic lab=ta2_c}
C {cdm_clamp.sym} 620 3680 0 0 {name=XC_AM0 }
N 510 3660 490 3660 {lab=AM0}
C {devices/lab_pin.sym} 490 3660 0 0 {name=l121 sig_type=std_logic lab=AM0}
N 730 3660 750 3660 {lab=am0_c}
C {devices/lab_pin.sym} 750 3660 0 1 {name=l122 sig_type=std_logic lab=am0_c}
N 730 3680 750 3680 {lab=VDD}
C {devices/lab_pin.sym} 750 3680 0 1 {name=l123 sig_type=std_logic lab=VDD}
N 730 3700 750 3700 {lab=VSS}
C {devices/lab_pin.sym} 750 3700 0 1 {name=l124 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 3680 0 0 {name=DA_AM0 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 3650 1040 3630 {lab=VSS}
C {devices/lab_pin.sym} 1040 3630 0 0 {name=l125 sig_type=std_logic lab=VSS}
N 1040 3710 1040 3730 {lab=am0_c}
C {devices/lab_pin.sym} 1040 3730 0 0 {name=l126 sig_type=std_logic lab=am0_c}
C {cdm_clamp.sym} 200 3940 0 0 {name=XC_AM1 }
N 90 3920 70 3920 {lab=AM1}
C {devices/lab_pin.sym} 70 3920 0 0 {name=l127 sig_type=std_logic lab=AM1}
N 310 3920 330 3920 {lab=am1_c}
C {devices/lab_pin.sym} 330 3920 0 1 {name=l128 sig_type=std_logic lab=am1_c}
N 310 3940 330 3940 {lab=VDD}
C {devices/lab_pin.sym} 330 3940 0 1 {name=l129 sig_type=std_logic lab=VDD}
N 310 3960 330 3960 {lab=VSS}
C {devices/lab_pin.sym} 330 3960 0 1 {name=l130 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 3940 0 0 {name=DA_AM1 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 3910 620 3890 {lab=VSS}
C {devices/lab_pin.sym} 620 3890 0 0 {name=l131 sig_type=std_logic lab=VSS}
N 620 3970 620 3990 {lab=am1_c}
C {devices/lab_pin.sym} 620 3990 0 0 {name=l132 sig_type=std_logic lab=am1_c}
C {cdm_clamp.sym} 1040 3940 0 0 {name=XC_AM2 }
N 930 3920 910 3920 {lab=AM2}
C {devices/lab_pin.sym} 910 3920 0 0 {name=l133 sig_type=std_logic lab=AM2}
N 1150 3920 1170 3920 {lab=am2_c}
C {devices/lab_pin.sym} 1170 3920 0 1 {name=l134 sig_type=std_logic lab=am2_c}
N 1150 3940 1170 3940 {lab=VDD}
C {devices/lab_pin.sym} 1170 3940 0 1 {name=l135 sig_type=std_logic lab=VDD}
N 1150 3960 1170 3960 {lab=VSS}
C {devices/lab_pin.sym} 1170 3960 0 1 {name=l136 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 200 4200 0 0 {name=DA_AM2 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 200 4170 200 4150 {lab=VSS}
C {devices/lab_pin.sym} 200 4150 0 0 {name=l137 sig_type=std_logic lab=VSS}
N 200 4230 200 4250 {lab=am2_c}
C {devices/lab_pin.sym} 200 4250 0 0 {name=l138 sig_type=std_logic lab=am2_c}
C {cdm_clamp.sym} 620 4200 0 0 {name=XC_AM3 }
N 510 4180 490 4180 {lab=AM3}
C {devices/lab_pin.sym} 490 4180 0 0 {name=l139 sig_type=std_logic lab=AM3}
N 730 4180 750 4180 {lab=am3_c}
C {devices/lab_pin.sym} 750 4180 0 1 {name=l140 sig_type=std_logic lab=am3_c}
N 730 4200 750 4200 {lab=VDD}
C {devices/lab_pin.sym} 750 4200 0 1 {name=l141 sig_type=std_logic lab=VDD}
N 730 4220 750 4220 {lab=VSS}
C {devices/lab_pin.sym} 750 4220 0 1 {name=l142 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 1040 4200 0 0 {name=DA_AM3 model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 4170 1040 4150 {lab=VSS}
C {devices/lab_pin.sym} 1040 4150 0 0 {name=l143 sig_type=std_logic lab=VSS}
N 1040 4230 1040 4250 {lab=am3_c}
C {devices/lab_pin.sym} 1040 4250 0 0 {name=l144 sig_type=std_logic lab=am3_c}
C {bgr_bias.sym} 200 4460 0 0 {name=XBGR }
N 310 4350 330 4350 {lab=i_lna}
C {devices/lab_pin.sym} 330 4350 0 1 {name=l145 sig_type=std_logic lab=i_lna}
N 310 4370 330 4370 {lab=i_gm}
C {devices/lab_pin.sym} 330 4370 0 1 {name=l146 sig_type=std_logic lab=i_gm}
N 310 4390 330 4390 {lab=i_tia}
C {devices/lab_pin.sym} 330 4390 0 1 {name=l147 sig_type=std_logic lab=i_tia}
N 310 4410 330 4410 {lab=i_cbpf}
C {devices/lab_pin.sym} 330 4410 0 1 {name=l148 sig_type=std_logic lab=i_cbpf}
N 310 4430 330 4430 {lab=i_vga}
C {devices/lab_pin.sym} 330 4430 0 1 {name=l149 sig_type=std_logic lab=i_vga}
N 310 4450 330 4450 {lab=i_vco}
C {devices/lab_pin.sym} 330 4450 0 1 {name=l150 sig_type=std_logic lab=i_vco}
N 310 4470 330 4470 {lab=i_cp}
C {devices/lab_pin.sym} 330 4470 0 1 {name=l151 sig_type=std_logic lab=i_cp}
N 310 4490 330 4490 {lab=i_aux}
C {devices/lab_pin.sym} 330 4490 0 1 {name=l152 sig_type=std_logic lab=i_aux}
N 310 4510 330 4510 {lab=vcm_bg}
C {devices/lab_pin.sym} 330 4510 0 1 {name=l153 sig_type=std_logic lab=vcm_bg}
N 310 4530 330 4530 {lab=vbg_mon}
C {devices/lab_pin.sym} 330 4530 0 1 {name=l154 sig_type=std_logic lab=vbg_mon}
N 310 4550 330 4550 {lab=VDD}
C {devices/lab_pin.sym} 330 4550 0 1 {name=l155 sig_type=std_logic lab=VDD}
N 310 4570 330 4570 {lab=VSS}
C {devices/lab_pin.sym} 330 4570 0 1 {name=l156 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 620 4460 0 0 {name=MAUX_N L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 640 4430 640 4410 {lab=i_aux}
C {devices/lab_pin.sym} 640 4410 0 0 {name=l157 sig_type=std_logic lab=i_aux}
N 600 4460 580 4460 {lab=i_aux}
C {devices/lab_pin.sym} 580 4460 0 0 {name=l158 sig_type=std_logic lab=i_aux}
N 640 4490 640 4510 {lab=VSS}
C {devices/lab_pin.sym} 640 4510 0 0 {name=l159 sig_type=std_logic lab=VSS}
N 640 4460 660 4460 {lab=VSS}
C {devices/lab_pin.sym} 660 4460 0 1 {name=l160 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1040 4460 0 0 {name=MAUX_P L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1060 4430 1060 4410 {lab=pb_aux}
C {devices/lab_pin.sym} 1060 4410 0 0 {name=l161 sig_type=std_logic lab=pb_aux}
N 1020 4460 1000 4460 {lab=i_aux}
C {devices/lab_pin.sym} 1000 4460 0 0 {name=l162 sig_type=std_logic lab=i_aux}
N 1060 4490 1060 4510 {lab=VSS}
C {devices/lab_pin.sym} 1060 4510 0 0 {name=l163 sig_type=std_logic lab=VSS}
N 1060 4460 1080 4460 {lab=VSS}
C {devices/lab_pin.sym} 1080 4460 0 1 {name=l164 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 4720 0 0 {name=MPAUX0 L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 4750 220 4770 {lab=pb_aux}
C {devices/lab_pin.sym} 220 4770 0 0 {name=l165 sig_type=std_logic lab=pb_aux}
N 180 4720 160 4720 {lab=pb_aux}
C {devices/lab_pin.sym} 160 4720 0 0 {name=l166 sig_type=std_logic lab=pb_aux}
N 220 4690 220 4670 {lab=VDD}
C {devices/lab_pin.sym} 220 4670 0 0 {name=l167 sig_type=std_logic lab=VDD}
N 220 4720 240 4720 {lab=VDD}
C {devices/lab_pin.sym} 240 4720 0 1 {name=l168 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 620 4720 0 0 {name=MPAUX_RB L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 640 4750 640 4770 {lab=i_rb}
C {devices/lab_pin.sym} 640 4770 0 0 {name=l169 sig_type=std_logic lab=i_rb}
N 600 4720 580 4720 {lab=pb_aux}
C {devices/lab_pin.sym} 580 4720 0 0 {name=l170 sig_type=std_logic lab=pb_aux}
N 640 4690 640 4670 {lab=VDD}
C {devices/lab_pin.sym} 640 4670 0 0 {name=l171 sig_type=std_logic lab=VDD}
N 640 4720 660 4720 {lab=VDD}
C {devices/lab_pin.sym} 660 4720 0 1 {name=l172 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1040 4720 0 0 {name=MPAUX_VM L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1060 4750 1060 4770 {lab=i_vm}
C {devices/lab_pin.sym} 1060 4770 0 0 {name=l173 sig_type=std_logic lab=i_vm}
N 1020 4720 1000 4720 {lab=pb_aux}
C {devices/lab_pin.sym} 1000 4720 0 0 {name=l174 sig_type=std_logic lab=pb_aux}
N 1060 4690 1060 4670 {lab=VDD}
C {devices/lab_pin.sym} 1060 4670 0 0 {name=l175 sig_type=std_logic lab=VDD}
N 1060 4720 1080 4720 {lab=VDD}
C {devices/lab_pin.sym} 1080 4720 0 1 {name=l176 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 4980 0 0 {name=MPAUX_WN L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 5010 220 5030 {lab=i_win}
C {devices/lab_pin.sym} 220 5030 0 0 {name=l177 sig_type=std_logic lab=i_win}
N 180 4980 160 4980 {lab=pb_aux}
C {devices/lab_pin.sym} 160 4980 0 0 {name=l178 sig_type=std_logic lab=pb_aux}
N 220 4950 220 4930 {lab=VDD}
C {devices/lab_pin.sym} 220 4930 0 0 {name=l179 sig_type=std_logic lab=VDD}
N 220 4980 240 4980 {lab=VDD}
C {devices/lab_pin.sym} 240 4980 0 1 {name=l180 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 620 4980 0 0 {name=MPAUX_AI L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 640 5010 640 5030 {lab=i_ai}
C {devices/lab_pin.sym} 640 5030 0 0 {name=l181 sig_type=std_logic lab=i_ai}
N 600 4980 580 4980 {lab=pb_aux}
C {devices/lab_pin.sym} 580 4980 0 0 {name=l182 sig_type=std_logic lab=pb_aux}
N 640 4950 640 4930 {lab=VDD}
C {devices/lab_pin.sym} 640 4930 0 0 {name=l183 sig_type=std_logic lab=VDD}
N 640 4980 660 4980 {lab=VDD}
C {devices/lab_pin.sym} 660 4980 0 1 {name=l184 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1040 4980 0 0 {name=MPAUX_AQ L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1060 5010 1060 5030 {lab=i_aq}
C {devices/lab_pin.sym} 1060 5030 0 0 {name=l185 sig_type=std_logic lab=i_aq}
N 1020 4980 1000 4980 {lab=pb_aux}
C {devices/lab_pin.sym} 1000 4980 0 0 {name=l186 sig_type=std_logic lab=pb_aux}
N 1060 4950 1060 4930 {lab=VDD}
C {devices/lab_pin.sym} 1060 4930 0 0 {name=l187 sig_type=std_logic lab=VDD}
N 1060 4980 1080 4980 {lab=VDD}
C {devices/lab_pin.sym} 1080 4980 0 1 {name=l188 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 5240 0 0 {name=MPAUX_TS L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 5270 220 5290 {lab=i_ts}
C {devices/lab_pin.sym} 220 5290 0 0 {name=l189 sig_type=std_logic lab=i_ts}
N 180 5240 160 5240 {lab=pb_aux}
C {devices/lab_pin.sym} 160 5240 0 0 {name=l190 sig_type=std_logic lab=pb_aux}
N 220 5210 220 5190 {lab=VDD}
C {devices/lab_pin.sym} 220 5190 0 0 {name=l191 sig_type=std_logic lab=VDD}
N 220 5240 240 5240 {lab=VDD}
C {devices/lab_pin.sym} 240 5240 0 1 {name=l192 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 620 5240 0 0 {name=MPAUX_AM L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 640 5270 640 5290 {lab=i_am}
C {devices/lab_pin.sym} 640 5290 0 0 {name=l193 sig_type=std_logic lab=i_am}
N 600 5240 580 5240 {lab=pb_aux}
C {devices/lab_pin.sym} 580 5240 0 0 {name=l194 sig_type=std_logic lab=pb_aux}
N 640 5210 640 5190 {lab=VDD}
C {devices/lab_pin.sym} 640 5190 0 0 {name=l195 sig_type=std_logic lab=VDD}
N 640 5240 660 5240 {lab=VDD}
C {devices/lab_pin.sym} 660 5240 0 1 {name=l196 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1040 5240 0 0 {name=MPAUX_IB L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1060 5270 1060 5290 {lab=IBIAS}
C {devices/lab_pin.sym} 1060 5290 0 0 {name=l197 sig_type=std_logic lab=IBIAS}
N 1020 5240 1000 5240 {lab=pb_aux}
C {devices/lab_pin.sym} 1000 5240 0 0 {name=l198 sig_type=std_logic lab=pb_aux}
N 1060 5210 1060 5190 {lab=VDD}
C {devices/lab_pin.sym} 1060 5190 0 0 {name=l199 sig_type=std_logic lab=VDD}
N 1060 5240 1080 5240 {lab=VDD}
C {devices/lab_pin.sym} 1080 5240 0 1 {name=l200 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 5500 0 0 {name=MTIA_N L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 5470 220 5450 {lab=i_tia}
C {devices/lab_pin.sym} 220 5450 0 0 {name=l201 sig_type=std_logic lab=i_tia}
N 180 5500 160 5500 {lab=i_tia}
C {devices/lab_pin.sym} 160 5500 0 0 {name=l202 sig_type=std_logic lab=i_tia}
N 220 5530 220 5550 {lab=VSS}
C {devices/lab_pin.sym} 220 5550 0 0 {name=l203 sig_type=std_logic lab=VSS}
N 220 5500 240 5500 {lab=VSS}
C {devices/lab_pin.sym} 240 5500 0 1 {name=l204 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 620 5500 0 0 {name=MTIA_P L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 640 5470 640 5450 {lab=pb_tia}
C {devices/lab_pin.sym} 640 5450 0 0 {name=l205 sig_type=std_logic lab=pb_tia}
N 600 5500 580 5500 {lab=i_tia}
C {devices/lab_pin.sym} 580 5500 0 0 {name=l206 sig_type=std_logic lab=i_tia}
N 640 5530 640 5550 {lab=VSS}
C {devices/lab_pin.sym} 640 5550 0 0 {name=l207 sig_type=std_logic lab=VSS}
N 640 5500 660 5500 {lab=VSS}
C {devices/lab_pin.sym} 660 5500 0 1 {name=l208 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1040 5500 0 0 {name=MPTIA0 L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1060 5530 1060 5550 {lab=pb_tia}
C {devices/lab_pin.sym} 1060 5550 0 0 {name=l209 sig_type=std_logic lab=pb_tia}
N 1020 5500 1000 5500 {lab=pb_tia}
C {devices/lab_pin.sym} 1000 5500 0 0 {name=l210 sig_type=std_logic lab=pb_tia}
N 1060 5470 1060 5450 {lab=VDD}
C {devices/lab_pin.sym} 1060 5450 0 0 {name=l211 sig_type=std_logic lab=VDD}
N 1060 5500 1080 5500 {lab=VDD}
C {devices/lab_pin.sym} 1080 5500 0 1 {name=l212 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 5760 0 0 {name=MPTIA_I L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 5790 220 5810 {lab=i_tiai}
C {devices/lab_pin.sym} 220 5810 0 0 {name=l213 sig_type=std_logic lab=i_tiai}
N 180 5760 160 5760 {lab=pb_tia}
C {devices/lab_pin.sym} 160 5760 0 0 {name=l214 sig_type=std_logic lab=pb_tia}
N 220 5730 220 5710 {lab=VDD}
C {devices/lab_pin.sym} 220 5710 0 0 {name=l215 sig_type=std_logic lab=VDD}
N 220 5760 240 5760 {lab=VDD}
C {devices/lab_pin.sym} 240 5760 0 1 {name=l216 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 620 5760 0 0 {name=MPTIA_Q L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 640 5790 640 5810 {lab=i_tiaq}
C {devices/lab_pin.sym} 640 5810 0 0 {name=l217 sig_type=std_logic lab=i_tiaq}
N 600 5760 580 5760 {lab=pb_tia}
C {devices/lab_pin.sym} 580 5760 0 0 {name=l218 sig_type=std_logic lab=pb_tia}
N 640 5730 640 5710 {lab=VDD}
C {devices/lab_pin.sym} 640 5710 0 0 {name=l219 sig_type=std_logic lab=VDD}
N 640 5760 660 5760 {lab=VDD}
C {devices/lab_pin.sym} 660 5760 0 1 {name=l220 sig_type=std_logic lab=VDD}
C {vco_maneatis4.sym} 200 6020 0 0 {name=XVCO }
N 90 5920 70 5920 {lab=vbp}
C {devices/lab_pin.sym} 70 5920 0 0 {name=l221 sig_type=std_logic lab=vbp}
N 90 5940 70 5940 {lab=i_vco}
C {devices/lab_pin.sym} 70 5940 0 0 {name=l222 sig_type=std_logic lab=i_vco}
N 90 5960 70 5960 {lab=B0}
C {devices/lab_pin.sym} 70 5960 0 0 {name=l223 sig_type=std_logic lab=B0}
N 90 5980 70 5980 {lab=B1}
C {devices/lab_pin.sym} 70 5980 0 0 {name=l224 sig_type=std_logic lab=B1}
N 310 5920 330 5920 {lab=p0}
C {devices/lab_pin.sym} 330 5920 0 1 {name=l225 sig_type=std_logic lab=p0}
N 310 5940 330 5940 {lab=p1}
C {devices/lab_pin.sym} 330 5940 0 1 {name=l226 sig_type=std_logic lab=p1}
N 310 5960 330 5960 {lab=p2}
C {devices/lab_pin.sym} 330 5960 0 1 {name=l227 sig_type=std_logic lab=p2}
N 310 5980 330 5980 {lab=p3}
C {devices/lab_pin.sym} 330 5980 0 1 {name=l228 sig_type=std_logic lab=p3}
N 310 6000 330 6000 {lab=p4}
C {devices/lab_pin.sym} 330 6000 0 1 {name=l229 sig_type=std_logic lab=p4}
N 310 6020 330 6020 {lab=p5}
C {devices/lab_pin.sym} 330 6020 0 1 {name=l230 sig_type=std_logic lab=p5}
N 310 6040 330 6040 {lab=p6}
C {devices/lab_pin.sym} 330 6040 0 1 {name=l231 sig_type=std_logic lab=p6}
N 310 6060 330 6060 {lab=p7}
C {devices/lab_pin.sym} 330 6060 0 1 {name=l232 sig_type=std_logic lab=p7}
N 310 6080 330 6080 {lab=ck_div}
C {devices/lab_pin.sym} 330 6080 0 1 {name=l233 sig_type=std_logic lab=ck_div}
N 310 6100 330 6100 {lab=VDDV}
C {devices/lab_pin.sym} 330 6100 0 1 {name=l234 sig_type=std_logic lab=VDDV}
N 310 6120 330 6120 {lab=VSS}
C {devices/lab_pin.sym} 330 6120 0 1 {name=l235 sig_type=std_logic lab=VSS}
C {refbuf_r5.sym} 620 6020 0 0 {name=XRB }
N 510 6000 490 6000 {lab=REFIN}
C {devices/lab_pin.sym} 490 6000 0 0 {name=l236 sig_type=std_logic lab=REFIN}
N 510 6020 490 6020 {lab=i_rb}
C {devices/lab_pin.sym} 490 6020 0 0 {name=l237 sig_type=std_logic lab=i_rb}
N 730 6000 750 6000 {lab=refck}
C {devices/lab_pin.sym} 750 6000 0 1 {name=l238 sig_type=std_logic lab=refck}
N 730 6020 750 6020 {lab=VDDV}
C {devices/lab_pin.sym} 750 6020 0 1 {name=l239 sig_type=std_logic lab=VDDV}
N 730 6040 750 6040 {lab=VSS}
C {devices/lab_pin.sym} 750 6040 0 1 {name=l240 sig_type=std_logic lab=VSS}
C {r2r_buf.sym} 1040 6020 0 0 {name=XVMON }
N 930 6000 910 6000 {lab=vbp}
C {devices/lab_pin.sym} 910 6000 0 0 {name=l241 sig_type=std_logic lab=vbp}
N 930 6020 910 6020 {lab=i_vm}
C {devices/lab_pin.sym} 910 6020 0 0 {name=l242 sig_type=std_logic lab=i_vm}
N 1150 6000 1170 6000 {lab=vmon}
C {devices/lab_pin.sym} 1170 6000 0 1 {name=l243 sig_type=std_logic lab=vmon}
N 1150 6020 1170 6020 {lab=VDDV}
C {devices/lab_pin.sym} 1170 6020 0 1 {name=l244 sig_type=std_logic lab=VDDV}
N 1150 6040 1170 6040 {lab=VSS}
C {devices/lab_pin.sym} 1170 6040 0 1 {name=l245 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 6280 0 0 {name=RMON W=1u L=10u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 6310 200 6330 {lab=vmon}
C {devices/lab_pin.sym} 200 6330 0 0 {name=l246 sig_type=std_logic lab=vmon}
N 200 6250 200 6230 {lab=VCTRL}
C {devices/lab_pin.sym} 200 6230 0 0 {name=l247 sig_type=std_logic lab=VCTRL}
N 180 6280 160 6280 {lab=VSS}
C {devices/lab_pin.sym} 160 6280 0 0 {name=l248 sig_type=std_logic lab=VSS}
C {vc_win_r5.sym} 620 6280 0 0 {name=XWIN }
N 510 6250 490 6250 {lab=vmon}
C {devices/lab_pin.sym} 490 6250 0 0 {name=l249 sig_type=std_logic lab=vmon}
N 510 6270 490 6270 {lab=i_win}
C {devices/lab_pin.sym} 490 6270 0 0 {name=l250 sig_type=std_logic lab=i_win}
N 730 6250 750 6250 {lab=vchi_v}
C {devices/lab_pin.sym} 750 6250 0 1 {name=l251 sig_type=std_logic lab=vchi_v}
N 730 6270 750 6270 {lab=vclo_v}
C {devices/lab_pin.sym} 750 6270 0 1 {name=l252 sig_type=std_logic lab=vclo_v}
N 730 6290 750 6290 {lab=VDDV}
C {devices/lab_pin.sym} 750 6290 0 1 {name=l253 sig_type=std_logic lab=VDDV}
N 730 6310 750 6310 {lab=VSS}
C {devices/lab_pin.sym} 750 6310 0 1 {name=l254 sig_type=std_logic lab=VSS}
C {cdm_clamp.sym} 1040 6280 0 0 {name=XC_VCHI }
N 930 6260 910 6260 {lab=vchi_v}
C {devices/lab_pin.sym} 910 6260 0 0 {name=l255 sig_type=std_logic lab=vchi_v}
N 1150 6260 1170 6260 {lab=vchi_c}
C {devices/lab_pin.sym} 1170 6260 0 1 {name=l256 sig_type=std_logic lab=vchi_c}
N 1150 6280 1170 6280 {lab=VDD}
C {devices/lab_pin.sym} 1170 6280 0 1 {name=l257 sig_type=std_logic lab=VDD}
N 1150 6300 1170 6300 {lab=VSS}
C {devices/lab_pin.sym} 1170 6300 0 1 {name=l258 sig_type=std_logic lab=VSS}
C {cdm_clamp.sym} 200 6540 0 0 {name=XC_VCLO }
N 90 6520 70 6520 {lab=vclo_v}
C {devices/lab_pin.sym} 70 6520 0 0 {name=l259 sig_type=std_logic lab=vclo_v}
N 310 6520 330 6520 {lab=vclo_c}
C {devices/lab_pin.sym} 330 6520 0 1 {name=l260 sig_type=std_logic lab=vclo_c}
N 310 6540 330 6540 {lab=VDD}
C {devices/lab_pin.sym} 330 6540 0 1 {name=l261 sig_type=std_logic lab=VDD}
N 310 6560 330 6560 {lab=VSS}
C {devices/lab_pin.sym} 330 6560 0 1 {name=l262 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 620 6540 0 0 {name=XVH1 }
N 510 6520 490 6520 {lab=vchi_c}
C {devices/lab_pin.sym} 490 6520 0 0 {name=l263 sig_type=std_logic lab=vchi_c}
N 730 6520 750 6520 {lab=vchi_b}
C {devices/lab_pin.sym} 750 6520 0 1 {name=l264 sig_type=std_logic lab=vchi_b}
N 730 6540 750 6540 {lab=VDD}
C {devices/lab_pin.sym} 750 6540 0 1 {name=l265 sig_type=std_logic lab=VDD}
N 730 6560 750 6560 {lab=VSS}
C {devices/lab_pin.sym} 750 6560 0 1 {name=l266 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1040 6540 0 0 {name=XVH2 }
N 930 6520 910 6520 {lab=vchi_b}
C {devices/lab_pin.sym} 910 6520 0 0 {name=l267 sig_type=std_logic lab=vchi_b}
N 1150 6520 1170 6520 {lab=VC_HI}
C {devices/lab_pin.sym} 1170 6520 0 1 {name=l268 sig_type=std_logic lab=VC_HI}
N 1150 6540 1170 6540 {lab=VDD}
C {devices/lab_pin.sym} 1170 6540 0 1 {name=l269 sig_type=std_logic lab=VDD}
N 1150 6560 1170 6560 {lab=VSS}
C {devices/lab_pin.sym} 1170 6560 0 1 {name=l270 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 6800 0 0 {name=XVL1 }
N 90 6780 70 6780 {lab=vclo_c}
C {devices/lab_pin.sym} 70 6780 0 0 {name=l271 sig_type=std_logic lab=vclo_c}
N 310 6780 330 6780 {lab=vclo_b}
C {devices/lab_pin.sym} 330 6780 0 1 {name=l272 sig_type=std_logic lab=vclo_b}
N 310 6800 330 6800 {lab=VDD}
C {devices/lab_pin.sym} 330 6800 0 1 {name=l273 sig_type=std_logic lab=VDD}
N 310 6820 330 6820 {lab=VSS}
C {devices/lab_pin.sym} 330 6820 0 1 {name=l274 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 620 6800 0 0 {name=XVL2 }
N 510 6780 490 6780 {lab=vclo_b}
C {devices/lab_pin.sym} 490 6780 0 0 {name=l275 sig_type=std_logic lab=vclo_b}
N 730 6780 750 6780 {lab=VC_LO}
C {devices/lab_pin.sym} 750 6780 0 1 {name=l276 sig_type=std_logic lab=VC_LO}
N 730 6800 750 6800 {lab=VDD}
C {devices/lab_pin.sym} 750 6800 0 1 {name=l277 sig_type=std_logic lab=VDD}
N 730 6820 750 6820 {lab=VSS}
C {devices/lab_pin.sym} 750 6820 0 1 {name=l278 sig_type=std_logic lab=VSS}
C {decap_vco.sym} 1040 6800 0 0 {name=XDECV }
N 1150 6790 1170 6790 {lab=VDDV}
C {devices/lab_pin.sym} 1170 6790 0 1 {name=l279 sig_type=std_logic lab=VDDV}
N 1150 6810 1170 6810 {lab=VSS}
C {devices/lab_pin.sym} 1170 6810 0 1 {name=l280 sig_type=std_logic lab=VSS}
C {pll_core_r5.sym} 200 7060 0 0 {name=XPLL }
N 90 7000 70 7000 {lab=refck}
C {devices/lab_pin.sym} 70 7000 0 0 {name=l281 sig_type=std_logic lab=refck}
N 90 7020 70 7020 {lab=ck_div}
C {devices/lab_pin.sym} 70 7020 0 0 {name=l282 sig_type=std_logic lab=ck_div}
N 90 7040 70 7040 {lab=i_cp}
C {devices/lab_pin.sym} 70 7040 0 0 {name=l283 sig_type=std_logic lab=i_cp}
N 90 7060 70 7060 {lab=icp2_c}
C {devices/lab_pin.sym} 70 7060 0 0 {name=l284 sig_type=std_logic lab=icp2_c}
N 310 7000 330 7000 {lab=VDDV}
C {devices/lab_pin.sym} 330 7000 0 1 {name=l285 sig_type=std_logic lab=VDDV}
N 310 7020 330 7020 {lab=vbp}
C {devices/lab_pin.sym} 330 7020 0 1 {name=l286 sig_type=std_logic lab=vbp}
N 310 7040 330 7040 {lab=fs}
C {devices/lab_pin.sym} 330 7040 0 1 {name=l287 sig_type=std_logic lab=fs}
N 310 7060 330 7060 {lab=fb}
C {devices/lab_pin.sym} 330 7060 0 1 {name=l288 sig_type=std_logic lab=fb}
N 310 7080 330 7080 {lab=refck_a}
C {devices/lab_pin.sym} 330 7080 0 1 {name=l289 sig_type=std_logic lab=refck_a}
N 310 7100 330 7100 {lab=VDD}
C {devices/lab_pin.sym} 330 7100 0 1 {name=l290 sig_type=std_logic lab=VDD}
N 310 7120 330 7120 {lab=VSS}
C {devices/lab_pin.sym} 330 7120 0 1 {name=l291 sig_type=std_logic lab=VSS}
C {lna_nc_r5.sym} 200 7320 0 0 {name=XLNA }
N 90 7290 70 7290 {lab=RFIN}
C {devices/lab_pin.sym} 70 7290 0 0 {name=l292 sig_type=std_logic lab=RFIN}
N 90 7310 70 7310 {lab=i_lna}
C {devices/lab_pin.sym} 70 7310 0 0 {name=l293 sig_type=std_logic lab=i_lna}
N 310 7290 330 7290 {lab=lna_p}
C {devices/lab_pin.sym} 330 7290 0 1 {name=l294 sig_type=std_logic lab=lna_p}
N 310 7310 330 7310 {lab=lna_n}
C {devices/lab_pin.sym} 330 7310 0 1 {name=l295 sig_type=std_logic lab=lna_n}
N 310 7330 330 7330 {lab=VDD}
C {devices/lab_pin.sym} 330 7330 0 1 {name=l296 sig_type=std_logic lab=VDD}
N 310 7350 330 7350 {lab=VSS}
C {devices/lab_pin.sym} 330 7350 0 1 {name=l297 sig_type=std_logic lab=VSS}
C {rf_gm.sym} 620 7320 0 0 {name=XRFGM }
N 510 7290 490 7290 {lab=lna_p}
C {devices/lab_pin.sym} 490 7290 0 0 {name=l298 sig_type=std_logic lab=lna_p}
N 510 7310 490 7310 {lab=lna_n}
C {devices/lab_pin.sym} 490 7310 0 0 {name=l299 sig_type=std_logic lab=lna_n}
N 510 7330 490 7330 {lab=i_gm}
C {devices/lab_pin.sym} 490 7330 0 0 {name=l300 sig_type=std_logic lab=i_gm}
N 730 7290 750 7290 {lab=gm_p}
C {devices/lab_pin.sym} 750 7290 0 1 {name=l301 sig_type=std_logic lab=gm_p}
N 730 7310 750 7310 {lab=gm_n}
C {devices/lab_pin.sym} 750 7310 0 1 {name=l302 sig_type=std_logic lab=gm_n}
N 730 7330 750 7330 {lab=VDD}
C {devices/lab_pin.sym} 750 7330 0 1 {name=l303 sig_type=std_logic lab=VDD}
N 730 7350 750 7350 {lab=VSS}
C {devices/lab_pin.sym} 750 7350 0 1 {name=l304 sig_type=std_logic lab=VSS}
C {pmix_iq.sym} 1040 7320 0 0 {name=XPMIX }
N 930 7230 910 7230 {lab=gm_p}
C {devices/lab_pin.sym} 910 7230 0 0 {name=l305 sig_type=std_logic lab=gm_p}
N 930 7250 910 7250 {lab=gm_n}
C {devices/lab_pin.sym} 910 7250 0 0 {name=l306 sig_type=std_logic lab=gm_n}
N 930 7270 910 7270 {lab=p0}
C {devices/lab_pin.sym} 910 7270 0 0 {name=l307 sig_type=std_logic lab=p0}
N 930 7290 910 7290 {lab=p1}
C {devices/lab_pin.sym} 910 7290 0 0 {name=l308 sig_type=std_logic lab=p1}
N 930 7310 910 7310 {lab=p2}
C {devices/lab_pin.sym} 910 7310 0 0 {name=l309 sig_type=std_logic lab=p2}
N 930 7330 910 7330 {lab=p3}
C {devices/lab_pin.sym} 910 7330 0 0 {name=l310 sig_type=std_logic lab=p3}
N 930 7350 910 7350 {lab=p4}
C {devices/lab_pin.sym} 910 7350 0 0 {name=l311 sig_type=std_logic lab=p4}
N 930 7370 910 7370 {lab=p5}
C {devices/lab_pin.sym} 910 7370 0 0 {name=l312 sig_type=std_logic lab=p5}
N 930 7390 910 7390 {lab=p6}
C {devices/lab_pin.sym} 910 7390 0 0 {name=l313 sig_type=std_logic lab=p6}
N 930 7410 910 7410 {lab=p7}
C {devices/lab_pin.sym} 910 7410 0 0 {name=l314 sig_type=std_logic lab=p7}
N 1150 7230 1170 7230 {lab=mix_ip}
C {devices/lab_pin.sym} 1170 7230 0 1 {name=l315 sig_type=std_logic lab=mix_ip}
N 1150 7250 1170 7250 {lab=mix_in}
C {devices/lab_pin.sym} 1170 7250 0 1 {name=l316 sig_type=std_logic lab=mix_in}
N 1150 7270 1170 7270 {lab=mix_qp}
C {devices/lab_pin.sym} 1170 7270 0 1 {name=l317 sig_type=std_logic lab=mix_qp}
N 1150 7290 1170 7290 {lab=mix_qn}
C {devices/lab_pin.sym} 1170 7290 0 1 {name=l318 sig_type=std_logic lab=mix_qn}
N 1150 7310 1170 7310 {lab=VDD}
C {devices/lab_pin.sym} 1170 7310 0 1 {name=l319 sig_type=std_logic lab=VDD}
N 1150 7330 1170 7330 {lab=VSS}
C {devices/lab_pin.sym} 1170 7330 0 1 {name=l320 sig_type=std_logic lab=VSS}
C {tia_if.sym} 200 7580 0 0 {name=XTIA_I }
N 90 7550 70 7550 {lab=mix_ip}
C {devices/lab_pin.sym} 70 7550 0 0 {name=l321 sig_type=std_logic lab=mix_ip}
N 90 7570 70 7570 {lab=mix_in}
C {devices/lab_pin.sym} 70 7570 0 0 {name=l322 sig_type=std_logic lab=mix_in}
N 90 7590 70 7590 {lab=i_tiai}
C {devices/lab_pin.sym} 70 7590 0 0 {name=l323 sig_type=std_logic lab=i_tiai}
N 90 7610 70 7610 {lab=vcm_bg}
C {devices/lab_pin.sym} 70 7610 0 0 {name=l324 sig_type=std_logic lab=vcm_bg}
N 310 7550 330 7550 {lab=tia_ip}
C {devices/lab_pin.sym} 330 7550 0 1 {name=l325 sig_type=std_logic lab=tia_ip}
N 310 7570 330 7570 {lab=tia_in}
C {devices/lab_pin.sym} 330 7570 0 1 {name=l326 sig_type=std_logic lab=tia_in}
N 310 7590 330 7590 {lab=VDD}
C {devices/lab_pin.sym} 330 7590 0 1 {name=l327 sig_type=std_logic lab=VDD}
N 310 7610 330 7610 {lab=VSS}
C {devices/lab_pin.sym} 330 7610 0 1 {name=l328 sig_type=std_logic lab=VSS}
C {tia_if.sym} 620 7580 0 0 {name=XTIA_Q }
N 510 7550 490 7550 {lab=mix_qp}
C {devices/lab_pin.sym} 490 7550 0 0 {name=l329 sig_type=std_logic lab=mix_qp}
N 510 7570 490 7570 {lab=mix_qn}
C {devices/lab_pin.sym} 490 7570 0 0 {name=l330 sig_type=std_logic lab=mix_qn}
N 510 7590 490 7590 {lab=i_tiaq}
C {devices/lab_pin.sym} 490 7590 0 0 {name=l331 sig_type=std_logic lab=i_tiaq}
N 510 7610 490 7610 {lab=vcm_bg}
C {devices/lab_pin.sym} 490 7610 0 0 {name=l332 sig_type=std_logic lab=vcm_bg}
N 730 7550 750 7550 {lab=tia_qp}
C {devices/lab_pin.sym} 750 7550 0 1 {name=l333 sig_type=std_logic lab=tia_qp}
N 730 7570 750 7570 {lab=tia_qn}
C {devices/lab_pin.sym} 750 7570 0 1 {name=l334 sig_type=std_logic lab=tia_qn}
N 730 7590 750 7590 {lab=VDD}
C {devices/lab_pin.sym} 750 7590 0 1 {name=l335 sig_type=std_logic lab=VDD}
N 730 7610 750 7610 {lab=VSS}
C {devices/lab_pin.sym} 750 7610 0 1 {name=l336 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 7840 0 0 {name=RGM_H W=1u L=38u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 7870 200 7890 {lab=vcm_gm}
C {devices/lab_pin.sym} 200 7890 0 0 {name=l337 sig_type=std_logic lab=vcm_gm}
N 200 7810 200 7790 {lab=VDD}
C {devices/lab_pin.sym} 200 7790 0 0 {name=l338 sig_type=std_logic lab=VDD}
N 180 7840 160 7840 {lab=VSS}
C {devices/lab_pin.sym} 160 7840 0 0 {name=l339 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 620 7840 0 0 {name=RGM_L W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 620 7870 620 7890 {lab=VSS}
C {devices/lab_pin.sym} 620 7890 0 0 {name=l340 sig_type=std_logic lab=VSS}
N 620 7810 620 7790 {lab=vcm_gm}
C {devices/lab_pin.sym} 620 7790 0 0 {name=l341 sig_type=std_logic lab=vcm_gm}
N 600 7840 580 7840 {lab=VSS}
C {devices/lab_pin.sym} 580 7840 0 0 {name=l342 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1040 7840 0 0 {name=CGM_V W=35e-6 L=35e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1040 7810 1040 7790 {lab=vcm_gm}
C {devices/lab_pin.sym} 1040 7790 0 0 {name=l343 sig_type=std_logic lab=vcm_gm}
N 1040 7870 1040 7890 {lab=VSS}
C {devices/lab_pin.sym} 1040 7890 0 0 {name=l344 sig_type=std_logic lab=VSS}
C {gm_master_r5.sym} 200 8100 0 0 {name=XGM }
N 90 8060 70 8060 {lab=refck_a}
C {devices/lab_pin.sym} 70 8060 0 0 {name=l345 sig_type=std_logic lab=refck_a}
N 90 8080 70 8080 {lab=i_cbpf}
C {devices/lab_pin.sym} 70 8080 0 0 {name=l346 sig_type=std_logic lab=i_cbpf}
N 90 8100 70 8100 {lab=vcm_gm}
C {devices/lab_pin.sym} 70 8100 0 0 {name=l347 sig_type=std_logic lab=vcm_gm}
N 90 8120 70 8120 {lab=bwk_c}
C {devices/lab_pin.sym} 70 8120 0 0 {name=l348 sig_type=std_logic lab=bwk_c}
N 90 8140 70 8140 {lab=bwn_c}
C {devices/lab_pin.sym} 70 8140 0 0 {name=l349 sig_type=std_logic lab=bwn_c}
N 310 8060 330 8060 {lab=vtn}
C {devices/lab_pin.sym} 330 8060 0 1 {name=l350 sig_type=std_logic lab=vtn}
N 310 8080 330 8080 {lab=VDD}
C {devices/lab_pin.sym} 330 8080 0 1 {name=l351 sig_type=std_logic lab=VDD}
N 310 8100 330 8100 {lab=VSS}
C {devices/lab_pin.sym} 330 8100 0 1 {name=l352 sig_type=std_logic lab=VSS}
C {if_complex_r5.sym} 620 8100 0 0 {name=XIF }
N 510 7990 490 7990 {lab=tia_ip}
C {devices/lab_pin.sym} 490 7990 0 0 {name=l353 sig_type=std_logic lab=tia_ip}
N 510 8010 490 8010 {lab=tia_in}
C {devices/lab_pin.sym} 490 8010 0 0 {name=l354 sig_type=std_logic lab=tia_in}
N 510 8030 490 8030 {lab=tia_qp}
C {devices/lab_pin.sym} 490 8030 0 0 {name=l355 sig_type=std_logic lab=tia_qp}
N 510 8050 490 8050 {lab=tia_qn}
C {devices/lab_pin.sym} 490 8050 0 0 {name=l356 sig_type=std_logic lab=tia_qn}
N 510 8070 490 8070 {lab=ig1a_c}
C {devices/lab_pin.sym} 490 8070 0 0 {name=l357 sig_type=std_logic lab=ig1a_c}
N 510 8090 490 8090 {lab=ig1b_c}
C {devices/lab_pin.sym} 490 8090 0 0 {name=l358 sig_type=std_logic lab=ig1b_c}
N 510 8110 490 8110 {lab=ig2a_c}
C {devices/lab_pin.sym} 490 8110 0 0 {name=l359 sig_type=std_logic lab=ig2a_c}
N 510 8130 490 8130 {lab=ig2b_c}
C {devices/lab_pin.sym} 490 8130 0 0 {name=l360 sig_type=std_logic lab=ig2b_c}
N 510 8150 490 8150 {lab=ig3a_c}
C {devices/lab_pin.sym} 490 8150 0 0 {name=l361 sig_type=std_logic lab=ig3a_c}
N 510 8170 490 8170 {lab=ig3b_c}
C {devices/lab_pin.sym} 490 8170 0 0 {name=l362 sig_type=std_logic lab=ig3b_c}
N 510 8190 490 8190 {lab=i_vga}
C {devices/lab_pin.sym} 490 8190 0 0 {name=l363 sig_type=std_logic lab=i_vga}
N 510 8210 490 8210 {lab=vtn}
C {devices/lab_pin.sym} 490 8210 0 0 {name=l364 sig_type=std_logic lab=vtn}
N 730 7990 750 7990 {lab=aip}
C {devices/lab_pin.sym} 750 7990 0 1 {name=l365 sig_type=std_logic lab=aip}
N 730 8010 750 8010 {lab=ain}
C {devices/lab_pin.sym} 750 8010 0 1 {name=l366 sig_type=std_logic lab=ain}
N 730 8030 750 8030 {lab=aqp}
C {devices/lab_pin.sym} 750 8030 0 1 {name=l367 sig_type=std_logic lab=aqp}
N 730 8050 750 8050 {lab=aqn}
C {devices/lab_pin.sym} 750 8050 0 1 {name=l368 sig_type=std_logic lab=aqn}
N 730 8070 750 8070 {lab=VDD}
C {devices/lab_pin.sym} 750 8070 0 1 {name=l369 sig_type=std_logic lab=VDD}
N 730 8090 750 8090 {lab=VSS}
C {devices/lab_pin.sym} 750 8090 0 1 {name=l370 sig_type=std_logic lab=VSS}
C {adc2b_r5.sym} 200 8360 0 0 {name=XADI }
N 90 8330 70 8330 {lab=aip}
C {devices/lab_pin.sym} 70 8330 0 0 {name=l371 sig_type=std_logic lab=aip}
N 90 8350 70 8350 {lab=ain}
C {devices/lab_pin.sym} 70 8350 0 0 {name=l372 sig_type=std_logic lab=ain}
N 90 8370 70 8370 {lab=fs}
C {devices/lab_pin.sym} 70 8370 0 0 {name=l373 sig_type=std_logic lab=fs}
N 90 8390 70 8390 {lab=i_ai}
C {devices/lab_pin.sym} 70 8390 0 0 {name=l374 sig_type=std_logic lab=i_ai}
N 310 8330 330 8330 {lab=I_SIGN}
C {devices/lab_pin.sym} 330 8330 0 1 {name=l375 sig_type=std_logic lab=I_SIGN}
N 310 8350 330 8350 {lab=I_MAG}
C {devices/lab_pin.sym} 330 8350 0 1 {name=l376 sig_type=std_logic lab=I_MAG}
N 310 8370 330 8370 {lab=VDD}
C {devices/lab_pin.sym} 330 8370 0 1 {name=l377 sig_type=std_logic lab=VDD}
N 310 8390 330 8390 {lab=VSS}
C {devices/lab_pin.sym} 330 8390 0 1 {name=l378 sig_type=std_logic lab=VSS}
C {adc2b_r5.sym} 620 8360 0 0 {name=XADQ }
N 510 8330 490 8330 {lab=aqp}
C {devices/lab_pin.sym} 490 8330 0 0 {name=l379 sig_type=std_logic lab=aqp}
N 510 8350 490 8350 {lab=aqn}
C {devices/lab_pin.sym} 490 8350 0 0 {name=l380 sig_type=std_logic lab=aqn}
N 510 8370 490 8370 {lab=fs}
C {devices/lab_pin.sym} 490 8370 0 0 {name=l381 sig_type=std_logic lab=fs}
N 510 8390 490 8390 {lab=i_aq}
C {devices/lab_pin.sym} 490 8390 0 0 {name=l382 sig_type=std_logic lab=i_aq}
N 730 8330 750 8330 {lab=Q_SIGN}
C {devices/lab_pin.sym} 750 8330 0 1 {name=l383 sig_type=std_logic lab=Q_SIGN}
N 730 8350 750 8350 {lab=Q_MAG}
C {devices/lab_pin.sym} 750 8350 0 1 {name=l384 sig_type=std_logic lab=Q_MAG}
N 730 8370 750 8370 {lab=VDD}
C {devices/lab_pin.sym} 750 8370 0 1 {name=l385 sig_type=std_logic lab=VDD}
N 730 8390 750 8390 {lab=VSS}
C {devices/lab_pin.sym} 750 8390 0 1 {name=l386 sig_type=std_logic lab=VSS}
C {inv_lo2.sym} 1040 8360 0 0 {name=XCKO1 }
N 930 8340 910 8340 {lab=fs}
C {devices/lab_pin.sym} 910 8340 0 0 {name=l387 sig_type=std_logic lab=fs}
N 1150 8340 1170 8340 {lab=fsb}
C {devices/lab_pin.sym} 1170 8340 0 1 {name=l388 sig_type=std_logic lab=fsb}
N 1150 8360 1170 8360 {lab=VDD}
C {devices/lab_pin.sym} 1170 8360 0 1 {name=l389 sig_type=std_logic lab=VDD}
N 1150 8380 1170 8380 {lab=VSS}
C {devices/lab_pin.sym} 1170 8380 0 1 {name=l390 sig_type=std_logic lab=VSS}
C {inv_lo2.sym} 200 8620 0 0 {name=XCKO2 }
N 90 8600 70 8600 {lab=fsb}
C {devices/lab_pin.sym} 70 8600 0 0 {name=l391 sig_type=std_logic lab=fsb}
N 310 8600 330 8600 {lab=CLKOUT}
C {devices/lab_pin.sym} 330 8600 0 1 {name=l392 sig_type=std_logic lab=CLKOUT}
N 310 8620 330 8620 {lab=VDD}
C {devices/lab_pin.sym} 330 8620 0 1 {name=l393 sig_type=std_logic lab=VDD}
N 310 8640 330 8640 {lab=VSS}
C {devices/lab_pin.sym} 330 8640 0 1 {name=l394 sig_type=std_logic lab=VSS}
C {afc_dac_r5.sym} 620 8620 0 0 {name=XAFC }
N 510 8550 490 8550 {lab=afc0_c}
C {devices/lab_pin.sym} 490 8550 0 0 {name=l395 sig_type=std_logic lab=afc0_c}
N 510 8570 490 8570 {lab=afc1_c}
C {devices/lab_pin.sym} 490 8570 0 0 {name=l396 sig_type=std_logic lab=afc1_c}
N 510 8590 490 8590 {lab=afc2_c}
C {devices/lab_pin.sym} 490 8590 0 0 {name=l397 sig_type=std_logic lab=afc2_c}
N 510 8610 490 8610 {lab=afc3_c}
C {devices/lab_pin.sym} 490 8610 0 0 {name=l398 sig_type=std_logic lab=afc3_c}
N 510 8630 490 8630 {lab=afc4_c}
C {devices/lab_pin.sym} 490 8630 0 0 {name=l399 sig_type=std_logic lab=afc4_c}
N 510 8650 490 8650 {lab=afc5_c}
C {devices/lab_pin.sym} 490 8650 0 0 {name=l400 sig_type=std_logic lab=afc5_c}
N 510 8670 490 8670 {lab=afc6_c}
C {devices/lab_pin.sym} 490 8670 0 0 {name=l401 sig_type=std_logic lab=afc6_c}
N 510 8690 490 8690 {lab=afc7_c}
C {devices/lab_pin.sym} 490 8690 0 0 {name=l402 sig_type=std_logic lab=afc7_c}
N 730 8550 750 8550 {lab=AFCOUT}
C {devices/lab_pin.sym} 750 8550 0 1 {name=l403 sig_type=std_logic lab=AFCOUT}
N 730 8570 750 8570 {lab=VDD}
C {devices/lab_pin.sym} 750 8570 0 1 {name=l404 sig_type=std_logic lab=VDD}
N 730 8590 750 8590 {lab=VSS}
C {devices/lab_pin.sym} 750 8590 0 1 {name=l405 sig_type=std_logic lab=VSS}
C {decap.sym} 1040 8620 0 0 {name=XDEC }
N 1150 8610 1170 8610 {lab=VDD}
C {devices/lab_pin.sym} 1170 8610 0 1 {name=l406 sig_type=std_logic lab=VDD}
N 1150 8630 1170 8630 {lab=VSS}
C {devices/lab_pin.sym} 1170 8630 0 1 {name=l407 sig_type=std_logic lab=VSS}
C {test_r5.sym} 200 8970 0 0 {name=XTEST }
N 90 8770 70 8770 {lab=tia_ip}
C {devices/lab_pin.sym} 70 8770 0 0 {name=l408 sig_type=std_logic lab=tia_ip}
N 90 8790 70 8790 {lab=tia_in}
C {devices/lab_pin.sym} 70 8790 0 0 {name=l409 sig_type=std_logic lab=tia_in}
N 90 8810 70 8810 {lab=tia_qp}
C {devices/lab_pin.sym} 70 8810 0 0 {name=l410 sig_type=std_logic lab=tia_qp}
N 90 8830 70 8830 {lab=tia_qn}
C {devices/lab_pin.sym} 70 8830 0 0 {name=l411 sig_type=std_logic lab=tia_qn}
N 90 8850 70 8850 {lab=aip}
C {devices/lab_pin.sym} 70 8850 0 0 {name=l412 sig_type=std_logic lab=aip}
N 90 8870 70 8870 {lab=ain}
C {devices/lab_pin.sym} 70 8870 0 0 {name=l413 sig_type=std_logic lab=ain}
N 90 8890 70 8890 {lab=aqp}
C {devices/lab_pin.sym} 70 8890 0 0 {name=l414 sig_type=std_logic lab=aqp}
N 90 8910 70 8910 {lab=aqn}
C {devices/lab_pin.sym} 70 8910 0 0 {name=l415 sig_type=std_logic lab=aqn}
N 310 8770 330 8770 {lab=tl_ip}
C {devices/lab_pin.sym} 330 8770 0 1 {name=l416 sig_type=std_logic lab=tl_ip}
N 310 8790 330 8790 {lab=tl_in}
C {devices/lab_pin.sym} 330 8790 0 1 {name=l417 sig_type=std_logic lab=tl_in}
N 310 8810 330 8810 {lab=tl_qp}
C {devices/lab_pin.sym} 330 8810 0 1 {name=l418 sig_type=std_logic lab=tl_qp}
N 310 8830 330 8830 {lab=tl_qn}
C {devices/lab_pin.sym} 330 8830 0 1 {name=l419 sig_type=std_logic lab=tl_qn}
N 90 8930 70 8930 {lab=vcm_bg}
C {devices/lab_pin.sym} 70 8930 0 0 {name=l420 sig_type=std_logic lab=vcm_bg}
N 90 8950 70 8950 {lab=vtn}
C {devices/lab_pin.sym} 70 8950 0 0 {name=l421 sig_type=std_logic lab=vtn}
N 90 8970 70 8970 {lab=vcm_gm}
C {devices/lab_pin.sym} 70 8970 0 0 {name=l422 sig_type=std_logic lab=vcm_gm}
N 90 8990 70 8990 {lab=vmon}
C {devices/lab_pin.sym} 70 8990 0 0 {name=l423 sig_type=std_logic lab=vmon}
N 90 9010 70 9010 {lab=ta0_c}
C {devices/lab_pin.sym} 70 9010 0 0 {name=l424 sig_type=std_logic lab=ta0_c}
N 90 9030 70 9030 {lab=ta1_c}
C {devices/lab_pin.sym} 70 9030 0 0 {name=l425 sig_type=std_logic lab=ta1_c}
N 90 9050 70 9050 {lab=ta2_c}
C {devices/lab_pin.sym} 70 9050 0 0 {name=l426 sig_type=std_logic lab=ta2_c}
N 90 9070 70 9070 {lab=am0_c}
C {devices/lab_pin.sym} 70 9070 0 0 {name=l427 sig_type=std_logic lab=am0_c}
N 90 9090 70 9090 {lab=am1_c}
C {devices/lab_pin.sym} 70 9090 0 0 {name=l428 sig_type=std_logic lab=am1_c}
N 90 9110 70 9110 {lab=am2_c}
C {devices/lab_pin.sym} 70 9110 0 0 {name=l429 sig_type=std_logic lab=am2_c}
N 90 9130 70 9130 {lab=am3_c}
C {devices/lab_pin.sym} 70 9130 0 0 {name=l430 sig_type=std_logic lab=am3_c}
N 90 9150 70 9150 {lab=i_ts}
C {devices/lab_pin.sym} 70 9150 0 0 {name=l431 sig_type=std_logic lab=i_ts}
N 90 9170 70 9170 {lab=i_am}
C {devices/lab_pin.sym} 70 9170 0 0 {name=l432 sig_type=std_logic lab=i_am}
N 310 8850 330 8850 {lab=pp_ip}
C {devices/lab_pin.sym} 330 8850 0 1 {name=l433 sig_type=std_logic lab=pp_ip}
N 310 8870 330 8870 {lab=pp_in}
C {devices/lab_pin.sym} 330 8870 0 1 {name=l434 sig_type=std_logic lab=pp_in}
N 310 8890 330 8890 {lab=pp_qp}
C {devices/lab_pin.sym} 330 8890 0 1 {name=l435 sig_type=std_logic lab=pp_qp}
N 310 8910 330 8910 {lab=pp_qn}
C {devices/lab_pin.sym} 330 8910 0 1 {name=l436 sig_type=std_logic lab=pp_qn}
N 310 8930 330 8930 {lab=ATI}
C {devices/lab_pin.sym} 330 8930 0 1 {name=l437 sig_type=std_logic lab=ATI}
N 310 8950 330 8950 {lab=ATQ}
C {devices/lab_pin.sym} 330 8950 0 1 {name=l438 sig_type=std_logic lab=ATQ}
N 310 8970 330 8970 {lab=AMUX}
C {devices/lab_pin.sym} 330 8970 0 1 {name=l439 sig_type=std_logic lab=AMUX}
N 310 8990 330 8990 {lab=vbt}
C {devices/lab_pin.sym} 330 8990 0 1 {name=l440 sig_type=std_logic lab=vbt}
N 310 9010 330 9010 {lab=VDD}
C {devices/lab_pin.sym} 330 9010 0 1 {name=l441 sig_type=std_logic lab=VDD}
N 310 9030 330 9030 {lab=VSS}
C {devices/lab_pin.sym} 330 9030 0 1 {name=l442 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 620 8880 0 0 {name=RVBG W=1u L=100u model=ppolyf_u_1k spiceprefix=X m=1}
N 620 8910 620 8930 {lab=VBGT}
C {devices/lab_pin.sym} 620 8930 0 0 {name=l443 sig_type=std_logic lab=VBGT}
N 620 8850 620 8830 {lab=vbg_mon}
C {devices/lab_pin.sym} 620 8830 0 0 {name=l444 sig_type=std_logic lab=vbg_mon}
N 600 8880 580 8880 {lab=VSS}
C {devices/lab_pin.sym} 580 8880 0 0 {name=l445 sig_type=std_logic lab=VSS}
C {inv_lo2.sym} 1040 8880 0 0 {name=XFB1 }
N 930 8860 910 8860 {lab=fb}
C {devices/lab_pin.sym} 910 8860 0 0 {name=l446 sig_type=std_logic lab=fb}
N 1150 8860 1170 8860 {lab=FBT}
C {devices/lab_pin.sym} 1170 8860 0 1 {name=l447 sig_type=std_logic lab=FBT}
N 1150 8880 1170 8880 {lab=VDD}
C {devices/lab_pin.sym} 1170 8880 0 1 {name=l448 sig_type=std_logic lab=VDD}
N 1150 8900 1170 8900 {lab=VSS}
C {devices/lab_pin.sym} 1170 8900 0 1 {name=l449 sig_type=std_logic lab=VSS}
C {inv_lo2.sym} 200 9270 0 0 {name=XRF1 }
N 90 9250 70 9250 {lab=refck_a}
C {devices/lab_pin.sym} 70 9250 0 0 {name=l450 sig_type=std_logic lab=refck_a}
N 310 9250 330 9250 {lab=REFT}
C {devices/lab_pin.sym} 330 9250 0 1 {name=l451 sig_type=std_logic lab=REFT}
N 310 9270 330 9270 {lab=VDD}
C {devices/lab_pin.sym} 330 9270 0 1 {name=l452 sig_type=std_logic lab=VDD}
N 310 9290 330 9290 {lab=VSS}
C {devices/lab_pin.sym} 330 9290 0 1 {name=l453 sig_type=std_logic lab=VSS}
C {symbols/diode_nd2ps_03v3.sym} 620 9280 0 0 {name=DAFB model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 620 9250 620 9230 {lab=VSS}
C {devices/lab_pin.sym} 620 9230 0 0 {name=l454 sig_type=std_logic lab=VSS}
N 620 9310 620 9330 {lab=fb}
C {devices/lab_pin.sym} 620 9330 0 0 {name=l455 sig_type=std_logic lab=fb}
C {symbols/diode_nd2ps_03v3.sym} 1040 9280 0 0 {name=DARF model=diode_nd2ps_03v3 r_w=4u r_l=2u m=1}
N 1040 9250 1040 9230 {lab=VSS}
C {devices/lab_pin.sym} 1040 9230 0 0 {name=l456 sig_type=std_logic lab=VSS}
N 1040 9310 1040 9330 {lab=refck_a}
C {devices/lab_pin.sym} 1040 9330 0 0 {name=l457 sig_type=std_logic lab=refck_a}
C {devices/title.sym} 160 9890 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
