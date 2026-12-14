v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Rev.5 Complex IF: 4th-Order Polyphase Gm-C BPF (+4.092 MHz) + I/Q VGA+DCOC} 100 80 0 0 0.6 0.6 {}
T {Local VCM_IF = 0.55 VDD (~1.82 V) + AC level-shift from TIA (0.80 V) into CBPF} 100 190 0 0 0.4 0.4 {layer=8}
T {IF pre-amplifiers (2 fixed stages, +27 dB) in front of the CBPF: the CBPF noise is divided by 23} 100 390 0 0 0.4 0.4 {layer=8}
T {AC level-shift from the pre-amplifier (PBV) into the CBPF (1.65 V)} 100 990 0 0 0.4 0.4 {layer=8}
T {4th-Order Complex Polyphase Butterworth BPF (Q1=0.557, Q2=1.291, f0=+4.092 MHz)} 100 1590 0 0 0.4 0.4 {layer=8}
T {I & Q 3-stage Resistor-Free VGA + Active DCOC Chains (split 50 uA IREF_VGA)} 100 1790 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INIP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=ININ}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=INQP}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=INQN}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=G1A}
C {devices/ipin.sym} -100 450 0 0 {name=p5 lab=G1B}
C {devices/ipin.sym} -100 480 0 0 {name=p6 lab=G2A}
C {devices/ipin.sym} -100 510 0 0 {name=p7 lab=G2B}
C {devices/ipin.sym} -100 540 0 0 {name=p8 lab=G3A}
C {devices/ipin.sym} -100 570 0 0 {name=p9 lab=G3B}
C {devices/ipin.sym} -100 600 0 0 {name=p10 lab=IREF_VGA}
C {devices/ipin.sym} -100 630 0 0 {name=p11 lab=VTN}
C {devices/opin.sym} -100 660 0 0 {name=p12 lab=OUTIP}
C {devices/opin.sym} -100 690 0 0 {name=p13 lab=OUTIN}
C {devices/opin.sym} -100 720 0 0 {name=p14 lab=OUTQP}
C {devices/opin.sym} -100 750 0 0 {name=p15 lab=OUTQN}
C {devices/iopin.sym} -100 780 0 0 {name=p16 lab=VDD}
C {devices/iopin.sym} -100 810 0 0 {name=p17 lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 300 0 0 {name=RVH W=1u L=38u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 330 200 350 {lab=vcm_if}
C {devices/lab_pin.sym} 200 350 0 0 {name=l1 sig_type=std_logic lab=vcm_if}
N 200 270 200 250 {lab=VDD}
C {devices/lab_pin.sym} 200 250 0 0 {name=l2 sig_type=std_logic lab=VDD}
N 180 300 160 300 {lab=VSS}
C {devices/lab_pin.sym} 160 300 0 0 {name=l3 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 600 300 0 0 {name=RVL W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 600 330 600 350 {lab=VSS}
C {devices/lab_pin.sym} 600 350 0 0 {name=l4 sig_type=std_logic lab=VSS}
N 600 270 600 250 {lab=vcm_if}
C {devices/lab_pin.sym} 600 250 0 0 {name=l5 sig_type=std_logic lab=vcm_if}
N 580 300 560 300 {lab=VSS}
C {devices/lab_pin.sym} 560 300 0 0 {name=l6 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1000 300 0 0 {name=CVCM W=35e-6 L=35e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1000 270 1000 250 {lab=vcm_if}
C {devices/lab_pin.sym} 1000 250 0 0 {name=l7 sig_type=std_logic lab=vcm_if}
N 1000 330 1000 350 {lab=VSS}
C {devices/lab_pin.sym} 1000 350 0 0 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=MV_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=IREF_VGA}
C {devices/lab_pin.sym} 220 450 0 0 {name=l9 sig_type=std_logic lab=IREF_VGA}
N 180 500 160 500 {lab=IREF_VGA}
C {devices/lab_pin.sym} 160 500 0 0 {name=l10 sig_type=std_logic lab=IREF_VGA}
N 220 530 220 550 {lab=VSS}
C {devices/lab_pin.sym} 220 550 0 0 {name=l11 sig_type=std_logic lab=VSS}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 600 500 0 0 {name=MV_P1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 620 470 620 450 {lab=pb_v}
C {devices/lab_pin.sym} 620 450 0 0 {name=l13 sig_type=std_logic lab=pb_v}
N 580 500 560 500 {lab=IREF_VGA}
C {devices/lab_pin.sym} 560 500 0 0 {name=l14 sig_type=std_logic lab=IREF_VGA}
N 620 530 620 550 {lab=VSS}
C {devices/lab_pin.sym} 620 550 0 0 {name=l15 sig_type=std_logic lab=VSS}
N 620 500 640 500 {lab=VSS}
C {devices/lab_pin.sym} 640 500 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1000 500 0 0 {name=MP_V0 L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1020 530 1020 550 {lab=pb_v}
C {devices/lab_pin.sym} 1020 550 0 0 {name=l17 sig_type=std_logic lab=pb_v}
N 980 500 960 500 {lab=pb_v}
C {devices/lab_pin.sym} 960 500 0 0 {name=l18 sig_type=std_logic lab=pb_v}
N 1020 470 1020 450 {lab=VDD}
C {devices/lab_pin.sym} 1020 450 0 0 {name=l19 sig_type=std_logic lab=VDD}
N 1020 500 1040 500 {lab=VDD}
C {devices/lab_pin.sym} 1040 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 700 0 0 {name=MP_PI L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 730 220 750 {lab=iref_pi}
C {devices/lab_pin.sym} 220 750 0 0 {name=l21 sig_type=std_logic lab=iref_pi}
N 180 700 160 700 {lab=pb_v}
C {devices/lab_pin.sym} 160 700 0 0 {name=l22 sig_type=std_logic lab=pb_v}
N 220 670 220 650 {lab=VDD}
C {devices/lab_pin.sym} 220 650 0 0 {name=l23 sig_type=std_logic lab=VDD}
N 220 700 240 700 {lab=VDD}
C {devices/lab_pin.sym} 240 700 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 600 700 0 0 {name=MP_PQ L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 620 730 620 750 {lab=iref_pq}
C {devices/lab_pin.sym} 620 750 0 0 {name=l25 sig_type=std_logic lab=iref_pq}
N 580 700 560 700 {lab=pb_v}
C {devices/lab_pin.sym} 560 700 0 0 {name=l26 sig_type=std_logic lab=pb_v}
N 620 670 620 650 {lab=VDD}
C {devices/lab_pin.sym} 620 650 0 0 {name=l27 sig_type=std_logic lab=VDD}
N 620 700 640 700 {lab=VDD}
C {devices/lab_pin.sym} 640 700 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {if_pre_r5.sym} 1000 700 0 0 {name=XPRE_I }
N 890 670 870 670 {lab=INIP}
C {devices/lab_pin.sym} 870 670 0 0 {name=l29 sig_type=std_logic lab=INIP}
N 890 690 870 690 {lab=ININ}
C {devices/lab_pin.sym} 870 690 0 0 {name=l30 sig_type=std_logic lab=ININ}
N 890 710 870 710 {lab=iref_pi}
C {devices/lab_pin.sym} 870 710 0 0 {name=l31 sig_type=std_logic lab=iref_pi}
N 1110 670 1130 670 {lab=pip}
C {devices/lab_pin.sym} 1130 670 0 1 {name=l32 sig_type=std_logic lab=pip}
N 1110 690 1130 690 {lab=pin}
C {devices/lab_pin.sym} 1130 690 0 1 {name=l33 sig_type=std_logic lab=pin}
N 1110 710 1130 710 {lab=VDD}
C {devices/lab_pin.sym} 1130 710 0 1 {name=l34 sig_type=std_logic lab=VDD}
N 1110 730 1130 730 {lab=VSS}
C {devices/lab_pin.sym} 1130 730 0 1 {name=l35 sig_type=std_logic lab=VSS}
C {if_pre_r5.sym} 200 900 0 0 {name=XPRE_Q }
N 90 870 70 870 {lab=INQP}
C {devices/lab_pin.sym} 70 870 0 0 {name=l36 sig_type=std_logic lab=INQP}
N 90 890 70 890 {lab=INQN}
C {devices/lab_pin.sym} 70 890 0 0 {name=l37 sig_type=std_logic lab=INQN}
N 90 910 70 910 {lab=iref_pq}
C {devices/lab_pin.sym} 70 910 0 0 {name=l38 sig_type=std_logic lab=iref_pq}
N 310 870 330 870 {lab=pqp}
C {devices/lab_pin.sym} 330 870 0 1 {name=l39 sig_type=std_logic lab=pqp}
N 310 890 330 890 {lab=pqn}
C {devices/lab_pin.sym} 330 890 0 1 {name=l40 sig_type=std_logic lab=pqn}
N 310 910 330 910 {lab=VDD}
C {devices/lab_pin.sym} 330 910 0 1 {name=l41 sig_type=std_logic lab=VDD}
N 310 930 330 930 {lab=VSS}
C {devices/lab_pin.sym} 330 930 0 1 {name=l42 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 1100 0 0 {name=CAC1_I W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 1070 200 1050 {lab=ciIp}
C {devices/lab_pin.sym} 200 1050 0 0 {name=l43 sig_type=std_logic lab=ciIp}
N 200 1130 200 1150 {lab=pip}
C {devices/lab_pin.sym} 200 1150 0 0 {name=l44 sig_type=std_logic lab=pip}
C {symbols/cap_mim_2f0fF.sym} 600 1100 0 0 {name=CAC2_I W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 600 1070 600 1050 {lab=ciIn}
C {devices/lab_pin.sym} 600 1050 0 0 {name=l45 sig_type=std_logic lab=ciIn}
N 600 1130 600 1150 {lab=pin}
C {devices/lab_pin.sym} 600 1150 0 0 {name=l46 sig_type=std_logic lab=pin}
C {symbols/ppolyf_u_1k.sym} 1000 1100 0 0 {name=RAC1_I W=1u L=120u model=ppolyf_u_1k spiceprefix=X m=1}
N 1000 1130 1000 1150 {lab=vcm_if}
C {devices/lab_pin.sym} 1000 1150 0 0 {name=l47 sig_type=std_logic lab=vcm_if}
N 1000 1070 1000 1050 {lab=ciIp}
C {devices/lab_pin.sym} 1000 1050 0 0 {name=l48 sig_type=std_logic lab=ciIp}
N 980 1100 960 1100 {lab=VSS}
C {devices/lab_pin.sym} 960 1100 0 0 {name=l49 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 1300 0 0 {name=RAC2_I W=1u L=120u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1330 200 1350 {lab=vcm_if}
C {devices/lab_pin.sym} 200 1350 0 0 {name=l50 sig_type=std_logic lab=vcm_if}
N 200 1270 200 1250 {lab=ciIn}
C {devices/lab_pin.sym} 200 1250 0 0 {name=l51 sig_type=std_logic lab=ciIn}
N 180 1300 160 1300 {lab=VSS}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 600 1300 0 0 {name=CAC1_Q W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 600 1270 600 1250 {lab=ciQp}
C {devices/lab_pin.sym} 600 1250 0 0 {name=l53 sig_type=std_logic lab=ciQp}
N 600 1330 600 1350 {lab=pqp}
C {devices/lab_pin.sym} 600 1350 0 0 {name=l54 sig_type=std_logic lab=pqp}
C {symbols/cap_mim_2f0fF.sym} 1000 1300 0 0 {name=CAC2_Q W=45e-6 L=45e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1000 1270 1000 1250 {lab=ciQn}
C {devices/lab_pin.sym} 1000 1250 0 0 {name=l55 sig_type=std_logic lab=ciQn}
N 1000 1330 1000 1350 {lab=pqn}
C {devices/lab_pin.sym} 1000 1350 0 0 {name=l56 sig_type=std_logic lab=pqn}
C {symbols/ppolyf_u_1k.sym} 200 1500 0 0 {name=RAC1_Q W=1u L=120u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1530 200 1550 {lab=vcm_if}
C {devices/lab_pin.sym} 200 1550 0 0 {name=l57 sig_type=std_logic lab=vcm_if}
N 200 1470 200 1450 {lab=ciQp}
C {devices/lab_pin.sym} 200 1450 0 0 {name=l58 sig_type=std_logic lab=ciQp}
N 180 1500 160 1500 {lab=VSS}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l59 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 600 1500 0 0 {name=RAC2_Q W=1u L=120u model=ppolyf_u_1k spiceprefix=X m=1}
N 600 1530 600 1550 {lab=vcm_if}
C {devices/lab_pin.sym} 600 1550 0 0 {name=l60 sig_type=std_logic lab=vcm_if}
N 600 1470 600 1450 {lab=ciQn}
C {devices/lab_pin.sym} 600 1450 0 0 {name=l61 sig_type=std_logic lab=ciQn}
N 580 1500 560 1500 {lab=VSS}
C {devices/lab_pin.sym} 560 1500 0 0 {name=l62 sig_type=std_logic lab=VSS}
C {cbpf_biquad1.sym} 200 1700 0 0 {name=XBF1 }
N 90 1650 70 1650 {lab=ciIp}
C {devices/lab_pin.sym} 70 1650 0 0 {name=l63 sig_type=std_logic lab=ciIp}
N 90 1670 70 1670 {lab=ciIn}
C {devices/lab_pin.sym} 70 1670 0 0 {name=l64 sig_type=std_logic lab=ciIn}
N 90 1690 70 1690 {lab=ciQp}
C {devices/lab_pin.sym} 70 1690 0 0 {name=l65 sig_type=std_logic lab=ciQp}
N 90 1710 70 1710 {lab=ciQn}
C {devices/lab_pin.sym} 70 1710 0 0 {name=l66 sig_type=std_logic lab=ciQn}
N 90 1730 70 1730 {lab=VTN}
C {devices/lab_pin.sym} 70 1730 0 0 {name=l67 sig_type=std_logic lab=VTN}
N 90 1750 70 1750 {lab=vcm_if}
C {devices/lab_pin.sym} 70 1750 0 0 {name=l68 sig_type=std_logic lab=vcm_if}
N 310 1650 330 1650 {lab=b1ip}
C {devices/lab_pin.sym} 330 1650 0 1 {name=l69 sig_type=std_logic lab=b1ip}
N 310 1670 330 1670 {lab=b1in}
C {devices/lab_pin.sym} 330 1670 0 1 {name=l70 sig_type=std_logic lab=b1in}
N 310 1690 330 1690 {lab=b1qp}
C {devices/lab_pin.sym} 330 1690 0 1 {name=l71 sig_type=std_logic lab=b1qp}
N 310 1710 330 1710 {lab=b1qn}
C {devices/lab_pin.sym} 330 1710 0 1 {name=l72 sig_type=std_logic lab=b1qn}
N 310 1730 330 1730 {lab=VDD}
C {devices/lab_pin.sym} 330 1730 0 1 {name=l73 sig_type=std_logic lab=VDD}
N 310 1750 330 1750 {lab=VSS}
C {devices/lab_pin.sym} 330 1750 0 1 {name=l74 sig_type=std_logic lab=VSS}
C {cbpf_biquad2.sym} 600 1700 0 0 {name=XBF2 }
N 490 1650 470 1650 {lab=b1ip}
C {devices/lab_pin.sym} 470 1650 0 0 {name=l75 sig_type=std_logic lab=b1ip}
N 490 1670 470 1670 {lab=b1in}
C {devices/lab_pin.sym} 470 1670 0 0 {name=l76 sig_type=std_logic lab=b1in}
N 490 1690 470 1690 {lab=b1qp}
C {devices/lab_pin.sym} 470 1690 0 0 {name=l77 sig_type=std_logic lab=b1qp}
N 490 1710 470 1710 {lab=b1qn}
C {devices/lab_pin.sym} 470 1710 0 0 {name=l78 sig_type=std_logic lab=b1qn}
N 490 1730 470 1730 {lab=VTN}
C {devices/lab_pin.sym} 470 1730 0 0 {name=l79 sig_type=std_logic lab=VTN}
N 490 1750 470 1750 {lab=vcm_if}
C {devices/lab_pin.sym} 470 1750 0 0 {name=l80 sig_type=std_logic lab=vcm_if}
N 710 1650 730 1650 {lab=b2ip}
C {devices/lab_pin.sym} 730 1650 0 1 {name=l81 sig_type=std_logic lab=b2ip}
N 710 1670 730 1670 {lab=b2in}
C {devices/lab_pin.sym} 730 1670 0 1 {name=l82 sig_type=std_logic lab=b2in}
N 710 1690 730 1690 {lab=b2qp}
C {devices/lab_pin.sym} 730 1690 0 1 {name=l83 sig_type=std_logic lab=b2qp}
N 710 1710 730 1710 {lab=b2qn}
C {devices/lab_pin.sym} 730 1710 0 1 {name=l84 sig_type=std_logic lab=b2qn}
N 710 1730 730 1730 {lab=VDD}
C {devices/lab_pin.sym} 730 1730 0 1 {name=l85 sig_type=std_logic lab=VDD}
N 710 1750 730 1750 {lab=VSS}
C {devices/lab_pin.sym} 730 1750 0 1 {name=l86 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 1900 0 0 {name=MP_VI L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1930 220 1950 {lab=iref_vi}
C {devices/lab_pin.sym} 220 1950 0 0 {name=l87 sig_type=std_logic lab=iref_vi}
N 180 1900 160 1900 {lab=pb_v}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l88 sig_type=std_logic lab=pb_v}
N 220 1870 220 1850 {lab=VDD}
C {devices/lab_pin.sym} 220 1850 0 0 {name=l89 sig_type=std_logic lab=VDD}
N 220 1900 240 1900 {lab=VDD}
C {devices/lab_pin.sym} 240 1900 0 1 {name=l90 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 600 1900 0 0 {name=MP_VQ L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 620 1930 620 1950 {lab=iref_vq}
C {devices/lab_pin.sym} 620 1950 0 0 {name=l91 sig_type=std_logic lab=iref_vq}
N 580 1900 560 1900 {lab=pb_v}
C {devices/lab_pin.sym} 560 1900 0 0 {name=l92 sig_type=std_logic lab=pb_v}
N 620 1870 620 1850 {lab=VDD}
C {devices/lab_pin.sym} 620 1850 0 0 {name=l93 sig_type=std_logic lab=VDD}
N 620 1900 640 1900 {lab=VDD}
C {devices/lab_pin.sym} 640 1900 0 1 {name=l94 sig_type=std_logic lab=VDD}
C {vga_chain_r5.sym} 1000 1910 0 0 {name=XVGA_I }
N 890 1830 870 1830 {lab=b2ip}
C {devices/lab_pin.sym} 870 1830 0 0 {name=l95 sig_type=std_logic lab=b2ip}
N 890 1850 870 1850 {lab=b2in}
C {devices/lab_pin.sym} 870 1850 0 0 {name=l96 sig_type=std_logic lab=b2in}
N 890 1870 870 1870 {lab=G1A}
C {devices/lab_pin.sym} 870 1870 0 0 {name=l97 sig_type=std_logic lab=G1A}
N 890 1890 870 1890 {lab=G1B}
C {devices/lab_pin.sym} 870 1890 0 0 {name=l98 sig_type=std_logic lab=G1B}
N 890 1910 870 1910 {lab=G2A}
C {devices/lab_pin.sym} 870 1910 0 0 {name=l99 sig_type=std_logic lab=G2A}
N 890 1930 870 1930 {lab=G2B}
C {devices/lab_pin.sym} 870 1930 0 0 {name=l100 sig_type=std_logic lab=G2B}
N 890 1950 870 1950 {lab=G3A}
C {devices/lab_pin.sym} 870 1950 0 0 {name=l101 sig_type=std_logic lab=G3A}
N 890 1970 870 1970 {lab=G3B}
C {devices/lab_pin.sym} 870 1970 0 0 {name=l102 sig_type=std_logic lab=G3B}
N 890 1990 870 1990 {lab=iref_vi}
C {devices/lab_pin.sym} 870 1990 0 0 {name=l103 sig_type=std_logic lab=iref_vi}
N 1110 1830 1130 1830 {lab=OUTIP}
C {devices/lab_pin.sym} 1130 1830 0 1 {name=l104 sig_type=std_logic lab=OUTIP}
N 1110 1850 1130 1850 {lab=OUTIN}
C {devices/lab_pin.sym} 1130 1850 0 1 {name=l105 sig_type=std_logic lab=OUTIN}
N 1110 1870 1130 1870 {lab=VDD}
C {devices/lab_pin.sym} 1130 1870 0 1 {name=l106 sig_type=std_logic lab=VDD}
N 1110 1890 1130 1890 {lab=VSS}
C {devices/lab_pin.sym} 1130 1890 0 1 {name=l107 sig_type=std_logic lab=VSS}
C {vga_chain_r5.sym} 200 2150 0 0 {name=XVGA_Q }
N 90 2070 70 2070 {lab=b2qp}
C {devices/lab_pin.sym} 70 2070 0 0 {name=l108 sig_type=std_logic lab=b2qp}
N 90 2090 70 2090 {lab=b2qn}
C {devices/lab_pin.sym} 70 2090 0 0 {name=l109 sig_type=std_logic lab=b2qn}
N 90 2110 70 2110 {lab=G1A}
C {devices/lab_pin.sym} 70 2110 0 0 {name=l110 sig_type=std_logic lab=G1A}
N 90 2130 70 2130 {lab=G1B}
C {devices/lab_pin.sym} 70 2130 0 0 {name=l111 sig_type=std_logic lab=G1B}
N 90 2150 70 2150 {lab=G2A}
C {devices/lab_pin.sym} 70 2150 0 0 {name=l112 sig_type=std_logic lab=G2A}
N 90 2170 70 2170 {lab=G2B}
C {devices/lab_pin.sym} 70 2170 0 0 {name=l113 sig_type=std_logic lab=G2B}
N 90 2190 70 2190 {lab=G3A}
C {devices/lab_pin.sym} 70 2190 0 0 {name=l114 sig_type=std_logic lab=G3A}
N 90 2210 70 2210 {lab=G3B}
C {devices/lab_pin.sym} 70 2210 0 0 {name=l115 sig_type=std_logic lab=G3B}
N 90 2230 70 2230 {lab=iref_vq}
C {devices/lab_pin.sym} 70 2230 0 0 {name=l116 sig_type=std_logic lab=iref_vq}
N 310 2070 330 2070 {lab=OUTQP}
C {devices/lab_pin.sym} 330 2070 0 1 {name=l117 sig_type=std_logic lab=OUTQP}
N 310 2090 330 2090 {lab=OUTQN}
C {devices/lab_pin.sym} 330 2090 0 1 {name=l118 sig_type=std_logic lab=OUTQN}
N 310 2110 330 2110 {lab=VDD}
C {devices/lab_pin.sym} 330 2110 0 1 {name=l119 sig_type=std_logic lab=VDD}
N 310 2130 330 2130 {lab=VSS}
C {devices/lab_pin.sym} 330 2130 0 1 {name=l120 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 2700 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
