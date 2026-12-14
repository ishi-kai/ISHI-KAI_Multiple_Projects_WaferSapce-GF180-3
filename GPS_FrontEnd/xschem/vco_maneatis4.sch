v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {4-stage Maneatis Diff Ring VCO (785.664 MHz, 8-phase, Replica Bias, pushing < 5 MHz/V)} 100 80 0 0 0.6 0.6 {}
T {CDM protection on cross-domain B0/B1 + replica bias} 100 190 0 0 0.4 0.4 {layer=8}
T {4-stage differential ring (Stage 1->2->3->4, Stage 4 crossed to Stage 1)} 100 590 0 0 0.4 0.4 {layer=8}
T {4 symmetric diff-to-CMOS LO buffers -> P0..P7 (0, 45, 90, 135, 180, 225, 270, 315 deg)} 100 790 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=VBP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=IREF}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=B0}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=B1}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=P0}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=P1}
C {devices/opin.sym} -100 480 0 0 {name=p6 lab=P2}
C {devices/opin.sym} -100 510 0 0 {name=p7 lab=P3}
C {devices/opin.sym} -100 540 0 0 {name=p8 lab=P4}
C {devices/opin.sym} -100 570 0 0 {name=p9 lab=P5}
C {devices/opin.sym} -100 600 0 0 {name=p10 lab=P6}
C {devices/opin.sym} -100 630 0 0 {name=p11 lab=P7}
C {devices/opin.sym} -100 660 0 0 {name=p12 lab=CK_DIV}
C {devices/iopin.sym} -100 690 0 0 {name=p13 lab=VDD}
C {devices/iopin.sym} -100 720 0 0 {name=p14 lab=VSS}
C {cdm_clamp.sym} 200 300 0 0 {name=XCB0 }
N 90 280 70 280 {lab=B0}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=B0}
N 310 280 330 280 {lab=b0_i}
C {devices/lab_pin.sym} 330 280 0 1 {name=l2 sig_type=std_logic lab=b0_i}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {cdm_clamp.sym} 520 300 0 0 {name=XCB1 }
N 410 280 390 280 {lab=B1}
C {devices/lab_pin.sym} 390 280 0 0 {name=l5 sig_type=std_logic lab=B1}
N 630 280 650 280 {lab=b1_i}
C {devices/lab_pin.sym} 650 280 0 1 {name=l6 sig_type=std_logic lab=b1_i}
N 630 300 650 300 {lab=VDD}
C {devices/lab_pin.sym} 650 300 0 1 {name=l7 sig_type=std_logic lab=VDD}
N 630 320 650 320 {lab=VSS}
C {devices/lab_pin.sym} 650 320 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 840 300 0 0 {name=XIB0 }
N 730 280 710 280 {lab=b0_i}
C {devices/lab_pin.sym} 710 280 0 0 {name=l9 sig_type=std_logic lab=b0_i}
N 950 280 970 280 {lab=b0n}
C {devices/lab_pin.sym} 970 280 0 1 {name=l10 sig_type=std_logic lab=b0n}
N 950 300 970 300 {lab=VDD}
C {devices/lab_pin.sym} 970 300 0 1 {name=l11 sig_type=std_logic lab=VDD}
N 950 320 970 320 {lab=VSS}
C {devices/lab_pin.sym} 970 320 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1160 300 0 0 {name=XIB1 }
N 1050 280 1030 280 {lab=b1_i}
C {devices/lab_pin.sym} 1030 280 0 0 {name=l13 sig_type=std_logic lab=b1_i}
N 1270 280 1290 280 {lab=b1n}
C {devices/lab_pin.sym} 1290 280 0 1 {name=l14 sig_type=std_logic lab=b1n}
N 1270 300 1290 300 {lab=VDD}
C {devices/lab_pin.sym} 1290 300 0 1 {name=l15 sig_type=std_logic lab=VDD}
N 1270 320 1290 320 {lab=VSS}
C {devices/lab_pin.sym} 1290 320 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {vco_replica.sym} 200 500 0 0 {name=XREP }
N 90 480 70 480 {lab=VBP}
C {devices/lab_pin.sym} 70 480 0 0 {name=l17 sig_type=std_logic lab=VBP}
N 90 500 70 500 {lab=IREF}
C {devices/lab_pin.sym} 70 500 0 0 {name=l18 sig_type=std_logic lab=IREF}
N 310 480 330 480 {lab=vbn}
C {devices/lab_pin.sym} 330 480 0 1 {name=l19 sig_type=std_logic lab=vbn}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l21 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 500 0 0 {name=RDC_H W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 530 520 550 {lab=vdc_cap}
C {devices/lab_pin.sym} 520 550 0 0 {name=l22 sig_type=std_logic lab=vdc_cap}
N 520 470 520 450 {lab=VDD}
C {devices/lab_pin.sym} 520 450 0 0 {name=l23 sig_type=std_logic lab=VDD}
N 500 500 480 500 {lab=VSS}
C {devices/lab_pin.sym} 480 500 0 0 {name=l24 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 500 0 0 {name=RDC_L W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 530 840 550 {lab=VSS}
C {devices/lab_pin.sym} 840 550 0 0 {name=l25 sig_type=std_logic lab=VSS}
N 840 470 840 450 {lab=vdc_cap}
C {devices/lab_pin.sym} 840 450 0 0 {name=l26 sig_type=std_logic lab=vdc_cap}
N 820 500 800 500 {lab=VSS}
C {devices/lab_pin.sym} 800 500 0 0 {name=l27 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 500 0 0 {name=CDC W=15e-6 L=15e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 470 1160 450 {lab=vdc_cap}
C {devices/lab_pin.sym} 1160 450 0 0 {name=l28 sig_type=std_logic lab=vdc_cap}
N 1160 530 1160 550 {lab=VSS}
C {devices/lab_pin.sym} 1160 550 0 0 {name=l29 sig_type=std_logic lab=VSS}
C {maneatis_cell.sym} 200 700 0 0 {name=XS1 }
N 90 640 70 640 {lab=o4n}
C {devices/lab_pin.sym} 70 640 0 0 {name=l30 sig_type=std_logic lab=o4n}
N 90 660 70 660 {lab=o4p}
C {devices/lab_pin.sym} 70 660 0 0 {name=l31 sig_type=std_logic lab=o4p}
N 90 680 70 680 {lab=VBP}
C {devices/lab_pin.sym} 70 680 0 0 {name=l32 sig_type=std_logic lab=VBP}
N 90 700 70 700 {lab=vbn}
C {devices/lab_pin.sym} 70 700 0 0 {name=l33 sig_type=std_logic lab=vbn}
N 90 720 70 720 {lab=b0n}
C {devices/lab_pin.sym} 70 720 0 0 {name=l34 sig_type=std_logic lab=b0n}
N 90 740 70 740 {lab=b1n}
C {devices/lab_pin.sym} 70 740 0 0 {name=l35 sig_type=std_logic lab=b1n}
N 90 760 70 760 {lab=vdc_cap}
C {devices/lab_pin.sym} 70 760 0 0 {name=l36 sig_type=std_logic lab=vdc_cap}
N 310 640 330 640 {lab=o1p}
C {devices/lab_pin.sym} 330 640 0 1 {name=l37 sig_type=std_logic lab=o1p}
N 310 660 330 660 {lab=o1n}
C {devices/lab_pin.sym} 330 660 0 1 {name=l38 sig_type=std_logic lab=o1n}
N 310 680 330 680 {lab=VDD}
C {devices/lab_pin.sym} 330 680 0 1 {name=l39 sig_type=std_logic lab=VDD}
N 310 700 330 700 {lab=VSS}
C {devices/lab_pin.sym} 330 700 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {maneatis_cell.sym} 520 700 0 0 {name=XS2 }
N 410 640 390 640 {lab=o1p}
C {devices/lab_pin.sym} 390 640 0 0 {name=l41 sig_type=std_logic lab=o1p}
N 410 660 390 660 {lab=o1n}
C {devices/lab_pin.sym} 390 660 0 0 {name=l42 sig_type=std_logic lab=o1n}
N 410 680 390 680 {lab=VBP}
C {devices/lab_pin.sym} 390 680 0 0 {name=l43 sig_type=std_logic lab=VBP}
N 410 700 390 700 {lab=vbn}
C {devices/lab_pin.sym} 390 700 0 0 {name=l44 sig_type=std_logic lab=vbn}
N 410 720 390 720 {lab=b0n}
C {devices/lab_pin.sym} 390 720 0 0 {name=l45 sig_type=std_logic lab=b0n}
N 410 740 390 740 {lab=b1n}
C {devices/lab_pin.sym} 390 740 0 0 {name=l46 sig_type=std_logic lab=b1n}
N 410 760 390 760 {lab=vdc_cap}
C {devices/lab_pin.sym} 390 760 0 0 {name=l47 sig_type=std_logic lab=vdc_cap}
N 630 640 650 640 {lab=o2p}
C {devices/lab_pin.sym} 650 640 0 1 {name=l48 sig_type=std_logic lab=o2p}
N 630 660 650 660 {lab=o2n}
C {devices/lab_pin.sym} 650 660 0 1 {name=l49 sig_type=std_logic lab=o2n}
N 630 680 650 680 {lab=VDD}
C {devices/lab_pin.sym} 650 680 0 1 {name=l50 sig_type=std_logic lab=VDD}
N 630 700 650 700 {lab=VSS}
C {devices/lab_pin.sym} 650 700 0 1 {name=l51 sig_type=std_logic lab=VSS}
C {maneatis_cell.sym} 840 700 0 0 {name=XS3 }
N 730 640 710 640 {lab=o2p}
C {devices/lab_pin.sym} 710 640 0 0 {name=l52 sig_type=std_logic lab=o2p}
N 730 660 710 660 {lab=o2n}
C {devices/lab_pin.sym} 710 660 0 0 {name=l53 sig_type=std_logic lab=o2n}
N 730 680 710 680 {lab=VBP}
C {devices/lab_pin.sym} 710 680 0 0 {name=l54 sig_type=std_logic lab=VBP}
N 730 700 710 700 {lab=vbn}
C {devices/lab_pin.sym} 710 700 0 0 {name=l55 sig_type=std_logic lab=vbn}
N 730 720 710 720 {lab=b0n}
C {devices/lab_pin.sym} 710 720 0 0 {name=l56 sig_type=std_logic lab=b0n}
N 730 740 710 740 {lab=b1n}
C {devices/lab_pin.sym} 710 740 0 0 {name=l57 sig_type=std_logic lab=b1n}
N 730 760 710 760 {lab=vdc_cap}
C {devices/lab_pin.sym} 710 760 0 0 {name=l58 sig_type=std_logic lab=vdc_cap}
N 950 640 970 640 {lab=o3p}
C {devices/lab_pin.sym} 970 640 0 1 {name=l59 sig_type=std_logic lab=o3p}
N 950 660 970 660 {lab=o3n}
C {devices/lab_pin.sym} 970 660 0 1 {name=l60 sig_type=std_logic lab=o3n}
N 950 680 970 680 {lab=VDD}
C {devices/lab_pin.sym} 970 680 0 1 {name=l61 sig_type=std_logic lab=VDD}
N 950 700 970 700 {lab=VSS}
C {devices/lab_pin.sym} 970 700 0 1 {name=l62 sig_type=std_logic lab=VSS}
C {maneatis_cell.sym} 1160 700 0 0 {name=XS4 }
N 1050 640 1030 640 {lab=o3p}
C {devices/lab_pin.sym} 1030 640 0 0 {name=l63 sig_type=std_logic lab=o3p}
N 1050 660 1030 660 {lab=o3n}
C {devices/lab_pin.sym} 1030 660 0 0 {name=l64 sig_type=std_logic lab=o3n}
N 1050 680 1030 680 {lab=VBP}
C {devices/lab_pin.sym} 1030 680 0 0 {name=l65 sig_type=std_logic lab=VBP}
N 1050 700 1030 700 {lab=vbn}
C {devices/lab_pin.sym} 1030 700 0 0 {name=l66 sig_type=std_logic lab=vbn}
N 1050 720 1030 720 {lab=b0n}
C {devices/lab_pin.sym} 1030 720 0 0 {name=l67 sig_type=std_logic lab=b0n}
N 1050 740 1030 740 {lab=b1n}
C {devices/lab_pin.sym} 1030 740 0 0 {name=l68 sig_type=std_logic lab=b1n}
N 1050 760 1030 760 {lab=vdc_cap}
C {devices/lab_pin.sym} 1030 760 0 0 {name=l69 sig_type=std_logic lab=vdc_cap}
N 1270 640 1290 640 {lab=o4p}
C {devices/lab_pin.sym} 1290 640 0 1 {name=l70 sig_type=std_logic lab=o4p}
N 1270 660 1290 660 {lab=o4n}
C {devices/lab_pin.sym} 1290 660 0 1 {name=l71 sig_type=std_logic lab=o4n}
N 1270 680 1290 680 {lab=VDD}
C {devices/lab_pin.sym} 1290 680 0 1 {name=l72 sig_type=std_logic lab=VDD}
N 1270 700 1290 700 {lab=VSS}
C {devices/lab_pin.sym} 1290 700 0 1 {name=l73 sig_type=std_logic lab=VSS}
C {lo_diff2se.sym} 200 900 0 0 {name=XB1 }
N 90 860 70 860 {lab=o1p}
C {devices/lab_pin.sym} 70 860 0 0 {name=l74 sig_type=std_logic lab=o1p}
N 90 880 70 880 {lab=o1n}
C {devices/lab_pin.sym} 70 880 0 0 {name=l75 sig_type=std_logic lab=o1n}
N 90 900 70 900 {lab=vbn}
C {devices/lab_pin.sym} 70 900 0 0 {name=l76 sig_type=std_logic lab=vbn}
N 310 860 330 860 {lab=P0}
C {devices/lab_pin.sym} 330 860 0 1 {name=l77 sig_type=std_logic lab=P0}
N 310 880 330 880 {lab=P4}
C {devices/lab_pin.sym} 330 880 0 1 {name=l78 sig_type=std_logic lab=P4}
N 310 900 330 900 {lab=CK_DIV}
C {devices/lab_pin.sym} 330 900 0 1 {name=l79 sig_type=std_logic lab=CK_DIV}
N 310 920 330 920 {lab=VDD}
C {devices/lab_pin.sym} 330 920 0 1 {name=l80 sig_type=std_logic lab=VDD}
N 310 940 330 940 {lab=VSS}
C {devices/lab_pin.sym} 330 940 0 1 {name=l81 sig_type=std_logic lab=VSS}
C {lo_diff2se.sym} 520 900 0 0 {name=XB2 }
N 410 860 390 860 {lab=o2p}
C {devices/lab_pin.sym} 390 860 0 0 {name=l82 sig_type=std_logic lab=o2p}
N 410 880 390 880 {lab=o2n}
C {devices/lab_pin.sym} 390 880 0 0 {name=l83 sig_type=std_logic lab=o2n}
N 410 900 390 900 {lab=vbn}
C {devices/lab_pin.sym} 390 900 0 0 {name=l84 sig_type=std_logic lab=vbn}
N 630 860 650 860 {lab=P1}
C {devices/lab_pin.sym} 650 860 0 1 {name=l85 sig_type=std_logic lab=P1}
N 630 880 650 880 {lab=P5}
C {devices/lab_pin.sym} 650 880 0 1 {name=l86 sig_type=std_logic lab=P5}
N 630 900 650 900 {lab=ckd_2}
C {devices/lab_pin.sym} 650 900 0 1 {name=l87 sig_type=std_logic lab=ckd_2}
N 630 920 650 920 {lab=VDD}
C {devices/lab_pin.sym} 650 920 0 1 {name=l88 sig_type=std_logic lab=VDD}
N 630 940 650 940 {lab=VSS}
C {devices/lab_pin.sym} 650 940 0 1 {name=l89 sig_type=std_logic lab=VSS}
C {lo_diff2se.sym} 840 900 0 0 {name=XB3 }
N 730 860 710 860 {lab=o3p}
C {devices/lab_pin.sym} 710 860 0 0 {name=l90 sig_type=std_logic lab=o3p}
N 730 880 710 880 {lab=o3n}
C {devices/lab_pin.sym} 710 880 0 0 {name=l91 sig_type=std_logic lab=o3n}
N 730 900 710 900 {lab=vbn}
C {devices/lab_pin.sym} 710 900 0 0 {name=l92 sig_type=std_logic lab=vbn}
N 950 860 970 860 {lab=P2}
C {devices/lab_pin.sym} 970 860 0 1 {name=l93 sig_type=std_logic lab=P2}
N 950 880 970 880 {lab=P6}
C {devices/lab_pin.sym} 970 880 0 1 {name=l94 sig_type=std_logic lab=P6}
N 950 900 970 900 {lab=ckd_3}
C {devices/lab_pin.sym} 970 900 0 1 {name=l95 sig_type=std_logic lab=ckd_3}
N 950 920 970 920 {lab=VDD}
C {devices/lab_pin.sym} 970 920 0 1 {name=l96 sig_type=std_logic lab=VDD}
N 950 940 970 940 {lab=VSS}
C {devices/lab_pin.sym} 970 940 0 1 {name=l97 sig_type=std_logic lab=VSS}
C {lo_diff2se.sym} 1160 900 0 0 {name=XB4 }
N 1050 860 1030 860 {lab=o4p}
C {devices/lab_pin.sym} 1030 860 0 0 {name=l98 sig_type=std_logic lab=o4p}
N 1050 880 1030 880 {lab=o4n}
C {devices/lab_pin.sym} 1030 880 0 0 {name=l99 sig_type=std_logic lab=o4n}
N 1050 900 1030 900 {lab=vbn}
C {devices/lab_pin.sym} 1030 900 0 0 {name=l100 sig_type=std_logic lab=vbn}
N 1270 860 1290 860 {lab=P3}
C {devices/lab_pin.sym} 1290 860 0 1 {name=l101 sig_type=std_logic lab=P3}
N 1270 880 1290 880 {lab=P7}
C {devices/lab_pin.sym} 1290 880 0 1 {name=l102 sig_type=std_logic lab=P7}
N 1270 900 1290 900 {lab=ckd_4}
C {devices/lab_pin.sym} 1290 900 0 1 {name=l103 sig_type=std_logic lab=ckd_4}
N 1270 920 1290 920 {lab=VDD}
C {devices/lab_pin.sym} 1290 920 0 1 {name=l104 sig_type=std_logic lab=VDD}
N 1270 940 1290 940 {lab=VSS}
C {devices/lab_pin.sym} 1290 940 0 1 {name=l105 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1420 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
