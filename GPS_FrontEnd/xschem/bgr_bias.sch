v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Vertical-PNP (1:8) Bandgap Reference + 8-ch Wide-Swing Cascode 50uA Current Dist} 100 80 0 0 0.6 0.6 {}
T {BGR core: Q1(1x) // R2A(25k) vs R1(3.05k) + Q2(8x) // R2B(25k) -> 48 uA zero-TC (rev.5b)} 100 190 0 0 0.4 0.4 {layer=8}
T {2-Stage Error OTA (Stage 1 drains oa/ob ~ 0.9V -> Stage 2 MN_S2 -> diode MP_S2)} 100 990 0 0 0.4 0.4 {layer=8}
T {Wide-swing PMOS cascode bias (pbc_bg = VDD - Vthp - 2*Vov) + source-follower startup} 100 1390 0 0 0.4 0.4 {layer=8}
T {Zero-TC VCM_BG (~0.80 V) & VBG_MON (~1.22 V) + 8-ch 48uA wide-swing cascode outputs} 100 1790 0 0 0.4 0.4 {layer=8}
T {current distribution outputs 0-3} 100 2390 0 0 0.4 0.4 {layer=8}
T {current distribution outputs 4-7} 100 2790 0 0 0.4 0.4 {layer=8}
C {devices/opin.sym} -100 300 0 0 {name=p0 lab=I_LNA}
C {devices/opin.sym} -100 330 0 0 {name=p1 lab=I_GM}
C {devices/opin.sym} -100 360 0 0 {name=p2 lab=I_TIA}
C {devices/opin.sym} -100 390 0 0 {name=p3 lab=I_CBPF}
C {devices/opin.sym} -100 420 0 0 {name=p4 lab=I_VGA}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=I_VCO}
C {devices/opin.sym} -100 480 0 0 {name=p6 lab=I_CP}
C {devices/opin.sym} -100 510 0 0 {name=p7 lab=I_AUX}
C {devices/opin.sym} -100 540 0 0 {name=p8 lab=VCM_BG}
C {devices/opin.sym} -100 570 0 0 {name=p9 lab=VBG_MON}
C {devices/iopin.sym} -100 600 0 0 {name=p10 lab=VDD}
C {devices/iopin.sym} -100 630 0 0 {name=p11 lab=VSS}
C {symbols/pfet_03v3.sym} 200 300 0 0 {name=MP1 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 330 220 350 {lab=p1}
C {devices/lab_pin.sym} 220 350 0 0 {name=l1 sig_type=std_logic lab=p1}
N 180 300 160 300 {lab=pb_bg}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=pb_bg}
N 220 270 220 250 {lab=VDD}
C {devices/lab_pin.sym} 220 250 0 0 {name=l3 sig_type=std_logic lab=VDD}
N 220 300 240 300 {lab=VDD}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 300 0 0 {name=MP1C L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 330 540 350 {lab=va}
C {devices/lab_pin.sym} 540 350 0 0 {name=l5 sig_type=std_logic lab=va}
N 500 300 480 300 {lab=pbc_bg}
C {devices/lab_pin.sym} 480 300 0 0 {name=l6 sig_type=std_logic lab=pbc_bg}
N 540 270 540 250 {lab=p1}
C {devices/lab_pin.sym} 540 250 0 0 {name=l7 sig_type=std_logic lab=p1}
N 540 300 560 300 {lab=VDD}
C {devices/lab_pin.sym} 560 300 0 1 {name=l8 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 300 0 0 {name=MP2 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 330 860 350 {lab=p2}
C {devices/lab_pin.sym} 860 350 0 0 {name=l9 sig_type=std_logic lab=p2}
N 820 300 800 300 {lab=pb_bg}
C {devices/lab_pin.sym} 800 300 0 0 {name=l10 sig_type=std_logic lab=pb_bg}
N 860 270 860 250 {lab=VDD}
C {devices/lab_pin.sym} 860 250 0 0 {name=l11 sig_type=std_logic lab=VDD}
N 860 300 880 300 {lab=VDD}
C {devices/lab_pin.sym} 880 300 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 300 0 0 {name=MP2C L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 330 1180 350 {lab=vb}
C {devices/lab_pin.sym} 1180 350 0 0 {name=l13 sig_type=std_logic lab=vb}
N 1140 300 1120 300 {lab=pbc_bg}
C {devices/lab_pin.sym} 1120 300 0 0 {name=l14 sig_type=std_logic lab=pbc_bg}
N 1180 270 1180 250 {lab=p2}
C {devices/lab_pin.sym} 1180 250 0 0 {name=l15 sig_type=std_logic lab=p2}
N 1180 300 1200 300 {lab=VDD}
C {devices/lab_pin.sym} 1200 300 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {symbols/pnp_05p00x05p00.sym} 200 500 0 0 {name=Q1 model=pnp_05p00x05p00 spiceprefix=X m=1}
N 220 530 220 550 {lab=VSS}
C {devices/lab_pin.sym} 220 550 0 0 {name=l17 sig_type=std_logic lab=VSS}
N 180 500 160 500 {lab=VSS}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=VSS}
N 220 470 220 450 {lab=va}
C {devices/lab_pin.sym} 220 450 0 0 {name=l19 sig_type=std_logic lab=va}
C {symbols/ppolyf_u_1k.sym} 520 500 0 0 {name=R2_DUM1 W=2u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 530 520 550 {lab=VSS}
C {devices/lab_pin.sym} 520 550 0 0 {name=l20 sig_type=std_logic lab=VSS}
N 520 470 520 450 {lab=VSS}
C {devices/lab_pin.sym} 520 450 0 0 {name=l21 sig_type=std_logic lab=VSS}
N 500 500 480 500 {lab=VSS}
C {devices/lab_pin.sym} 480 500 0 0 {name=l22 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 500 0 0 {name=R2A W=2u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 530 840 550 {lab=VSS}
C {devices/lab_pin.sym} 840 550 0 0 {name=l23 sig_type=std_logic lab=VSS}
N 840 470 840 450 {lab=va}
C {devices/lab_pin.sym} 840 450 0 0 {name=l24 sig_type=std_logic lab=va}
N 820 500 800 500 {lab=VSS}
C {devices/lab_pin.sym} 800 500 0 0 {name=l25 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 500 0 0 {name=R2B W=2u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 530 1160 550 {lab=VSS}
C {devices/lab_pin.sym} 1160 550 0 0 {name=l26 sig_type=std_logic lab=VSS}
N 1160 470 1160 450 {lab=vb}
C {devices/lab_pin.sym} 1160 450 0 0 {name=l27 sig_type=std_logic lab=vb}
N 1140 500 1120 500 {lab=VSS}
C {devices/lab_pin.sym} 1120 500 0 0 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 700 0 0 {name=R2_DUM2 W=2u L=50u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 730 200 750 {lab=VSS}
C {devices/lab_pin.sym} 200 750 0 0 {name=l29 sig_type=std_logic lab=VSS}
N 200 670 200 650 {lab=VSS}
C {devices/lab_pin.sym} 200 650 0 0 {name=l30 sig_type=std_logic lab=VSS}
N 180 700 160 700 {lab=VSS}
C {devices/lab_pin.sym} 160 700 0 0 {name=l31 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 700 0 0 {name=R1_DUM1 W=2u L=6.1u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 730 520 750 {lab=VSS}
C {devices/lab_pin.sym} 520 750 0 0 {name=l32 sig_type=std_logic lab=VSS}
N 520 670 520 650 {lab=VSS}
C {devices/lab_pin.sym} 520 650 0 0 {name=l33 sig_type=std_logic lab=VSS}
N 500 700 480 700 {lab=VSS}
C {devices/lab_pin.sym} 480 700 0 0 {name=l34 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 700 0 0 {name=R1 W=2u L=6.1u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 730 840 750 {lab=ve2}
C {devices/lab_pin.sym} 840 750 0 0 {name=l35 sig_type=std_logic lab=ve2}
N 840 670 840 650 {lab=vb}
C {devices/lab_pin.sym} 840 650 0 0 {name=l36 sig_type=std_logic lab=vb}
N 820 700 800 700 {lab=VSS}
C {devices/lab_pin.sym} 800 700 0 0 {name=l37 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 700 0 0 {name=R1_DUM2 W=2u L=6.1u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 730 1160 750 {lab=VSS}
C {devices/lab_pin.sym} 1160 750 0 0 {name=l38 sig_type=std_logic lab=VSS}
N 1160 670 1160 650 {lab=VSS}
C {devices/lab_pin.sym} 1160 650 0 0 {name=l39 sig_type=std_logic lab=VSS}
N 1140 700 1120 700 {lab=VSS}
C {devices/lab_pin.sym} 1120 700 0 0 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/pnp_05p00x05p00.sym} 200 900 0 0 {name=Q2 model=pnp_05p00x05p00 spiceprefix=X m=8}
N 220 930 220 950 {lab=VSS}
C {devices/lab_pin.sym} 220 950 0 0 {name=l41 sig_type=std_logic lab=VSS}
N 180 900 160 900 {lab=VSS}
C {devices/lab_pin.sym} 160 900 0 0 {name=l42 sig_type=std_logic lab=VSS}
N 220 870 220 850 {lab=ve2}
C {devices/lab_pin.sym} 220 850 0 0 {name=l43 sig_type=std_logic lab=ve2}
C {symbols/pfet_03v3.sym} 200 1100 0 0 {name=MOT L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1130 220 1150 {lab=ot}
C {devices/lab_pin.sym} 220 1150 0 0 {name=l44 sig_type=std_logic lab=ot}
N 180 1100 160 1100 {lab=pb_bg}
C {devices/lab_pin.sym} 160 1100 0 0 {name=l45 sig_type=std_logic lab=pb_bg}
N 220 1070 220 1050 {lab=VDD}
C {devices/lab_pin.sym} 220 1050 0 0 {name=l46 sig_type=std_logic lab=VDD}
N 220 1100 240 1100 {lab=VDD}
C {devices/lab_pin.sym} 240 1100 0 1 {name=l47 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 1100 0 0 {name=MO1 L=4u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 1130 540 1150 {lab=oa}
C {devices/lab_pin.sym} 540 1150 0 0 {name=l48 sig_type=std_logic lab=oa}
N 500 1100 480 1100 {lab=va}
C {devices/lab_pin.sym} 480 1100 0 0 {name=l49 sig_type=std_logic lab=va}
N 540 1070 540 1050 {lab=ot}
C {devices/lab_pin.sym} 540 1050 0 0 {name=l50 sig_type=std_logic lab=ot}
N 540 1100 560 1100 {lab=VDD}
C {devices/lab_pin.sym} 560 1100 0 1 {name=l51 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 1100 0 0 {name=MO2 L=4u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1130 860 1150 {lab=ob}
C {devices/lab_pin.sym} 860 1150 0 0 {name=l52 sig_type=std_logic lab=ob}
N 820 1100 800 1100 {lab=vb}
C {devices/lab_pin.sym} 800 1100 0 0 {name=l53 sig_type=std_logic lab=vb}
N 860 1070 860 1050 {lab=ot}
C {devices/lab_pin.sym} 860 1050 0 0 {name=l54 sig_type=std_logic lab=ot}
N 860 1100 880 1100 {lab=VDD}
C {devices/lab_pin.sym} 880 1100 0 1 {name=l55 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1160 1100 0 0 {name=MOL1 L=4u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1180 1070 1180 1050 {lab=oa}
C {devices/lab_pin.sym} 1180 1050 0 0 {name=l56 sig_type=std_logic lab=oa}
N 1140 1100 1120 1100 {lab=oa}
C {devices/lab_pin.sym} 1120 1100 0 0 {name=l57 sig_type=std_logic lab=oa}
N 1180 1130 1180 1150 {lab=VSS}
C {devices/lab_pin.sym} 1180 1150 0 0 {name=l58 sig_type=std_logic lab=VSS}
N 1180 1100 1200 1100 {lab=VSS}
C {devices/lab_pin.sym} 1200 1100 0 1 {name=l59 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1300 0 0 {name=MOL2 L=4u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1270 220 1250 {lab=ob}
C {devices/lab_pin.sym} 220 1250 0 0 {name=l60 sig_type=std_logic lab=ob}
N 180 1300 160 1300 {lab=oa}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l61 sig_type=std_logic lab=oa}
N 220 1330 220 1350 {lab=VSS}
C {devices/lab_pin.sym} 220 1350 0 0 {name=l62 sig_type=std_logic lab=VSS}
N 220 1300 240 1300 {lab=VSS}
C {devices/lab_pin.sym} 240 1300 0 1 {name=l63 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 520 1300 0 0 {name=MN_S2 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1270 540 1250 {lab=pb_bg}
C {devices/lab_pin.sym} 540 1250 0 0 {name=l64 sig_type=std_logic lab=pb_bg}
N 500 1300 480 1300 {lab=ob}
C {devices/lab_pin.sym} 480 1300 0 0 {name=l65 sig_type=std_logic lab=ob}
N 540 1330 540 1350 {lab=VSS}
C {devices/lab_pin.sym} 540 1350 0 0 {name=l66 sig_type=std_logic lab=VSS}
N 540 1300 560 1300 {lab=VSS}
C {devices/lab_pin.sym} 560 1300 0 1 {name=l67 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 1300 0 0 {name=MP_S2 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 1330 860 1350 {lab=pb_bg}
C {devices/lab_pin.sym} 860 1350 0 0 {name=l68 sig_type=std_logic lab=pb_bg}
N 820 1300 800 1300 {lab=pb_bg}
C {devices/lab_pin.sym} 800 1300 0 0 {name=l69 sig_type=std_logic lab=pb_bg}
N 860 1270 860 1250 {lab=VDD}
C {devices/lab_pin.sym} 860 1250 0 0 {name=l70 sig_type=std_logic lab=VDD}
N 860 1300 880 1300 {lab=VDD}
C {devices/lab_pin.sym} 880 1300 0 1 {name=l71 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 1160 1300 0 0 {name=CC_BG W=40e-6 L=40e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1160 1270 1160 1250 {lab=ob}
C {devices/lab_pin.sym} 1160 1250 0 0 {name=l72 sig_type=std_logic lab=ob}
N 1160 1330 1160 1350 {lab=VSS}
C {devices/lab_pin.sym} 1160 1350 0 0 {name=l73 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 1500 0 0 {name=MP_MON L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1530 220 1550 {lab=nb_mon}
C {devices/lab_pin.sym} 220 1550 0 0 {name=l74 sig_type=std_logic lab=nb_mon}
N 180 1500 160 1500 {lab=pb_bg}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l75 sig_type=std_logic lab=pb_bg}
N 220 1470 220 1450 {lab=VDD}
C {devices/lab_pin.sym} 220 1450 0 0 {name=l76 sig_type=std_logic lab=VDD}
N 220 1500 240 1500 {lab=VDD}
C {devices/lab_pin.sym} 240 1500 0 1 {name=l77 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 520 1500 0 0 {name=MN_MON L=2u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1470 540 1450 {lab=nb_mon}
C {devices/lab_pin.sym} 540 1450 0 0 {name=l78 sig_type=std_logic lab=nb_mon}
N 500 1500 480 1500 {lab=nb_mon}
C {devices/lab_pin.sym} 480 1500 0 0 {name=l79 sig_type=std_logic lab=nb_mon}
N 540 1530 540 1550 {lab=VSS}
C {devices/lab_pin.sym} 540 1550 0 0 {name=l80 sig_type=std_logic lab=VSS}
N 540 1500 560 1500 {lab=VSS}
C {devices/lab_pin.sym} 560 1500 0 1 {name=l81 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 1500 0 0 {name=MN_CB L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1470 860 1450 {lab=pbc_bg}
C {devices/lab_pin.sym} 860 1450 0 0 {name=l82 sig_type=std_logic lab=pbc_bg}
N 820 1500 800 1500 {lab=nb_mon}
C {devices/lab_pin.sym} 800 1500 0 0 {name=l83 sig_type=std_logic lab=nb_mon}
N 860 1530 860 1550 {lab=VSS}
C {devices/lab_pin.sym} 860 1550 0 0 {name=l84 sig_type=std_logic lab=VSS}
N 860 1500 880 1500 {lab=VSS}
C {devices/lab_pin.sym} 880 1500 0 1 {name=l85 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 1160 1500 0 0 {name=MP_CB L=2u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 1530 1180 1550 {lab=pbc_bg}
C {devices/lab_pin.sym} 1180 1550 0 0 {name=l86 sig_type=std_logic lab=pbc_bg}
N 1140 1500 1120 1500 {lab=pbc_bg}
C {devices/lab_pin.sym} 1120 1500 0 0 {name=l87 sig_type=std_logic lab=pbc_bg}
N 1180 1470 1180 1450 {lab=VDD}
C {devices/lab_pin.sym} 1180 1450 0 0 {name=l88 sig_type=std_logic lab=VDD}
N 1180 1500 1200 1500 {lab=VDD}
C {devices/lab_pin.sym} 1200 1500 0 1 {name=l89 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1700 0 0 {name=MSP_SU L=20u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1730 220 1750 {lab=st}
C {devices/lab_pin.sym} 220 1750 0 0 {name=l90 sig_type=std_logic lab=st}
N 180 1700 160 1700 {lab=VSS}
C {devices/lab_pin.sym} 160 1700 0 0 {name=l91 sig_type=std_logic lab=VSS}
N 220 1670 220 1650 {lab=VDD}
C {devices/lab_pin.sym} 220 1650 0 0 {name=l92 sig_type=std_logic lab=VDD}
N 220 1700 240 1700 {lab=VDD}
C {devices/lab_pin.sym} 240 1700 0 1 {name=l93 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 520 1700 0 0 {name=MSN_SU L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 540 1670 540 1650 {lab=st}
C {devices/lab_pin.sym} 540 1650 0 0 {name=l94 sig_type=std_logic lab=st}
N 500 1700 480 1700 {lab=VBG_MON}
C {devices/lab_pin.sym} 480 1700 0 0 {name=l95 sig_type=std_logic lab=VBG_MON}
N 540 1730 540 1750 {lab=VSS}
C {devices/lab_pin.sym} 540 1750 0 0 {name=l96 sig_type=std_logic lab=VSS}
N 540 1700 560 1700 {lab=VSS}
C {devices/lab_pin.sym} 560 1700 0 1 {name=l97 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 840 1700 0 0 {name=MSU L=2u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 860 1670 860 1650 {lab=VDD}
C {devices/lab_pin.sym} 860 1650 0 0 {name=l98 sig_type=std_logic lab=VDD}
N 820 1700 800 1700 {lab=st}
C {devices/lab_pin.sym} 800 1700 0 0 {name=l99 sig_type=std_logic lab=st}
N 860 1730 860 1750 {lab=ob}
C {devices/lab_pin.sym} 860 1750 0 0 {name=l100 sig_type=std_logic lab=ob}
N 860 1700 880 1700 {lab=VSS}
C {devices/lab_pin.sym} 880 1700 0 1 {name=l101 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 1900 0 0 {name=MPV1 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1930 220 1950 {lab=pv1}
C {devices/lab_pin.sym} 220 1950 0 0 {name=l102 sig_type=std_logic lab=pv1}
N 180 1900 160 1900 {lab=pb_bg}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l103 sig_type=std_logic lab=pb_bg}
N 220 1870 220 1850 {lab=VDD}
C {devices/lab_pin.sym} 220 1850 0 0 {name=l104 sig_type=std_logic lab=VDD}
N 220 1900 240 1900 {lab=VDD}
C {devices/lab_pin.sym} 240 1900 0 1 {name=l105 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 1900 0 0 {name=MPV1C L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 1930 540 1950 {lab=VCM_BG}
C {devices/lab_pin.sym} 540 1950 0 0 {name=l106 sig_type=std_logic lab=VCM_BG}
N 500 1900 480 1900 {lab=pbc_bg}
C {devices/lab_pin.sym} 480 1900 0 0 {name=l107 sig_type=std_logic lab=pbc_bg}
N 540 1870 540 1850 {lab=pv1}
C {devices/lab_pin.sym} 540 1850 0 0 {name=l108 sig_type=std_logic lab=pv1}
N 540 1900 560 1900 {lab=VDD}
C {devices/lab_pin.sym} 560 1900 0 1 {name=l109 sig_type=std_logic lab=VDD}
C {symbols/ppolyf_u_1k.sym} 840 1900 0 0 {name=RVCM_DUM1 W=2u L=34u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 1930 840 1950 {lab=VSS}
C {devices/lab_pin.sym} 840 1950 0 0 {name=l110 sig_type=std_logic lab=VSS}
N 840 1870 840 1850 {lab=VSS}
C {devices/lab_pin.sym} 840 1850 0 0 {name=l111 sig_type=std_logic lab=VSS}
N 820 1900 800 1900 {lab=VSS}
C {devices/lab_pin.sym} 800 1900 0 0 {name=l112 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 1160 1900 0 0 {name=RVCM W=2u L=34u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 1930 1160 1950 {lab=VSS}
C {devices/lab_pin.sym} 1160 1950 0 0 {name=l113 sig_type=std_logic lab=VSS}
N 1160 1870 1160 1850 {lab=VCM_BG}
C {devices/lab_pin.sym} 1160 1850 0 0 {name=l114 sig_type=std_logic lab=VCM_BG}
N 1140 1900 1120 1900 {lab=VSS}
C {devices/lab_pin.sym} 1120 1900 0 0 {name=l115 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 2100 0 0 {name=RVCM_DUM2 W=2u L=34u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 2130 200 2150 {lab=VSS}
C {devices/lab_pin.sym} 200 2150 0 0 {name=l116 sig_type=std_logic lab=VSS}
N 200 2070 200 2050 {lab=VSS}
C {devices/lab_pin.sym} 200 2050 0 0 {name=l117 sig_type=std_logic lab=VSS}
N 180 2100 160 2100 {lab=VSS}
C {devices/lab_pin.sym} 160 2100 0 0 {name=l118 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 520 2100 0 0 {name=CVCM W=25e-6 L=25e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 520 2070 520 2050 {lab=VCM_BG}
C {devices/lab_pin.sym} 520 2050 0 0 {name=l119 sig_type=std_logic lab=VCM_BG}
N 520 2130 520 2150 {lab=VSS}
C {devices/lab_pin.sym} 520 2150 0 0 {name=l120 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 840 2100 0 0 {name=MPV2 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 2130 860 2150 {lab=pv2}
C {devices/lab_pin.sym} 860 2150 0 0 {name=l121 sig_type=std_logic lab=pv2}
N 820 2100 800 2100 {lab=pb_bg}
C {devices/lab_pin.sym} 800 2100 0 0 {name=l122 sig_type=std_logic lab=pb_bg}
N 860 2070 860 2050 {lab=VDD}
C {devices/lab_pin.sym} 860 2050 0 0 {name=l123 sig_type=std_logic lab=VDD}
N 860 2100 880 2100 {lab=VDD}
C {devices/lab_pin.sym} 880 2100 0 1 {name=l124 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 2100 0 0 {name=MPV2C L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2130 1180 2150 {lab=VBG_MON}
C {devices/lab_pin.sym} 1180 2150 0 0 {name=l125 sig_type=std_logic lab=VBG_MON}
N 1140 2100 1120 2100 {lab=pbc_bg}
C {devices/lab_pin.sym} 1120 2100 0 0 {name=l126 sig_type=std_logic lab=pbc_bg}
N 1180 2070 1180 2050 {lab=pv2}
C {devices/lab_pin.sym} 1180 2050 0 0 {name=l127 sig_type=std_logic lab=pv2}
N 1180 2100 1200 2100 {lab=VDD}
C {devices/lab_pin.sym} 1200 2100 0 1 {name=l128 sig_type=std_logic lab=VDD}
C {symbols/ppolyf_u_1k.sym} 200 2300 0 0 {name=RVBG_DUM1 W=2u L=52u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 2330 200 2350 {lab=VSS}
C {devices/lab_pin.sym} 200 2350 0 0 {name=l129 sig_type=std_logic lab=VSS}
N 200 2270 200 2250 {lab=VSS}
C {devices/lab_pin.sym} 200 2250 0 0 {name=l130 sig_type=std_logic lab=VSS}
N 180 2300 160 2300 {lab=VSS}
C {devices/lab_pin.sym} 160 2300 0 0 {name=l131 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 520 2300 0 0 {name=RVBG W=2u L=52u model=ppolyf_u_1k spiceprefix=X m=1}
N 520 2330 520 2350 {lab=VSS}
C {devices/lab_pin.sym} 520 2350 0 0 {name=l132 sig_type=std_logic lab=VSS}
N 520 2270 520 2250 {lab=VBG_MON}
C {devices/lab_pin.sym} 520 2250 0 0 {name=l133 sig_type=std_logic lab=VBG_MON}
N 500 2300 480 2300 {lab=VSS}
C {devices/lab_pin.sym} 480 2300 0 0 {name=l134 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k.sym} 840 2300 0 0 {name=RVBG_DUM2 W=2u L=52u model=ppolyf_u_1k spiceprefix=X m=1}
N 840 2330 840 2350 {lab=VSS}
C {devices/lab_pin.sym} 840 2350 0 0 {name=l135 sig_type=std_logic lab=VSS}
N 840 2270 840 2250 {lab=VSS}
C {devices/lab_pin.sym} 840 2250 0 0 {name=l136 sig_type=std_logic lab=VSS}
N 820 2300 800 2300 {lab=VSS}
C {devices/lab_pin.sym} 800 2300 0 0 {name=l137 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 2500 0 0 {name=MPD_0 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 2530 220 2550 {lab=pd_0}
C {devices/lab_pin.sym} 220 2550 0 0 {name=l138 sig_type=std_logic lab=pd_0}
N 180 2500 160 2500 {lab=pb_bg}
C {devices/lab_pin.sym} 160 2500 0 0 {name=l139 sig_type=std_logic lab=pb_bg}
N 220 2470 220 2450 {lab=VDD}
C {devices/lab_pin.sym} 220 2450 0 0 {name=l140 sig_type=std_logic lab=VDD}
N 220 2500 240 2500 {lab=VDD}
C {devices/lab_pin.sym} 240 2500 0 1 {name=l141 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 2500 0 0 {name=MPDC_0 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2530 540 2550 {lab=I_LNA}
C {devices/lab_pin.sym} 540 2550 0 0 {name=l142 sig_type=std_logic lab=I_LNA}
N 500 2500 480 2500 {lab=pbc_bg}
C {devices/lab_pin.sym} 480 2500 0 0 {name=l143 sig_type=std_logic lab=pbc_bg}
N 540 2470 540 2450 {lab=pd_0}
C {devices/lab_pin.sym} 540 2450 0 0 {name=l144 sig_type=std_logic lab=pd_0}
N 540 2500 560 2500 {lab=VDD}
C {devices/lab_pin.sym} 560 2500 0 1 {name=l145 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 2500 0 0 {name=MPD_1 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 2530 860 2550 {lab=pd_1}
C {devices/lab_pin.sym} 860 2550 0 0 {name=l146 sig_type=std_logic lab=pd_1}
N 820 2500 800 2500 {lab=pb_bg}
C {devices/lab_pin.sym} 800 2500 0 0 {name=l147 sig_type=std_logic lab=pb_bg}
N 860 2470 860 2450 {lab=VDD}
C {devices/lab_pin.sym} 860 2450 0 0 {name=l148 sig_type=std_logic lab=VDD}
N 860 2500 880 2500 {lab=VDD}
C {devices/lab_pin.sym} 880 2500 0 1 {name=l149 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 2500 0 0 {name=MPDC_1 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2530 1180 2550 {lab=I_GM}
C {devices/lab_pin.sym} 1180 2550 0 0 {name=l150 sig_type=std_logic lab=I_GM}
N 1140 2500 1120 2500 {lab=pbc_bg}
C {devices/lab_pin.sym} 1120 2500 0 0 {name=l151 sig_type=std_logic lab=pbc_bg}
N 1180 2470 1180 2450 {lab=pd_1}
C {devices/lab_pin.sym} 1180 2450 0 0 {name=l152 sig_type=std_logic lab=pd_1}
N 1180 2500 1200 2500 {lab=VDD}
C {devices/lab_pin.sym} 1200 2500 0 1 {name=l153 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 2700 0 0 {name=MPD_2 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 2730 220 2750 {lab=pd_2}
C {devices/lab_pin.sym} 220 2750 0 0 {name=l154 sig_type=std_logic lab=pd_2}
N 180 2700 160 2700 {lab=pb_bg}
C {devices/lab_pin.sym} 160 2700 0 0 {name=l155 sig_type=std_logic lab=pb_bg}
N 220 2670 220 2650 {lab=VDD}
C {devices/lab_pin.sym} 220 2650 0 0 {name=l156 sig_type=std_logic lab=VDD}
N 220 2700 240 2700 {lab=VDD}
C {devices/lab_pin.sym} 240 2700 0 1 {name=l157 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 2700 0 0 {name=MPDC_2 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2730 540 2750 {lab=I_TIA}
C {devices/lab_pin.sym} 540 2750 0 0 {name=l158 sig_type=std_logic lab=I_TIA}
N 500 2700 480 2700 {lab=pbc_bg}
C {devices/lab_pin.sym} 480 2700 0 0 {name=l159 sig_type=std_logic lab=pbc_bg}
N 540 2670 540 2650 {lab=pd_2}
C {devices/lab_pin.sym} 540 2650 0 0 {name=l160 sig_type=std_logic lab=pd_2}
N 540 2700 560 2700 {lab=VDD}
C {devices/lab_pin.sym} 560 2700 0 1 {name=l161 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 2700 0 0 {name=MPD_3 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 2730 860 2750 {lab=pd_3}
C {devices/lab_pin.sym} 860 2750 0 0 {name=l162 sig_type=std_logic lab=pd_3}
N 820 2700 800 2700 {lab=pb_bg}
C {devices/lab_pin.sym} 800 2700 0 0 {name=l163 sig_type=std_logic lab=pb_bg}
N 860 2670 860 2650 {lab=VDD}
C {devices/lab_pin.sym} 860 2650 0 0 {name=l164 sig_type=std_logic lab=VDD}
N 860 2700 880 2700 {lab=VDD}
C {devices/lab_pin.sym} 880 2700 0 1 {name=l165 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 2700 0 0 {name=MPDC_3 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2730 1180 2750 {lab=I_CBPF}
C {devices/lab_pin.sym} 1180 2750 0 0 {name=l166 sig_type=std_logic lab=I_CBPF}
N 1140 2700 1120 2700 {lab=pbc_bg}
C {devices/lab_pin.sym} 1120 2700 0 0 {name=l167 sig_type=std_logic lab=pbc_bg}
N 1180 2670 1180 2650 {lab=pd_3}
C {devices/lab_pin.sym} 1180 2650 0 0 {name=l168 sig_type=std_logic lab=pd_3}
N 1180 2700 1200 2700 {lab=VDD}
C {devices/lab_pin.sym} 1200 2700 0 1 {name=l169 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 2900 0 0 {name=MPD_4 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 2930 220 2950 {lab=pd_4}
C {devices/lab_pin.sym} 220 2950 0 0 {name=l170 sig_type=std_logic lab=pd_4}
N 180 2900 160 2900 {lab=pb_bg}
C {devices/lab_pin.sym} 160 2900 0 0 {name=l171 sig_type=std_logic lab=pb_bg}
N 220 2870 220 2850 {lab=VDD}
C {devices/lab_pin.sym} 220 2850 0 0 {name=l172 sig_type=std_logic lab=VDD}
N 220 2900 240 2900 {lab=VDD}
C {devices/lab_pin.sym} 240 2900 0 1 {name=l173 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 2900 0 0 {name=MPDC_4 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 2930 540 2950 {lab=I_VGA}
C {devices/lab_pin.sym} 540 2950 0 0 {name=l174 sig_type=std_logic lab=I_VGA}
N 500 2900 480 2900 {lab=pbc_bg}
C {devices/lab_pin.sym} 480 2900 0 0 {name=l175 sig_type=std_logic lab=pbc_bg}
N 540 2870 540 2850 {lab=pd_4}
C {devices/lab_pin.sym} 540 2850 0 0 {name=l176 sig_type=std_logic lab=pd_4}
N 540 2900 560 2900 {lab=VDD}
C {devices/lab_pin.sym} 560 2900 0 1 {name=l177 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 2900 0 0 {name=MPD_5 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 2930 860 2950 {lab=pd_5}
C {devices/lab_pin.sym} 860 2950 0 0 {name=l178 sig_type=std_logic lab=pd_5}
N 820 2900 800 2900 {lab=pb_bg}
C {devices/lab_pin.sym} 800 2900 0 0 {name=l179 sig_type=std_logic lab=pb_bg}
N 860 2870 860 2850 {lab=VDD}
C {devices/lab_pin.sym} 860 2850 0 0 {name=l180 sig_type=std_logic lab=VDD}
N 860 2900 880 2900 {lab=VDD}
C {devices/lab_pin.sym} 880 2900 0 1 {name=l181 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 2900 0 0 {name=MPDC_5 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 2930 1180 2950 {lab=I_VCO}
C {devices/lab_pin.sym} 1180 2950 0 0 {name=l182 sig_type=std_logic lab=I_VCO}
N 1140 2900 1120 2900 {lab=pbc_bg}
C {devices/lab_pin.sym} 1120 2900 0 0 {name=l183 sig_type=std_logic lab=pbc_bg}
N 1180 2870 1180 2850 {lab=pd_5}
C {devices/lab_pin.sym} 1180 2850 0 0 {name=l184 sig_type=std_logic lab=pd_5}
N 1180 2900 1200 2900 {lab=VDD}
C {devices/lab_pin.sym} 1200 2900 0 1 {name=l185 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 3100 0 0 {name=MPD_6 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 3130 220 3150 {lab=pd_6}
C {devices/lab_pin.sym} 220 3150 0 0 {name=l186 sig_type=std_logic lab=pd_6}
N 180 3100 160 3100 {lab=pb_bg}
C {devices/lab_pin.sym} 160 3100 0 0 {name=l187 sig_type=std_logic lab=pb_bg}
N 220 3070 220 3050 {lab=VDD}
C {devices/lab_pin.sym} 220 3050 0 0 {name=l188 sig_type=std_logic lab=VDD}
N 220 3100 240 3100 {lab=VDD}
C {devices/lab_pin.sym} 240 3100 0 1 {name=l189 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 520 3100 0 0 {name=MPDC_6 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 540 3130 540 3150 {lab=I_CP}
C {devices/lab_pin.sym} 540 3150 0 0 {name=l190 sig_type=std_logic lab=I_CP}
N 500 3100 480 3100 {lab=pbc_bg}
C {devices/lab_pin.sym} 480 3100 0 0 {name=l191 sig_type=std_logic lab=pbc_bg}
N 540 3070 540 3050 {lab=pd_6}
C {devices/lab_pin.sym} 540 3050 0 0 {name=l192 sig_type=std_logic lab=pd_6}
N 540 3100 560 3100 {lab=VDD}
C {devices/lab_pin.sym} 560 3100 0 1 {name=l193 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 840 3100 0 0 {name=MPD_7 L=2u W=64u nf=8 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 860 3130 860 3150 {lab=pd_7}
C {devices/lab_pin.sym} 860 3150 0 0 {name=l194 sig_type=std_logic lab=pd_7}
N 820 3100 800 3100 {lab=pb_bg}
C {devices/lab_pin.sym} 800 3100 0 0 {name=l195 sig_type=std_logic lab=pb_bg}
N 860 3070 860 3050 {lab=VDD}
C {devices/lab_pin.sym} 860 3050 0 0 {name=l196 sig_type=std_logic lab=VDD}
N 860 3100 880 3100 {lab=VDD}
C {devices/lab_pin.sym} 880 3100 0 1 {name=l197 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1160 3100 0 0 {name=MPDC_7 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1180 3130 1180 3150 {lab=I_AUX}
C {devices/lab_pin.sym} 1180 3150 0 0 {name=l198 sig_type=std_logic lab=I_AUX}
N 1140 3100 1120 3100 {lab=pbc_bg}
C {devices/lab_pin.sym} 1120 3100 0 0 {name=l199 sig_type=std_logic lab=pbc_bg}
N 1180 3070 1180 3050 {lab=pd_7}
C {devices/lab_pin.sym} 1180 3050 0 0 {name=l200 sig_type=std_logic lab=pd_7}
N 1180 3100 1200 3100 {lab=VDD}
C {devices/lab_pin.sym} 1200 3100 0 1 {name=l201 sig_type=std_logic lab=VDD}
C {devices/title.sym} 160 3600 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
