v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {PLL Core rev.5 (Wide-Swing CP, R2R Buffer, VDDV-Ref Loop Filter, Static /48)} 100 80 0 0 0.6 0.6 {}
T {CDM clamps on VDDV->VDDA (REFCK, LO_CK) + buffered REFCK_O for gm_master} 100 190 0 0 0.4 0.4 {layer=8}
T {PFD (REF/FB swapped for Maneatis VBP) + Wide-Swing CP + VDDV-Ref Loop Filter} 100 590 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=REFCK}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=LO_CK}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=IREF}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=ICP2}
C {devices/iopin.sym} -100 420 0 0 {name=p4 lab=VDDV}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=VBP}
C {devices/opin.sym} -100 480 0 0 {name=p6 lab=FS}
C {devices/opin.sym} -100 510 0 0 {name=p7 lab=FB}
C {devices/opin.sym} -100 540 0 0 {name=p8 lab=REFCK_O}
C {devices/iopin.sym} -100 570 0 0 {name=p9 lab=VDD}
C {devices/iopin.sym} -100 600 0 0 {name=p10 lab=VSS}
C {cdm_clamp.sym} 200 300 0 0 {name=XCR }
N 90 280 70 280 {lab=REFCK}
C {devices/lab_pin.sym} 70 280 0 0 {name=l1 sig_type=std_logic lab=REFCK}
N 310 280 330 280 {lab=refck_i}
C {devices/lab_pin.sym} 330 280 0 1 {name=l2 sig_type=std_logic lab=refck_i}
N 310 300 330 300 {lab=VDD}
C {devices/lab_pin.sym} 330 300 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 310 320 330 320 {lab=VSS}
C {devices/lab_pin.sym} 330 320 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {cdm_clamp_hf.sym} 500 300 0 0 {name=XCL }
N 390 280 370 280 {lab=LO_CK}
C {devices/lab_pin.sym} 370 280 0 0 {name=l5 sig_type=std_logic lab=LO_CK}
N 610 280 630 280 {lab=lock_i}
C {devices/lab_pin.sym} 630 280 0 1 {name=l6 sig_type=std_logic lab=lock_i}
N 610 300 630 300 {lab=VDD}
C {devices/lab_pin.sym} 630 300 0 1 {name=l7 sig_type=std_logic lab=VDD}
N 610 320 630 320 {lab=VSS}
C {devices/lab_pin.sym} 630 320 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 800 300 0 0 {name=XRO1 }
N 690 280 670 280 {lab=refck_i}
C {devices/lab_pin.sym} 670 280 0 0 {name=l9 sig_type=std_logic lab=refck_i}
N 910 280 930 280 {lab=refck_b}
C {devices/lab_pin.sym} 930 280 0 1 {name=l10 sig_type=std_logic lab=refck_b}
N 910 300 930 300 {lab=VDD}
C {devices/lab_pin.sym} 930 300 0 1 {name=l11 sig_type=std_logic lab=VDD}
N 910 320 930 320 {lab=VSS}
C {devices/lab_pin.sym} 930 320 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 1100 300 0 0 {name=XRO2 }
N 990 280 970 280 {lab=refck_b}
C {devices/lab_pin.sym} 970 280 0 0 {name=l13 sig_type=std_logic lab=refck_b}
N 1210 280 1230 280 {lab=REFCK_O}
C {devices/lab_pin.sym} 1230 280 0 1 {name=l14 sig_type=std_logic lab=REFCK_O}
N 1210 300 1230 300 {lab=VDD}
C {devices/lab_pin.sym} 1230 300 0 1 {name=l15 sig_type=std_logic lab=VDD}
N 1210 320 1230 320 {lab=VSS}
C {devices/lab_pin.sym} 1230 320 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {inv_ck.sym} 200 500 0 0 {name=XLB1 }
N 90 480 70 480 {lab=lock_i}
C {devices/lab_pin.sym} 70 480 0 0 {name=l17 sig_type=std_logic lab=lock_i}
N 310 480 330 480 {lab=ck_b}
C {devices/lab_pin.sym} 330 480 0 1 {name=l18 sig_type=std_logic lab=ck_b}
N 310 500 330 500 {lab=VDD}
C {devices/lab_pin.sym} 330 500 0 1 {name=l19 sig_type=std_logic lab=VDD}
N 310 520 330 520 {lab=VSS}
C {devices/lab_pin.sym} 330 520 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {inv_lo2.sym} 500 500 0 0 {name=XLB2 }
N 390 480 370 480 {lab=ck_b}
C {devices/lab_pin.sym} 370 480 0 0 {name=l21 sig_type=std_logic lab=ck_b}
N 610 480 630 480 {lab=ck}
C {devices/lab_pin.sym} 630 480 0 1 {name=l22 sig_type=std_logic lab=ck}
N 610 500 630 500 {lab=VDD}
C {devices/lab_pin.sym} 630 500 0 1 {name=l23 sig_type=std_logic lab=VDD}
N 610 520 630 520 {lab=VSS}
C {devices/lab_pin.sym} 630 520 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {div48_r5.sym} 800 500 0 0 {name=XDIV }
N 690 470 670 470 {lab=ck}
C {devices/lab_pin.sym} 670 470 0 0 {name=l25 sig_type=std_logic lab=ck}
N 910 470 930 470 {lab=FS}
C {devices/lab_pin.sym} 930 470 0 1 {name=l26 sig_type=std_logic lab=FS}
N 910 490 930 490 {lab=FB}
C {devices/lab_pin.sym} 930 490 0 1 {name=l27 sig_type=std_logic lab=FB}
N 910 510 930 510 {lab=VDD}
C {devices/lab_pin.sym} 930 510 0 1 {name=l28 sig_type=std_logic lab=VDD}
N 910 530 930 530 {lab=VSS}
C {devices/lab_pin.sym} 930 530 0 1 {name=l29 sig_type=std_logic lab=VSS}
C {pfd_r5.sym} 200 700 0 0 {name=XPFD }
N 90 650 70 650 {lab=FB}
C {devices/lab_pin.sym} 70 650 0 0 {name=l30 sig_type=std_logic lab=FB}
N 90 670 70 670 {lab=refck_i}
C {devices/lab_pin.sym} 70 670 0 0 {name=l31 sig_type=std_logic lab=refck_i}
N 310 650 330 650 {lab=up}
C {devices/lab_pin.sym} 330 650 0 1 {name=l32 sig_type=std_logic lab=up}
N 310 670 330 670 {lab=upb}
C {devices/lab_pin.sym} 330 670 0 1 {name=l33 sig_type=std_logic lab=upb}
N 310 690 330 690 {lab=dn}
C {devices/lab_pin.sym} 330 690 0 1 {name=l34 sig_type=std_logic lab=dn}
N 310 710 330 710 {lab=dnb}
C {devices/lab_pin.sym} 330 710 0 1 {name=l35 sig_type=std_logic lab=dnb}
N 310 730 330 730 {lab=VDD}
C {devices/lab_pin.sym} 330 730 0 1 {name=l36 sig_type=std_logic lab=VDD}
N 310 750 330 750 {lab=VSS}
C {devices/lab_pin.sym} 330 750 0 1 {name=l37 sig_type=std_logic lab=VSS}
C {cp_r5.sym} 500 700 0 0 {name=XCP }
N 390 660 370 660 {lab=upb}
C {devices/lab_pin.sym} 370 660 0 0 {name=l38 sig_type=std_logic lab=upb}
N 390 680 370 680 {lab=dn}
C {devices/lab_pin.sym} 370 680 0 0 {name=l39 sig_type=std_logic lab=dn}
N 390 700 370 700 {lab=dnb}
C {devices/lab_pin.sym} 370 700 0 0 {name=l40 sig_type=std_logic lab=dnb}
N 390 720 370 720 {lab=IREF}
C {devices/lab_pin.sym} 370 720 0 0 {name=l41 sig_type=std_logic lab=IREF}
N 390 740 370 740 {lab=ICP2}
C {devices/lab_pin.sym} 370 740 0 0 {name=l42 sig_type=std_logic lab=ICP2}
N 610 660 630 660 {lab=vcp}
C {devices/lab_pin.sym} 630 660 0 1 {name=l43 sig_type=std_logic lab=vcp}
N 610 680 630 680 {lab=VDD}
C {devices/lab_pin.sym} 630 680 0 1 {name=l44 sig_type=std_logic lab=VDD}
N 610 700 630 700 {lab=VSS}
C {devices/lab_pin.sym} 630 700 0 1 {name=l45 sig_type=std_logic lab=VSS}
C {loop_filter_r5.sym} 800 700 0 0 {name=XLF }
N 910 670 930 670 {lab=vcp}
C {devices/lab_pin.sym} 930 670 0 1 {name=l46 sig_type=std_logic lab=vcp}
N 910 690 930 690 {lab=VBP}
C {devices/lab_pin.sym} 930 690 0 1 {name=l47 sig_type=std_logic lab=VBP}
N 910 710 930 710 {lab=VDDV}
C {devices/lab_pin.sym} 930 710 0 1 {name=l48 sig_type=std_logic lab=VDDV}
N 910 730 930 730 {lab=VSS}
C {devices/lab_pin.sym} 930 730 0 1 {name=l49 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 1240 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
