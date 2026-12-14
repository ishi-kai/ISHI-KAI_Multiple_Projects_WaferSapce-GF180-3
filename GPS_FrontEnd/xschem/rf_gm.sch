v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Complementary Class-AB RF Transconductor (Vds=1.65V headroom, Rout>1.4k, AC out)} 100 80 0 0 0.6 0.6 {}
T {local replica bias for 2 mA/branch NMOS+PMOS Class-AB (Vcm_out = VDD/2)} 100 190 0 0 0.4 0.4 {layer=8}
T {RF AC coupling to PMOS/NMOS gates (M4 bottom plate on low-Z input)} 100 590 0 0 0.4 0.4 {layer=8}
T {Complementary Class-AB differential Gm core (L=0.35u for high Rout)} 100 990 0 0 0.4 0.4 {layer=8}
T {Resistive CM sensing (20k+20k) + CMFB OTA -> vbp_gm locks Vcm_out = VDD/2} 100 1190 0 0 0.4 0.4 {layer=8}
T {AC coupling to passive mixer (2 pF, M4 bottom on rf_gm drains -> low parasitic C, zero DC in switches)} 100 1990 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=INP}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=INN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=IREF}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=OUTP}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=OUTN}
C {devices/iopin.sym} -100 450 0 0 {name=p5 lab=VDD}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=IREF}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=IREF}
N 180 300 160 300 {lab=IREF}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=IREF}
N 220 330 220 350 {lab=VSS}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=VSS}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MN_R1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=pbr}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=pbr}
N 480 300 460 300 {lab=IREF}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=IREF}
N 520 330 520 350 {lab=VSS}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 300 0 0 {name=MP_R1 L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 330 820 350 {lab=pbr}
C {devices/lab_pin.sym} 820 350 0 0 {name=l9 sig_type=std_logic lab=pbr}
N 780 300 760 300 {lab=pbr}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=pbr}
N 820 270 820 250 {lab=VDD}
C {devices/lab_pin.sym} 820 250 0 0 {name=l11 sig_type=std_logic lab=VDD}
N 820 300 840 300 {lab=VDD}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 300 0 0 {name=MP_NR L=2u W=80u nf=10 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 330 1120 350 {lab=vbn_gm}
C {devices/lab_pin.sym} 1120 350 0 0 {name=l13 sig_type=std_logic lab=vbn_gm}
N 1080 300 1060 300 {lab=pbr}
C {devices/lab_pin.sym} 1060 300 0 0 {name=l14 sig_type=std_logic lab=pbr}
N 1120 270 1120 250 {lab=VDD}
C {devices/lab_pin.sym} 1120 250 0 0 {name=l15 sig_type=std_logic lab=VDD}
N 1120 300 1140 300 {lab=VDD}
C {devices/lab_pin.sym} 1140 300 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 200 500 0 0 {name=MN_NR L=0.35u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 470 220 450 {lab=vbn_gm}
C {devices/lab_pin.sym} 220 450 0 0 {name=l17 sig_type=std_logic lab=vbn_gm}
N 180 500 160 500 {lab=vbn_gm}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=vbn_gm}
N 220 530 220 550 {lab=VSS}
C {devices/lab_pin.sym} 220 550 0 0 {name=l19 sig_type=std_logic lab=VSS}
N 220 500 240 500 {lab=VSS}
C {devices/lab_pin.sym} 240 500 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 500 500 0 0 {name=CBN W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 500 470 500 450 {lab=vbn_gm}
C {devices/lab_pin.sym} 500 450 0 0 {name=l21 sig_type=std_logic lab=vbn_gm}
N 500 530 500 550 {lab=VSS}
C {devices/lab_pin.sym} 500 550 0 0 {name=l22 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 700 0 0 {name=RBN_P W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 730 200 750 {lab=vbn_gm}
C {devices/lab_pin.sym} 200 750 0 0 {name=l23 sig_type=std_logic lab=vbn_gm}
N 200 670 200 650 {lab=gnp}
C {devices/lab_pin.sym} 200 650 0 0 {name=l24 sig_type=std_logic lab=gnp}
N 180 700 160 700 {lab=VSS}
C {devices/lab_pin.sym} 160 700 0 0 {name=l25 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 500 700 0 0 {name=RBN_N W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 500 730 500 750 {lab=vbn_gm}
C {devices/lab_pin.sym} 500 750 0 0 {name=l26 sig_type=std_logic lab=vbn_gm}
N 500 670 500 650 {lab=gnn}
C {devices/lab_pin.sym} 500 650 0 0 {name=l27 sig_type=std_logic lab=gnn}
N 480 700 460 700 {lab=VSS}
C {devices/lab_pin.sym} 460 700 0 0 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 700 0 0 {name=RBP_P W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 730 800 750 {lab=vbp_gm}
C {devices/lab_pin.sym} 800 750 0 0 {name=l29 sig_type=std_logic lab=vbp_gm}
N 800 670 800 650 {lab=gpp}
C {devices/lab_pin.sym} 800 650 0 0 {name=l30 sig_type=std_logic lab=gpp}
N 780 700 760 700 {lab=VSS}
C {devices/lab_pin.sym} 760 700 0 0 {name=l31 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 700 0 0 {name=RBP_N W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 730 1100 750 {lab=vbp_gm}
C {devices/lab_pin.sym} 1100 750 0 0 {name=l32 sig_type=std_logic lab=vbp_gm}
N 1100 670 1100 650 {lab=gpn}
C {devices/lab_pin.sym} 1100 650 0 0 {name=l33 sig_type=std_logic lab=gpn}
N 1080 700 1060 700 {lab=VSS}
C {devices/lab_pin.sym} 1060 700 0 0 {name=l34 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 200 900 0 0 {name=CN_P W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 870 200 850 {lab=gnp}
C {devices/lab_pin.sym} 200 850 0 0 {name=l35 sig_type=std_logic lab=gnp}
N 200 930 200 950 {lab=INP}
C {devices/lab_pin.sym} 200 950 0 0 {name=l36 sig_type=std_logic lab=INP}
C {symbols/cap_mim_2f0fF.sym} 500 900 0 0 {name=CN_N W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 500 870 500 850 {lab=gnn}
C {devices/lab_pin.sym} 500 850 0 0 {name=l37 sig_type=std_logic lab=gnn}
N 500 930 500 950 {lab=INN}
C {devices/lab_pin.sym} 500 950 0 0 {name=l38 sig_type=std_logic lab=INN}
C {symbols/cap_mim_2f0fF.sym} 800 900 0 0 {name=CP_P W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 800 870 800 850 {lab=gpp}
C {devices/lab_pin.sym} 800 850 0 0 {name=l39 sig_type=std_logic lab=gpp}
N 800 930 800 950 {lab=INP}
C {devices/lab_pin.sym} 800 950 0 0 {name=l40 sig_type=std_logic lab=INP}
C {symbols/cap_mim_2f0fF.sym} 1100 900 0 0 {name=CP_N W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1100 870 1100 850 {lab=gpn}
C {devices/lab_pin.sym} 1100 850 0 0 {name=l41 sig_type=std_logic lab=gpn}
N 1100 930 1100 950 {lab=INN}
C {devices/lab_pin.sym} 1100 950 0 0 {name=l42 sig_type=std_logic lab=INN}
C {symbols/nfet_03v3.sym} 200 1100 0 0 {name=MN_P L=0.35u W=48u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1070 220 1050 {lab=on_i}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l43 sig_type=std_logic lab=on_i}
N 180 1100 160 1100 {lab=gnp}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l44 sig_type=std_logic lab=gnp}
N 220 1130 220 1150 {lab=VSS}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l45 sig_type=std_logic lab=VSS}
N 220 1100 240 1100 {lab=VSS}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l46 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 1100 0 0 {name=MP_P L=0.35u W=128u nf=32 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1130 520 1150 {lab=on_i}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l47 sig_type=std_logic lab=on_i}
N 480 1100 460 1100 {lab=gpp}
C {devices/lab_pin.sym} 460 1100 0 0 {name=l48 sig_type=std_logic lab=gpp}
N 520 1070 520 1050 {lab=VDD}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l49 sig_type=std_logic lab=VDD}
N 520 1100 540 1100 {lab=VDD}
C {devices/lab_pin.sym} 540 1100 0 1 {name=l50 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 800 1100 0 0 {name=MN_N L=0.35u W=48u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1070 820 1050 {lab=op_i}
C {devices/lab_pin.sym} 820 1050 0 0 {name=l51 sig_type=std_logic lab=op_i}
N 780 1100 760 1100 {lab=gnn}
C {devices/lab_pin.sym} 760 1100 0 0 {name=l52 sig_type=std_logic lab=gnn}
N 820 1130 820 1150 {lab=VSS}
C {devices/lab_pin.sym} 820 1150 0 0 {name=l53 sig_type=std_logic lab=VSS}
N 820 1100 840 1100 {lab=VSS}
C {devices/lab_pin.sym} 840 1100 0 1 {name=l54 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 1100 0 0 {name=MP_N L=0.35u W=128u nf=32 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 1130 1120 1150 {lab=op_i}
C {devices/lab_pin.sym} 1120 1150 0 0 {name=l55 sig_type=std_logic lab=op_i}
N 1080 1100 1060 1100 {lab=gpn}
C {devices/lab_pin.sym} 1060 1100 0 0 {name=l56 sig_type=std_logic lab=gpn}
N 1120 1070 1120 1050 {lab=VDD}
C {devices/lab_pin.sym} 1120 1050 0 0 {name=l57 sig_type=std_logic lab=VDD}
N 1120 1100 1140 1100 {lab=VDD}
C {devices/lab_pin.sym} 1140 1100 0 1 {name=l58 sig_type=std_logic lab=VDD}
C {symbols/ppolyf_u_1k.sym} 200 1300 0 0 {name=RCM1 W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 1330 200 1350 {lab=vcm_o}
C {devices/lab_pin.sym} 200 1350 0 0 {name=l59 sig_type=std_logic lab=vcm_o}
N 200 1270 200 1250 {lab=op_i}
C {devices/lab_pin.sym} 200 1250 0 0 {name=l60 sig_type=std_logic lab=op_i}
N 180 1300 160 1300 {lab=VSS}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l61 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 500 1300 0 0 {name=RCM2 W=1u L=20u model=ppolyf_u_1k spiceprefix=X m=1}
N 500 1330 500 1350 {lab=vcm_o}
C {devices/lab_pin.sym} 500 1350 0 0 {name=l62 sig_type=std_logic lab=vcm_o}
N 500 1270 500 1250 {lab=on_i}
C {devices/lab_pin.sym} 500 1250 0 0 {name=l63 sig_type=std_logic lab=on_i}
N 480 1300 460 1300 {lab=VSS}
C {devices/lab_pin.sym} 460 1300 0 0 {name=l64 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 1300 0 0 {name=RVH W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 1330 800 1350 {lab=vcm_ref}
C {devices/lab_pin.sym} 800 1350 0 0 {name=l65 sig_type=std_logic lab=vcm_ref}
N 800 1270 800 1250 {lab=VDD}
C {devices/lab_pin.sym} 800 1250 0 0 {name=l66 sig_type=std_logic lab=VDD}
N 780 1300 760 1300 {lab=VSS}
C {devices/lab_pin.sym} 760 1300 0 0 {name=l67 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1100 1300 0 0 {name=RVL W=1u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 1100 1330 1100 1350 {lab=VSS}
C {devices/lab_pin.sym} 1100 1350 0 0 {name=l68 sig_type=std_logic lab=VSS}
N 1100 1270 1100 1250 {lab=vcm_ref}
C {devices/lab_pin.sym} 1100 1250 0 0 {name=l69 sig_type=std_logic lab=vcm_ref}
N 1080 1300 1060 1300 {lab=VSS}
C {devices/lab_pin.sym} 1060 1300 0 0 {name=l70 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1500 0 0 {name=MCMT L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1470 220 1450 {lab=cmt}
C {devices/lab_pin.sym} 220 1450 0 0 {name=l71 sig_type=std_logic lab=cmt}
N 180 1500 160 1500 {lab=IREF}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l72 sig_type=std_logic lab=IREF}
N 220 1530 220 1550 {lab=VSS}
C {devices/lab_pin.sym} 220 1550 0 0 {name=l73 sig_type=std_logic lab=VSS}
N 220 1500 240 1500 {lab=VSS}
C {devices/lab_pin.sym} 240 1500 0 1 {name=l74 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 1500 0 0 {name=MCM1 L=4u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 1470 520 1450 {lab=cmoa}
C {devices/lab_pin.sym} 520 1450 0 0 {name=l75 sig_type=std_logic lab=cmoa}
N 480 1500 460 1500 {lab=vcm_o}
C {devices/lab_pin.sym} 460 1500 0 0 {name=l76 sig_type=std_logic lab=vcm_o}
N 520 1530 520 1550 {lab=cmt}
C {devices/lab_pin.sym} 520 1550 0 0 {name=l77 sig_type=std_logic lab=cmt}
N 520 1500 540 1500 {lab=VSS}
C {devices/lab_pin.sym} 540 1500 0 1 {name=l78 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 1500 0 0 {name=MCM2 L=4u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1470 820 1450 {lab=vbp_gm}
C {devices/lab_pin.sym} 820 1450 0 0 {name=l79 sig_type=std_logic lab=vbp_gm}
N 780 1500 760 1500 {lab=vcm_ref}
C {devices/lab_pin.sym} 760 1500 0 0 {name=l80 sig_type=std_logic lab=vcm_ref}
N 820 1530 820 1550 {lab=cmt}
C {devices/lab_pin.sym} 820 1550 0 0 {name=l81 sig_type=std_logic lab=cmt}
N 820 1500 840 1500 {lab=VSS}
C {devices/lab_pin.sym} 840 1500 0 1 {name=l82 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1100 1500 0 0 {name=MPCM1 L=1u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 1530 1120 1550 {lab=cmoa}
C {devices/lab_pin.sym} 1120 1550 0 0 {name=l83 sig_type=std_logic lab=cmoa}
N 1080 1500 1060 1500 {lab=cmoa}
C {devices/lab_pin.sym} 1060 1500 0 0 {name=l84 sig_type=std_logic lab=cmoa}
N 1120 1470 1120 1450 {lab=VDD}
C {devices/lab_pin.sym} 1120 1450 0 0 {name=l85 sig_type=std_logic lab=VDD}
N 1120 1500 1140 1500 {lab=VDD}
C {devices/lab_pin.sym} 1140 1500 0 1 {name=l86 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1700 0 0 {name=MPCM2 L=1u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1730 220 1750 {lab=vbp_gm}
C {devices/lab_pin.sym} 220 1750 0 0 {name=l87 sig_type=std_logic lab=vbp_gm}
N 180 1700 160 1700 {lab=cmoa}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l88 sig_type=std_logic lab=cmoa}
N 220 1670 220 1650 {lab=VDD}
C {devices/lab_pin.sym} 220 1650 0 0 {name=l89 sig_type=std_logic lab=VDD}
N 220 1700 240 1700 {lab=VDD}
C {devices/lab_pin.sym} 240 1700 0 1 {name=l90 sig_type=std_logic lab=VDD}
C {symbols/ppolyf_u_1k.sym} 500 1700 0 0 {name=RM_P W=1u L=10u model=ppolyf_u_1k spiceprefix=X m=1}
N 500 1730 500 1750 {lab=mil_p}
C {devices/lab_pin.sym} 500 1750 0 0 {name=l91 sig_type=std_logic lab=mil_p}
N 500 1670 500 1650 {lab=on_i}
C {devices/lab_pin.sym} 500 1650 0 0 {name=l92 sig_type=std_logic lab=on_i}
N 480 1700 460 1700 {lab=VSS}
C {devices/lab_pin.sym} 460 1700 0 0 {name=l93 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 800 1700 0 0 {name=RM_N W=1u L=10u model=ppolyf_u_1k spiceprefix=X m=1}
N 800 1730 800 1750 {lab=mil_n}
C {devices/lab_pin.sym} 800 1750 0 0 {name=l94 sig_type=std_logic lab=mil_n}
N 800 1670 800 1650 {lab=op_i}
C {devices/lab_pin.sym} 800 1650 0 0 {name=l95 sig_type=std_logic lab=op_i}
N 780 1700 760 1700 {lab=VSS}
C {devices/lab_pin.sym} 760 1700 0 0 {name=l96 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1100 1700 0 0 {name=CM_P W=35e-6 L=35e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1100 1670 1100 1650 {lab=mil_p}
C {devices/lab_pin.sym} 1100 1650 0 0 {name=l97 sig_type=std_logic lab=mil_p}
N 1100 1730 1100 1750 {lab=vbp_gm}
C {devices/lab_pin.sym} 1100 1750 0 0 {name=l98 sig_type=std_logic lab=vbp_gm}
C {symbols/cap_mim_2f0fF.sym} 200 1900 0 0 {name=CM_N W=35e-6 L=35e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 1870 200 1850 {lab=mil_n}
C {devices/lab_pin.sym} 200 1850 0 0 {name=l99 sig_type=std_logic lab=mil_n}
N 200 1930 200 1950 {lab=vbp_gm}
C {devices/lab_pin.sym} 200 1950 0 0 {name=l100 sig_type=std_logic lab=vbp_gm}
C {symbols/cap_mim_2f0fF.sym} 200 2100 0 0 {name=CMIXP W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 200 2070 200 2050 {lab=OUTP}
C {devices/lab_pin.sym} 200 2050 0 0 {name=l101 sig_type=std_logic lab=OUTP}
N 200 2130 200 2150 {lab=op_i}
C {devices/lab_pin.sym} 200 2150 0 0 {name=l102 sig_type=std_logic lab=op_i}
C {symbols/cap_mim_2f0fF.sym} 500 2100 0 0 {name=CMIXN W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 500 2070 500 2050 {lab=OUTN}
C {devices/lab_pin.sym} 500 2050 0 0 {name=l103 sig_type=std_logic lab=OUTN}
N 500 2130 500 2150 {lab=on_i}
C {devices/lab_pin.sym} 500 2150 0 0 {name=l104 sig_type=std_logic lab=on_i}
C {devices/title.sym} 160 2600 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
