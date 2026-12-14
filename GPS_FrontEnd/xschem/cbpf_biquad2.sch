v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {cbpf_biquad2: Complex Polyphase Gm-C Biquad (C1=24u, C2=38u, shift=5/8 x 0.25Gm)} 100 80 0 0 0.6 0.6 {}
T {I-channel real 2nd-order Butterworth core} 100 190 0 0 0.4 0.4 {layer=8}
T {Q-channel real 2nd-order Butterworth core} 100 790 0 0 0.4 0.4 {layer=8}
T {Complex frequency shift (+4.092 MHz): -Gm_s*Q -> I, +Gm_s*I -> Q} 100 1390 0 0 0.4 0.4 {layer=8}
T {PBL replica: tail (VTN) + input device at VCM -> PMOS diode = load bias of the cells without CMFB} 100 1790 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INIP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=ININ}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=INQP}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=INQN}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=VTN}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=VCM}
C {devices/opin.sym} -100 480 0 0 {name=p6 lab=OUTIP}
C {devices/opin.sym} -100 510 0 0 {name=p7 lab=OUTIN}
C {devices/opin.sym} -100 540 0 0 {name=p8 lab=OUTQP}
C {devices/opin.sym} -100 570 0 0 {name=p9 lab=OUTQN}
C {devices/iopin.sym} -100 600 0 0 {name=p10 lab=VDD}
C {devices/iopin.sym} -100 630 0 0 {name=p11 lab=VSS}
C {gm_unit_r5.sym} 200 300 0 0 {name=XG1_I }
N 90 270 70 270 {lab=INIP}
C {devices/lab_pin.sym} 70 270 0 0 {name=l1 sig_type=std_logic lab=INIP}
N 90 290 70 290 {lab=ININ}
C {devices/lab_pin.sym} 70 290 0 0 {name=l2 sig_type=std_logic lab=ININ}
N 90 310 70 310 {lab=VTN}
C {devices/lab_pin.sym} 70 310 0 0 {name=l3 sig_type=std_logic lab=VTN}
N 90 330 70 330 {lab=VCM}
C {devices/lab_pin.sym} 70 330 0 0 {name=l4 sig_type=std_logic lab=VCM}
N 310 270 330 270 {lab=xip}
C {devices/lab_pin.sym} 330 270 0 1 {name=l5 sig_type=std_logic lab=xip}
N 310 290 330 290 {lab=xin}
C {devices/lab_pin.sym} 330 290 0 1 {name=l6 sig_type=std_logic lab=xin}
N 310 310 330 310 {lab=VDD}
C {devices/lab_pin.sym} 330 310 0 1 {name=l7 sig_type=std_logic lab=VDD}
N 310 330 330 330 {lab=VSS}
C {devices/lab_pin.sym} 330 330 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 520 300 0 0 {name=XG2_I }
N 410 270 390 270 {lab=OUTIN}
C {devices/lab_pin.sym} 390 270 0 0 {name=l9 sig_type=std_logic lab=OUTIN}
N 410 290 390 290 {lab=OUTIP}
C {devices/lab_pin.sym} 390 290 0 0 {name=l10 sig_type=std_logic lab=OUTIP}
N 410 310 390 310 {lab=VTN}
C {devices/lab_pin.sym} 390 310 0 0 {name=l11 sig_type=std_logic lab=VTN}
N 410 330 390 330 {lab=pbl}
C {devices/lab_pin.sym} 390 330 0 0 {name=l12 sig_type=std_logic lab=pbl}
N 630 270 650 270 {lab=xip}
C {devices/lab_pin.sym} 650 270 0 1 {name=l13 sig_type=std_logic lab=xip}
N 630 290 650 290 {lab=xin}
C {devices/lab_pin.sym} 650 290 0 1 {name=l14 sig_type=std_logic lab=xin}
N 630 310 650 310 {lab=VDD}
C {devices/lab_pin.sym} 650 310 0 1 {name=l15 sig_type=std_logic lab=VDD}
N 630 330 650 330 {lab=VSS}
C {devices/lab_pin.sym} 650 330 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 300 0 0 {name=C1P_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 840 270 840 250 {lab=xip}
C {devices/lab_pin.sym} 840 250 0 0 {name=l17 sig_type=std_logic lab=xip}
N 840 330 840 350 {lab=VSS}
C {devices/lab_pin.sym} 840 350 0 0 {name=l18 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 300 0 0 {name=C1N_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 1160 270 1160 250 {lab=xin}
C {devices/lab_pin.sym} 1160 250 0 0 {name=l19 sig_type=std_logic lab=xin}
N 1160 330 1160 350 {lab=VSS}
C {devices/lab_pin.sym} 1160 350 0 0 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 500 0 0 {name=C1A_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=6}
N 200 470 200 450 {lab=xip}
C {devices/lab_pin.sym} 200 450 0 0 {name=l21 sig_type=std_logic lab=xip}
N 200 530 200 550 {lab=xin}
C {devices/lab_pin.sym} 200 550 0 0 {name=l22 sig_type=std_logic lab=xin}
C {symbols/cap_mim_2f0fF.sym} 520 500 0 0 {name=C1B_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=6}
N 520 470 520 450 {lab=xin}
C {devices/lab_pin.sym} 520 450 0 0 {name=l23 sig_type=std_logic lab=xin}
N 520 530 520 550 {lab=xip}
C {devices/lab_pin.sym} 520 550 0 0 {name=l24 sig_type=std_logic lab=xip}
C {gm_unit_r5.sym} 840 500 0 0 {name=XG3_I }
N 730 470 710 470 {lab=xip}
C {devices/lab_pin.sym} 710 470 0 0 {name=l25 sig_type=std_logic lab=xip}
N 730 490 710 490 {lab=xin}
C {devices/lab_pin.sym} 710 490 0 0 {name=l26 sig_type=std_logic lab=xin}
N 730 510 710 510 {lab=VTN}
C {devices/lab_pin.sym} 710 510 0 0 {name=l27 sig_type=std_logic lab=VTN}
N 730 530 710 530 {lab=VCM}
C {devices/lab_pin.sym} 710 530 0 0 {name=l28 sig_type=std_logic lab=VCM}
N 950 470 970 470 {lab=OUTIP}
C {devices/lab_pin.sym} 970 470 0 1 {name=l29 sig_type=std_logic lab=OUTIP}
N 950 490 970 490 {lab=OUTIN}
C {devices/lab_pin.sym} 970 490 0 1 {name=l30 sig_type=std_logic lab=OUTIN}
N 950 510 970 510 {lab=VDD}
C {devices/lab_pin.sym} 970 510 0 1 {name=l31 sig_type=std_logic lab=VDD}
N 950 530 970 530 {lab=VSS}
C {devices/lab_pin.sym} 970 530 0 1 {name=l32 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 1160 500 0 0 {name=XG4_I }
N 1050 470 1030 470 {lab=OUTIN}
C {devices/lab_pin.sym} 1030 470 0 0 {name=l33 sig_type=std_logic lab=OUTIN}
N 1050 490 1030 490 {lab=OUTIP}
C {devices/lab_pin.sym} 1030 490 0 0 {name=l34 sig_type=std_logic lab=OUTIP}
N 1050 510 1030 510 {lab=VTN}
C {devices/lab_pin.sym} 1030 510 0 0 {name=l35 sig_type=std_logic lab=VTN}
N 1050 530 1030 530 {lab=pbl}
C {devices/lab_pin.sym} 1030 530 0 0 {name=l36 sig_type=std_logic lab=pbl}
N 1270 470 1290 470 {lab=OUTIP}
C {devices/lab_pin.sym} 1290 470 0 1 {name=l37 sig_type=std_logic lab=OUTIP}
N 1270 490 1290 490 {lab=OUTIN}
C {devices/lab_pin.sym} 1290 490 0 1 {name=l38 sig_type=std_logic lab=OUTIN}
N 1270 510 1290 510 {lab=VDD}
C {devices/lab_pin.sym} 1290 510 0 1 {name=l39 sig_type=std_logic lab=VDD}
N 1270 530 1290 530 {lab=VSS}
C {devices/lab_pin.sym} 1290 530 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 700 0 0 {name=C2P_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 200 670 200 650 {lab=OUTIP}
C {devices/lab_pin.sym} 200 650 0 0 {name=l41 sig_type=std_logic lab=OUTIP}
N 200 730 200 750 {lab=VSS}
C {devices/lab_pin.sym} 200 750 0 0 {name=l42 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 520 700 0 0 {name=C2N_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 520 670 520 650 {lab=OUTIN}
C {devices/lab_pin.sym} 520 650 0 0 {name=l43 sig_type=std_logic lab=OUTIN}
N 520 730 520 750 {lab=VSS}
C {devices/lab_pin.sym} 520 750 0 0 {name=l44 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 700 0 0 {name=C2A_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=13}
N 840 670 840 650 {lab=OUTIP}
C {devices/lab_pin.sym} 840 650 0 0 {name=l45 sig_type=std_logic lab=OUTIP}
N 840 730 840 750 {lab=OUTIN}
C {devices/lab_pin.sym} 840 750 0 0 {name=l46 sig_type=std_logic lab=OUTIN}
C {symbols/cap_mim_2f0fF.sym} 1160 700 0 0 {name=C2B_I W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=13}
N 1160 670 1160 650 {lab=OUTIN}
C {devices/lab_pin.sym} 1160 650 0 0 {name=l47 sig_type=std_logic lab=OUTIN}
N 1160 730 1160 750 {lab=OUTIP}
C {devices/lab_pin.sym} 1160 750 0 0 {name=l48 sig_type=std_logic lab=OUTIP}
C {gm_unit_r5.sym} 200 900 0 0 {name=XG1_Q }
N 90 870 70 870 {lab=INQP}
C {devices/lab_pin.sym} 70 870 0 0 {name=l49 sig_type=std_logic lab=INQP}
N 90 890 70 890 {lab=INQN}
C {devices/lab_pin.sym} 70 890 0 0 {name=l50 sig_type=std_logic lab=INQN}
N 90 910 70 910 {lab=VTN}
C {devices/lab_pin.sym} 70 910 0 0 {name=l51 sig_type=std_logic lab=VTN}
N 90 930 70 930 {lab=VCM}
C {devices/lab_pin.sym} 70 930 0 0 {name=l52 sig_type=std_logic lab=VCM}
N 310 870 330 870 {lab=xqp}
C {devices/lab_pin.sym} 330 870 0 1 {name=l53 sig_type=std_logic lab=xqp}
N 310 890 330 890 {lab=xqn}
C {devices/lab_pin.sym} 330 890 0 1 {name=l54 sig_type=std_logic lab=xqn}
N 310 910 330 910 {lab=VDD}
C {devices/lab_pin.sym} 330 910 0 1 {name=l55 sig_type=std_logic lab=VDD}
N 310 930 330 930 {lab=VSS}
C {devices/lab_pin.sym} 330 930 0 1 {name=l56 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 520 900 0 0 {name=XG2_Q }
N 410 870 390 870 {lab=OUTQN}
C {devices/lab_pin.sym} 390 870 0 0 {name=l57 sig_type=std_logic lab=OUTQN}
N 410 890 390 890 {lab=OUTQP}
C {devices/lab_pin.sym} 390 890 0 0 {name=l58 sig_type=std_logic lab=OUTQP}
N 410 910 390 910 {lab=VTN}
C {devices/lab_pin.sym} 390 910 0 0 {name=l59 sig_type=std_logic lab=VTN}
N 410 930 390 930 {lab=pbl}
C {devices/lab_pin.sym} 390 930 0 0 {name=l60 sig_type=std_logic lab=pbl}
N 630 870 650 870 {lab=xqp}
C {devices/lab_pin.sym} 650 870 0 1 {name=l61 sig_type=std_logic lab=xqp}
N 630 890 650 890 {lab=xqn}
C {devices/lab_pin.sym} 650 890 0 1 {name=l62 sig_type=std_logic lab=xqn}
N 630 910 650 910 {lab=VDD}
C {devices/lab_pin.sym} 650 910 0 1 {name=l63 sig_type=std_logic lab=VDD}
N 630 930 650 930 {lab=VSS}
C {devices/lab_pin.sym} 650 930 0 1 {name=l64 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 900 0 0 {name=C1P_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 840 870 840 850 {lab=xqp}
C {devices/lab_pin.sym} 840 850 0 0 {name=l65 sig_type=std_logic lab=xqp}
N 840 930 840 950 {lab=VSS}
C {devices/lab_pin.sym} 840 950 0 0 {name=l66 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1160 900 0 0 {name=C1N_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 1160 870 1160 850 {lab=xqn}
C {devices/lab_pin.sym} 1160 850 0 0 {name=l67 sig_type=std_logic lab=xqn}
N 1160 930 1160 950 {lab=VSS}
C {devices/lab_pin.sym} 1160 950 0 0 {name=l68 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 1100 0 0 {name=C1A_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=6}
N 200 1070 200 1050 {lab=xqp}
C {devices/lab_pin.sym} 200 1050 0 0 {name=l69 sig_type=std_logic lab=xqp}
N 200 1130 200 1150 {lab=xqn}
C {devices/lab_pin.sym} 200 1150 0 0 {name=l70 sig_type=std_logic lab=xqn}
C {symbols/cap_mim_2f0fF.sym} 520 1100 0 0 {name=C1B_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=6}
N 520 1070 520 1050 {lab=xqn}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l71 sig_type=std_logic lab=xqn}
N 520 1130 520 1150 {lab=xqp}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l72 sig_type=std_logic lab=xqp}
C {gm_unit_r5.sym} 840 1100 0 0 {name=XG3_Q }
N 730 1070 710 1070 {lab=xqp}
C {devices/lab_pin.sym} 710 1070 0 0 {name=l73 sig_type=std_logic lab=xqp}
N 730 1090 710 1090 {lab=xqn}
C {devices/lab_pin.sym} 710 1090 0 0 {name=l74 sig_type=std_logic lab=xqn}
N 730 1110 710 1110 {lab=VTN}
C {devices/lab_pin.sym} 710 1110 0 0 {name=l75 sig_type=std_logic lab=VTN}
N 730 1130 710 1130 {lab=VCM}
C {devices/lab_pin.sym} 710 1130 0 0 {name=l76 sig_type=std_logic lab=VCM}
N 950 1070 970 1070 {lab=OUTQP}
C {devices/lab_pin.sym} 970 1070 0 1 {name=l77 sig_type=std_logic lab=OUTQP}
N 950 1090 970 1090 {lab=OUTQN}
C {devices/lab_pin.sym} 970 1090 0 1 {name=l78 sig_type=std_logic lab=OUTQN}
N 950 1110 970 1110 {lab=VDD}
C {devices/lab_pin.sym} 970 1110 0 1 {name=l79 sig_type=std_logic lab=VDD}
N 950 1130 970 1130 {lab=VSS}
C {devices/lab_pin.sym} 970 1130 0 1 {name=l80 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 1160 1100 0 0 {name=XG4_Q }
N 1050 1070 1030 1070 {lab=OUTQN}
C {devices/lab_pin.sym} 1030 1070 0 0 {name=l81 sig_type=std_logic lab=OUTQN}
N 1050 1090 1030 1090 {lab=OUTQP}
C {devices/lab_pin.sym} 1030 1090 0 0 {name=l82 sig_type=std_logic lab=OUTQP}
N 1050 1110 1030 1110 {lab=VTN}
C {devices/lab_pin.sym} 1030 1110 0 0 {name=l83 sig_type=std_logic lab=VTN}
N 1050 1130 1030 1130 {lab=pbl}
C {devices/lab_pin.sym} 1030 1130 0 0 {name=l84 sig_type=std_logic lab=pbl}
N 1270 1070 1290 1070 {lab=OUTQP}
C {devices/lab_pin.sym} 1290 1070 0 1 {name=l85 sig_type=std_logic lab=OUTQP}
N 1270 1090 1290 1090 {lab=OUTQN}
C {devices/lab_pin.sym} 1290 1090 0 1 {name=l86 sig_type=std_logic lab=OUTQN}
N 1270 1110 1290 1110 {lab=VDD}
C {devices/lab_pin.sym} 1290 1110 0 1 {name=l87 sig_type=std_logic lab=VDD}
N 1270 1130 1290 1130 {lab=VSS}
C {devices/lab_pin.sym} 1290 1130 0 1 {name=l88 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 1300 0 0 {name=C2P_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 200 1270 200 1250 {lab=OUTQP}
C {devices/lab_pin.sym} 200 1250 0 0 {name=l89 sig_type=std_logic lab=OUTQP}
N 200 1330 200 1350 {lab=VSS}
C {devices/lab_pin.sym} 200 1350 0 0 {name=l90 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 520 1300 0 0 {name=C2N_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=24}
N 520 1270 520 1250 {lab=OUTQN}
C {devices/lab_pin.sym} 520 1250 0 0 {name=l91 sig_type=std_logic lab=OUTQN}
N 520 1330 520 1350 {lab=VSS}
C {devices/lab_pin.sym} 520 1350 0 0 {name=l92 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 840 1300 0 0 {name=C2A_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=13}
N 840 1270 840 1250 {lab=OUTQP}
C {devices/lab_pin.sym} 840 1250 0 0 {name=l93 sig_type=std_logic lab=OUTQP}
N 840 1330 840 1350 {lab=OUTQN}
C {devices/lab_pin.sym} 840 1350 0 0 {name=l94 sig_type=std_logic lab=OUTQN}
C {symbols/cap_mim_2f0fF.sym} 1160 1300 0 0 {name=C2B_Q W=5e-6 L=5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=13}
N 1160 1270 1160 1250 {lab=OUTQN}
C {devices/lab_pin.sym} 1160 1250 0 0 {name=l95 sig_type=std_logic lab=OUTQN}
N 1160 1330 1160 1350 {lab=OUTQP}
C {devices/lab_pin.sym} 1160 1350 0 0 {name=l96 sig_type=std_logic lab=OUTQP}
C {gm_unit_nc_r5.sym} 200 1500 0 0 {name=XS1_QI_0 }
N 90 1470 70 1470 {lab=xqn}
C {devices/lab_pin.sym} 70 1470 0 0 {name=l97 sig_type=std_logic lab=xqn}
N 90 1490 70 1490 {lab=xqp}
C {devices/lab_pin.sym} 70 1490 0 0 {name=l98 sig_type=std_logic lab=xqp}
N 90 1510 70 1510 {lab=VTN}
C {devices/lab_pin.sym} 70 1510 0 0 {name=l99 sig_type=std_logic lab=VTN}
N 90 1530 70 1530 {lab=pbl}
C {devices/lab_pin.sym} 70 1530 0 0 {name=l100 sig_type=std_logic lab=pbl}
N 310 1470 330 1470 {lab=xip}
C {devices/lab_pin.sym} 330 1470 0 1 {name=l101 sig_type=std_logic lab=xip}
N 310 1490 330 1490 {lab=xin}
C {devices/lab_pin.sym} 330 1490 0 1 {name=l102 sig_type=std_logic lab=xin}
N 310 1510 330 1510 {lab=VDD}
C {devices/lab_pin.sym} 330 1510 0 1 {name=l103 sig_type=std_logic lab=VDD}
N 310 1530 330 1530 {lab=VSS}
C {devices/lab_pin.sym} 330 1530 0 1 {name=l104 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 520 1500 0 0 {name=XS1_IQ_0 }
N 410 1470 390 1470 {lab=xip}
C {devices/lab_pin.sym} 390 1470 0 0 {name=l105 sig_type=std_logic lab=xip}
N 410 1490 390 1490 {lab=xin}
C {devices/lab_pin.sym} 390 1490 0 0 {name=l106 sig_type=std_logic lab=xin}
N 410 1510 390 1510 {lab=VTN}
C {devices/lab_pin.sym} 390 1510 0 0 {name=l107 sig_type=std_logic lab=VTN}
N 410 1530 390 1530 {lab=pbl}
C {devices/lab_pin.sym} 390 1530 0 0 {name=l108 sig_type=std_logic lab=pbl}
N 630 1470 650 1470 {lab=xqp}
C {devices/lab_pin.sym} 650 1470 0 1 {name=l109 sig_type=std_logic lab=xqp}
N 630 1490 650 1490 {lab=xqn}
C {devices/lab_pin.sym} 650 1490 0 1 {name=l110 sig_type=std_logic lab=xqn}
N 630 1510 650 1510 {lab=VDD}
C {devices/lab_pin.sym} 650 1510 0 1 {name=l111 sig_type=std_logic lab=VDD}
N 630 1530 650 1530 {lab=VSS}
C {devices/lab_pin.sym} 650 1530 0 1 {name=l112 sig_type=std_logic lab=VSS}
C {gm_sub_nc_r5.sym} 840 1500 0 0 {name=XSS1_QI_0 }
N 730 1470 710 1470 {lab=xqn}
C {devices/lab_pin.sym} 710 1470 0 0 {name=l113 sig_type=std_logic lab=xqn}
N 730 1490 710 1490 {lab=xqp}
C {devices/lab_pin.sym} 710 1490 0 0 {name=l114 sig_type=std_logic lab=xqp}
N 730 1510 710 1510 {lab=VTN}
C {devices/lab_pin.sym} 710 1510 0 0 {name=l115 sig_type=std_logic lab=VTN}
N 730 1530 710 1530 {lab=pbl}
C {devices/lab_pin.sym} 710 1530 0 0 {name=l116 sig_type=std_logic lab=pbl}
N 950 1470 970 1470 {lab=xip}
C {devices/lab_pin.sym} 970 1470 0 1 {name=l117 sig_type=std_logic lab=xip}
N 950 1490 970 1490 {lab=xin}
C {devices/lab_pin.sym} 970 1490 0 1 {name=l118 sig_type=std_logic lab=xin}
N 950 1510 970 1510 {lab=VDD}
C {devices/lab_pin.sym} 970 1510 0 1 {name=l119 sig_type=std_logic lab=VDD}
N 950 1530 970 1530 {lab=VSS}
C {devices/lab_pin.sym} 970 1530 0 1 {name=l120 sig_type=std_logic lab=VSS}
C {gm_sub_nc_r5.sym} 1160 1500 0 0 {name=XSS1_IQ_0 }
N 1050 1470 1030 1470 {lab=xip}
C {devices/lab_pin.sym} 1030 1470 0 0 {name=l121 sig_type=std_logic lab=xip}
N 1050 1490 1030 1490 {lab=xin}
C {devices/lab_pin.sym} 1030 1490 0 0 {name=l122 sig_type=std_logic lab=xin}
N 1050 1510 1030 1510 {lab=VTN}
C {devices/lab_pin.sym} 1030 1510 0 0 {name=l123 sig_type=std_logic lab=VTN}
N 1050 1530 1030 1530 {lab=pbl}
C {devices/lab_pin.sym} 1030 1530 0 0 {name=l124 sig_type=std_logic lab=pbl}
N 1270 1470 1290 1470 {lab=xqp}
C {devices/lab_pin.sym} 1290 1470 0 1 {name=l125 sig_type=std_logic lab=xqp}
N 1270 1490 1290 1490 {lab=xqn}
C {devices/lab_pin.sym} 1290 1490 0 1 {name=l126 sig_type=std_logic lab=xqn}
N 1270 1510 1290 1510 {lab=VDD}
C {devices/lab_pin.sym} 1290 1510 0 1 {name=l127 sig_type=std_logic lab=VDD}
N 1270 1530 1290 1530 {lab=VSS}
C {devices/lab_pin.sym} 1290 1530 0 1 {name=l128 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 200 1700 0 0 {name=XS2_QI_0 }
N 90 1670 70 1670 {lab=OUTQN}
C {devices/lab_pin.sym} 70 1670 0 0 {name=l129 sig_type=std_logic lab=OUTQN}
N 90 1690 70 1690 {lab=OUTQP}
C {devices/lab_pin.sym} 70 1690 0 0 {name=l130 sig_type=std_logic lab=OUTQP}
N 90 1710 70 1710 {lab=VTN}
C {devices/lab_pin.sym} 70 1710 0 0 {name=l131 sig_type=std_logic lab=VTN}
N 90 1730 70 1730 {lab=pbl}
C {devices/lab_pin.sym} 70 1730 0 0 {name=l132 sig_type=std_logic lab=pbl}
N 310 1670 330 1670 {lab=OUTIP}
C {devices/lab_pin.sym} 330 1670 0 1 {name=l133 sig_type=std_logic lab=OUTIP}
N 310 1690 330 1690 {lab=OUTIN}
C {devices/lab_pin.sym} 330 1690 0 1 {name=l134 sig_type=std_logic lab=OUTIN}
N 310 1710 330 1710 {lab=VDD}
C {devices/lab_pin.sym} 330 1710 0 1 {name=l135 sig_type=std_logic lab=VDD}
N 310 1730 330 1730 {lab=VSS}
C {devices/lab_pin.sym} 330 1730 0 1 {name=l136 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 520 1700 0 0 {name=XS2_IQ_0 }
N 410 1670 390 1670 {lab=OUTIP}
C {devices/lab_pin.sym} 390 1670 0 0 {name=l137 sig_type=std_logic lab=OUTIP}
N 410 1690 390 1690 {lab=OUTIN}
C {devices/lab_pin.sym} 390 1690 0 0 {name=l138 sig_type=std_logic lab=OUTIN}
N 410 1710 390 1710 {lab=VTN}
C {devices/lab_pin.sym} 390 1710 0 0 {name=l139 sig_type=std_logic lab=VTN}
N 410 1730 390 1730 {lab=pbl}
C {devices/lab_pin.sym} 390 1730 0 0 {name=l140 sig_type=std_logic lab=pbl}
N 630 1670 650 1670 {lab=OUTQP}
C {devices/lab_pin.sym} 650 1670 0 1 {name=l141 sig_type=std_logic lab=OUTQP}
N 630 1690 650 1690 {lab=OUTQN}
C {devices/lab_pin.sym} 650 1690 0 1 {name=l142 sig_type=std_logic lab=OUTQN}
N 630 1710 650 1710 {lab=VDD}
C {devices/lab_pin.sym} 650 1710 0 1 {name=l143 sig_type=std_logic lab=VDD}
N 630 1730 650 1730 {lab=VSS}
C {devices/lab_pin.sym} 650 1730 0 1 {name=l144 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 840 1700 0 0 {name=XS2_QI_1 }
N 730 1670 710 1670 {lab=OUTQN}
C {devices/lab_pin.sym} 710 1670 0 0 {name=l145 sig_type=std_logic lab=OUTQN}
N 730 1690 710 1690 {lab=OUTQP}
C {devices/lab_pin.sym} 710 1690 0 0 {name=l146 sig_type=std_logic lab=OUTQP}
N 730 1710 710 1710 {lab=VTN}
C {devices/lab_pin.sym} 710 1710 0 0 {name=l147 sig_type=std_logic lab=VTN}
N 730 1730 710 1730 {lab=pbl}
C {devices/lab_pin.sym} 710 1730 0 0 {name=l148 sig_type=std_logic lab=pbl}
N 950 1670 970 1670 {lab=OUTIP}
C {devices/lab_pin.sym} 970 1670 0 1 {name=l149 sig_type=std_logic lab=OUTIP}
N 950 1690 970 1690 {lab=OUTIN}
C {devices/lab_pin.sym} 970 1690 0 1 {name=l150 sig_type=std_logic lab=OUTIN}
N 950 1710 970 1710 {lab=VDD}
C {devices/lab_pin.sym} 970 1710 0 1 {name=l151 sig_type=std_logic lab=VDD}
N 950 1730 970 1730 {lab=VSS}
C {devices/lab_pin.sym} 970 1730 0 1 {name=l152 sig_type=std_logic lab=VSS}
C {gm_unit_nc_r5.sym} 1160 1700 0 0 {name=XS2_IQ_1 }
N 1050 1670 1030 1670 {lab=OUTIP}
C {devices/lab_pin.sym} 1030 1670 0 0 {name=l153 sig_type=std_logic lab=OUTIP}
N 1050 1690 1030 1690 {lab=OUTIN}
C {devices/lab_pin.sym} 1030 1690 0 0 {name=l154 sig_type=std_logic lab=OUTIN}
N 1050 1710 1030 1710 {lab=VTN}
C {devices/lab_pin.sym} 1030 1710 0 0 {name=l155 sig_type=std_logic lab=VTN}
N 1050 1730 1030 1730 {lab=pbl}
C {devices/lab_pin.sym} 1030 1730 0 0 {name=l156 sig_type=std_logic lab=pbl}
N 1270 1670 1290 1670 {lab=OUTQP}
C {devices/lab_pin.sym} 1290 1670 0 1 {name=l157 sig_type=std_logic lab=OUTQP}
N 1270 1690 1290 1690 {lab=OUTQN}
C {devices/lab_pin.sym} 1290 1690 0 1 {name=l158 sig_type=std_logic lab=OUTQN}
N 1270 1710 1290 1710 {lab=VDD}
C {devices/lab_pin.sym} 1290 1710 0 1 {name=l159 sig_type=std_logic lab=VDD}
N 1270 1730 1290 1730 {lab=VSS}
C {devices/lab_pin.sym} 1290 1730 0 1 {name=l160 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1900 0 0 {name=MBT L=2u W=20u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1870 220 1850 {lab=bs}
C {devices/lab_pin.sym} 220 1850 0 0 {name=l161 sig_type=std_logic lab=bs}
N 180 1900 160 1900 {lab=VTN}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l162 sig_type=std_logic lab=VTN}
N 220 1930 220 1950 {lab=VSS}
C {devices/lab_pin.sym} 220 1950 0 0 {name=l163 sig_type=std_logic lab=VSS}
N 220 1900 240 1900 {lab=VSS}
C {devices/lab_pin.sym} 240 1900 0 1 {name=l164 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1900 0 0 {name=MBC L=1u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1870 540 1850 {lab=pbl}
C {devices/lab_pin.sym} 540 1850 0 0 {name=l165 sig_type=std_logic lab=pbl}
N 500 1900 480 1900 {lab=VCM}
C {devices/lab_pin.sym} 480 1900 0 0 {name=l166 sig_type=std_logic lab=VCM}
N 540 1930 540 1950 {lab=bs}
C {devices/lab_pin.sym} 540 1950 0 0 {name=l167 sig_type=std_logic lab=bs}
N 540 1900 560 1900 {lab=VSS}
C {devices/lab_pin.sym} 560 1900 0 1 {name=l168 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 1900 0 0 {name=MBP L=2u W=20u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1930 860 1950 {lab=pbl}
C {devices/lab_pin.sym} 860 1950 0 0 {name=l169 sig_type=std_logic lab=pbl}
N 820 1900 800 1900 {lab=pbl}
C {devices/lab_pin.sym} 800 1900 0 0 {name=l170 sig_type=std_logic lab=pbl}
N 860 1870 860 1850 {lab=VDD}
C {devices/lab_pin.sym} 860 1850 0 0 {name=l171 sig_type=std_logic lab=VDD}
N 860 1900 880 1900 {lab=VDD}
C {devices/lab_pin.sym} 880 1900 0 1 {name=l172 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 1160 1900 0 0 {name=CPBL W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 1870 1160 1850 {lab=pbl}
C {devices/lab_pin.sym} 1160 1850 0 0 {name=l173 sig_type=std_logic lab=pbl}
N 1160 1930 1160 1950 {lab=VDD}
C {devices/lab_pin.sym} 1160 1950 0 0 {name=l174 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 2400 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
