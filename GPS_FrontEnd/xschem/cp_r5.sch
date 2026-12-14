v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {Wide-Swing Cascode Current-Steering CP + 1/2 Dummies + Rail-to-Rail Buffer} 100 80 0 0 0.6 0.6 {}
T {local wide-swing cascode bias from 50 uA IREF (matched cascoded mirrors for <0.3% UP/DN match)} 100 190 0 0 0.4 0.4 {layer=8}
T {Main 100 uA wide-swing cascode current-steering leg + 1/2 dummy switches} 100 990 0 0 0.4 0.4 {layer=8}
T {Boost leg (HI=1 adds +100 uA wide-swing cascode leg)} 100 1590 0 0 0.4 0.4 {layer=8}
C {devices/ipin.sym} -100 300 0 0 {name=p0 lab=UPB}
C {devices/ipin.sym} -100 330 0 0 {name=p1 lab=DN}
C {devices/ipin.sym} -100 360 0 0 {name=p2 lab=DNB}
C {devices/ipin.sym} -100 390 0 0 {name=p3 lab=IREF}
C {devices/ipin.sym} -100 420 0 0 {name=p4 lab=HI}
C {devices/opin.sym} -100 450 0 0 {name=p5 lab=OUT}
C {devices/iopin.sym} -100 480 0 0 {name=p6 lab=VDD}
C {devices/iopin.sym} -100 510 0 0 {name=p7 lab=VSS}
C {symbols/nfet_03v3.sym} 200 300 0 0 {name=MN_LOCC L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 270 220 250 {lab=IREF}
C {devices/lab_pin.sym} 220 250 0 0 {name=l1 sig_type=std_logic lab=IREF}
N 180 300 160 300 {lab=nbc}
C {devices/lab_pin.sym} 160 300 0 0 {name=l2 sig_type=std_logic lab=nbc}
N 220 330 220 350 {lab=nl0}
C {devices/lab_pin.sym} 220 350 0 0 {name=l3 sig_type=std_logic lab=nl0}
N 220 300 240 300 {lab=VSS}
C {devices/lab_pin.sym} 240 300 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 300 0 0 {name=MN_LOC L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 270 520 250 {lab=nl0}
C {devices/lab_pin.sym} 520 250 0 0 {name=l5 sig_type=std_logic lab=nl0}
N 480 300 460 300 {lab=IREF}
C {devices/lab_pin.sym} 460 300 0 0 {name=l6 sig_type=std_logic lab=IREF}
N 520 330 520 350 {lab=VSS}
C {devices/lab_pin.sym} 520 350 0 0 {name=l7 sig_type=std_logic lab=VSS}
N 520 300 540 300 {lab=VSS}
C {devices/lab_pin.sym} 540 300 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 300 0 0 {name=MN_P1 L=2u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 270 820 250 {lab=np1}
C {devices/lab_pin.sym} 820 250 0 0 {name=l9 sig_type=std_logic lab=np1}
N 780 300 760 300 {lab=IREF}
C {devices/lab_pin.sym} 760 300 0 0 {name=l10 sig_type=std_logic lab=IREF}
N 820 330 820 350 {lab=VSS}
C {devices/lab_pin.sym} 820 350 0 0 {name=l11 sig_type=std_logic lab=VSS}
N 820 300 840 300 {lab=VSS}
C {devices/lab_pin.sym} 840 300 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 300 0 0 {name=MN_P1C L=1u W=16u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 270 1120 250 {lab=pb}
C {devices/lab_pin.sym} 1120 250 0 0 {name=l13 sig_type=std_logic lab=pb}
N 1080 300 1060 300 {lab=nbc}
C {devices/lab_pin.sym} 1060 300 0 0 {name=l14 sig_type=std_logic lab=nbc}
N 1120 330 1120 350 {lab=np1}
C {devices/lab_pin.sym} 1120 350 0 0 {name=l15 sig_type=std_logic lab=np1}
N 1120 300 1140 300 {lab=VSS}
C {devices/lab_pin.sym} 1140 300 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 200 500 0 0 {name=MP_LOC L=2u W=48u nf=6 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 530 220 550 {lab=pl0}
C {devices/lab_pin.sym} 220 550 0 0 {name=l17 sig_type=std_logic lab=pl0}
N 180 500 160 500 {lab=pb}
C {devices/lab_pin.sym} 160 500 0 0 {name=l18 sig_type=std_logic lab=pb}
N 220 470 220 450 {lab=VDD}
C {devices/lab_pin.sym} 220 450 0 0 {name=l19 sig_type=std_logic lab=VDD}
N 220 500 240 500 {lab=VDD}
C {devices/lab_pin.sym} 240 500 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 500 0 0 {name=MP_LOCC L=1u W=48u nf=6 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 530 520 550 {lab=pb}
C {devices/lab_pin.sym} 520 550 0 0 {name=l21 sig_type=std_logic lab=pb}
N 480 500 460 500 {lab=pbc}
C {devices/lab_pin.sym} 460 500 0 0 {name=l22 sig_type=std_logic lab=pbc}
N 520 470 520 450 {lab=pl0}
C {devices/lab_pin.sym} 520 450 0 0 {name=l23 sig_type=std_logic lab=pl0}
N 520 500 540 500 {lab=VDD}
C {devices/lab_pin.sym} 540 500 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 500 0 0 {name=MP_NC L=2u W=12u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 530 820 550 {lab=nbc}
C {devices/lab_pin.sym} 820 550 0 0 {name=l25 sig_type=std_logic lab=nbc}
N 780 500 760 500 {lab=pb}
C {devices/lab_pin.sym} 760 500 0 0 {name=l26 sig_type=std_logic lab=pb}
N 820 470 820 450 {lab=VDD}
C {devices/lab_pin.sym} 820 450 0 0 {name=l27 sig_type=std_logic lab=VDD}
N 820 500 840 500 {lab=VDD}
C {devices/lab_pin.sym} 840 500 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 1100 500 0 0 {name=MN_WS L=2u W=1u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 470 1120 450 {lab=nbc}
C {devices/lab_pin.sym} 1120 450 0 0 {name=l29 sig_type=std_logic lab=nbc}
N 1080 500 1060 500 {lab=nbc}
C {devices/lab_pin.sym} 1060 500 0 0 {name=l30 sig_type=std_logic lab=nbc}
N 1120 530 1120 550 {lab=VSS}
C {devices/lab_pin.sym} 1120 550 0 0 {name=l31 sig_type=std_logic lab=VSS}
N 1120 500 1140 500 {lab=VSS}
C {devices/lab_pin.sym} 1140 500 0 1 {name=l32 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 700 0 0 {name=MN_SU L=1u W=2u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 670 220 650 {lab=VDD}
C {devices/lab_pin.sym} 220 650 0 0 {name=l33 sig_type=std_logic lab=VDD}
N 180 700 160 700 {lab=IREF}
C {devices/lab_pin.sym} 160 700 0 0 {name=l34 sig_type=std_logic lab=IREF}
N 220 730 220 750 {lab=nbc}
C {devices/lab_pin.sym} 220 750 0 0 {name=l35 sig_type=std_logic lab=nbc}
N 220 700 240 700 {lab=VSS}
C {devices/lab_pin.sym} 240 700 0 1 {name=l36 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 700 0 0 {name=MN_PC L=2u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 670 520 650 {lab=pbc}
C {devices/lab_pin.sym} 520 650 0 0 {name=l37 sig_type=std_logic lab=pbc}
N 480 700 460 700 {lab=IREF}
C {devices/lab_pin.sym} 460 700 0 0 {name=l38 sig_type=std_logic lab=IREF}
N 520 730 520 750 {lab=VSS}
C {devices/lab_pin.sym} 520 750 0 0 {name=l39 sig_type=std_logic lab=VSS}
N 520 700 540 700 {lab=VSS}
C {devices/lab_pin.sym} 540 700 0 1 {name=l40 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 800 700 0 0 {name=MP_WS L=2u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 730 820 750 {lab=pbc}
C {devices/lab_pin.sym} 820 750 0 0 {name=l41 sig_type=std_logic lab=pbc}
N 780 700 760 700 {lab=pbc}
C {devices/lab_pin.sym} 760 700 0 0 {name=l42 sig_type=std_logic lab=pbc}
N 820 670 820 650 {lab=VDD}
C {devices/lab_pin.sym} 820 650 0 0 {name=l43 sig_type=std_logic lab=VDD}
N 820 700 840 700 {lab=VDD}
C {devices/lab_pin.sym} 840 700 0 1 {name=l44 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 700 0 0 {name=MP_BUF L=2u W=48u nf=6 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 730 1120 750 {lab=iref_buf}
C {devices/lab_pin.sym} 1120 750 0 0 {name=l45 sig_type=std_logic lab=iref_buf}
N 1080 700 1060 700 {lab=pb}
C {devices/lab_pin.sym} 1060 700 0 0 {name=l46 sig_type=std_logic lab=pb}
N 1120 670 1120 650 {lab=VDD}
C {devices/lab_pin.sym} 1120 650 0 0 {name=l47 sig_type=std_logic lab=VDD}
N 1120 700 1140 700 {lab=VDD}
C {devices/lab_pin.sym} 1140 700 0 1 {name=l48 sig_type=std_logic lab=VDD}
C {r2r_buf.sym} 200 900 0 0 {name=XBUF }
N 90 880 70 880 {lab=OUT}
C {devices/lab_pin.sym} 70 880 0 0 {name=l49 sig_type=std_logic lab=OUT}
N 90 900 70 900 {lab=iref_buf}
C {devices/lab_pin.sym} 70 900 0 0 {name=l50 sig_type=std_logic lab=iref_buf}
N 310 880 330 880 {lab=vd}
C {devices/lab_pin.sym} 330 880 0 1 {name=l51 sig_type=std_logic lab=vd}
N 310 900 330 900 {lab=VDD}
C {devices/lab_pin.sym} 330 900 0 1 {name=l52 sig_type=std_logic lab=VDD}
N 310 920 330 920 {lab=VSS}
C {devices/lab_pin.sym} 330 920 0 1 {name=l53 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 500 900 0 0 {name=CVD W=32e-6 L=32e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 500 870 500 850 {lab=vd}
C {devices/lab_pin.sym} 500 850 0 0 {name=l54 sig_type=std_logic lab=vd}
N 500 930 500 950 {lab=VSS}
C {devices/lab_pin.sym} 500 950 0 0 {name=l55 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 1100 0 0 {name=XUD }
N 90 1080 70 1080 {lab=UPB}
C {devices/lab_pin.sym} 70 1080 0 0 {name=l56 sig_type=std_logic lab=UPB}
N 310 1080 330 1080 {lab=upd}
C {devices/lab_pin.sym} 330 1080 0 1 {name=l57 sig_type=std_logic lab=upd}
N 310 1100 330 1100 {lab=VDD}
C {devices/lab_pin.sym} 330 1100 0 1 {name=l58 sig_type=std_logic lab=VDD}
N 310 1120 330 1120 {lab=VSS}
C {devices/lab_pin.sym} 330 1120 0 1 {name=l59 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 1100 0 0 {name=MPC L=2u W=96u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1130 520 1150 {lab=p1}
C {devices/lab_pin.sym} 520 1150 0 0 {name=l60 sig_type=std_logic lab=p1}
N 480 1100 460 1100 {lab=pb}
C {devices/lab_pin.sym} 460 1100 0 0 {name=l61 sig_type=std_logic lab=pb}
N 520 1070 520 1050 {lab=VDD}
C {devices/lab_pin.sym} 520 1050 0 0 {name=l62 sig_type=std_logic lab=VDD}
N 520 1100 540 1100 {lab=VDD}
C {devices/lab_pin.sym} 540 1100 0 1 {name=l63 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 1100 0 0 {name=MPCC L=1u W=96u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 1130 820 1150 {lab=pc}
C {devices/lab_pin.sym} 820 1150 0 0 {name=l64 sig_type=std_logic lab=pc}
N 780 1100 760 1100 {lab=pbc}
C {devices/lab_pin.sym} 760 1100 0 0 {name=l65 sig_type=std_logic lab=pbc}
N 820 1070 820 1050 {lab=p1}
C {devices/lab_pin.sym} 820 1050 0 0 {name=l66 sig_type=std_logic lab=p1}
N 820 1100 840 1100 {lab=VDD}
C {devices/lab_pin.sym} 840 1100 0 1 {name=l67 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 1100 0 0 {name=MPS L=0.28u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 1130 1120 1150 {lab=OUT}
C {devices/lab_pin.sym} 1120 1150 0 0 {name=l68 sig_type=std_logic lab=OUT}
N 1080 1100 1060 1100 {lab=UPB}
C {devices/lab_pin.sym} 1060 1100 0 0 {name=l69 sig_type=std_logic lab=UPB}
N 1120 1070 1120 1050 {lab=pc}
C {devices/lab_pin.sym} 1120 1050 0 0 {name=l70 sig_type=std_logic lab=pc}
N 1120 1100 1140 1100 {lab=VDD}
C {devices/lab_pin.sym} 1140 1100 0 1 {name=l71 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1300 0 0 {name=MP_DUM L=0.28u W=4u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1330 220 1350 {lab=OUT}
C {devices/lab_pin.sym} 220 1350 0 0 {name=l72 sig_type=std_logic lab=OUT}
N 180 1300 160 1300 {lab=upd}
C {devices/lab_pin.sym} 160 1300 0 0 {name=l73 sig_type=std_logic lab=upd}
N 220 1270 220 1250 {lab=OUT}
C {devices/lab_pin.sym} 220 1250 0 0 {name=l74 sig_type=std_logic lab=OUT}
N 220 1300 240 1300 {lab=VDD}
C {devices/lab_pin.sym} 240 1300 0 1 {name=l75 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 1300 0 0 {name=MPD L=0.28u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1330 520 1350 {lab=vd}
C {devices/lab_pin.sym} 520 1350 0 0 {name=l76 sig_type=std_logic lab=vd}
N 480 1300 460 1300 {lab=upd}
C {devices/lab_pin.sym} 460 1300 0 0 {name=l77 sig_type=std_logic lab=upd}
N 520 1270 520 1250 {lab=pc}
C {devices/lab_pin.sym} 520 1250 0 0 {name=l78 sig_type=std_logic lab=pc}
N 520 1300 540 1300 {lab=VDD}
C {devices/lab_pin.sym} 540 1300 0 1 {name=l79 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 800 1300 0 0 {name=MNC L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1270 820 1250 {lab=n1}
C {devices/lab_pin.sym} 820 1250 0 0 {name=l80 sig_type=std_logic lab=n1}
N 780 1300 760 1300 {lab=IREF}
C {devices/lab_pin.sym} 760 1300 0 0 {name=l81 sig_type=std_logic lab=IREF}
N 820 1330 820 1350 {lab=VSS}
C {devices/lab_pin.sym} 820 1350 0 0 {name=l82 sig_type=std_logic lab=VSS}
N 820 1300 840 1300 {lab=VSS}
C {devices/lab_pin.sym} 840 1300 0 1 {name=l83 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 1300 0 0 {name=MNCC L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 1270 1120 1250 {lab=nc}
C {devices/lab_pin.sym} 1120 1250 0 0 {name=l84 sig_type=std_logic lab=nc}
N 1080 1300 1060 1300 {lab=nbc}
C {devices/lab_pin.sym} 1060 1300 0 0 {name=l85 sig_type=std_logic lab=nbc}
N 1120 1330 1120 1350 {lab=n1}
C {devices/lab_pin.sym} 1120 1350 0 0 {name=l86 sig_type=std_logic lab=n1}
N 1120 1300 1140 1300 {lab=VSS}
C {devices/lab_pin.sym} 1140 1300 0 1 {name=l87 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 1500 0 0 {name=MNS L=0.28u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 1470 220 1450 {lab=OUT}
C {devices/lab_pin.sym} 220 1450 0 0 {name=l88 sig_type=std_logic lab=OUT}
N 180 1500 160 1500 {lab=DN}
C {devices/lab_pin.sym} 160 1500 0 0 {name=l89 sig_type=std_logic lab=DN}
N 220 1530 220 1550 {lab=nc}
C {devices/lab_pin.sym} 220 1550 0 0 {name=l90 sig_type=std_logic lab=nc}
N 220 1500 240 1500 {lab=VSS}
C {devices/lab_pin.sym} 240 1500 0 1 {name=l91 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 1500 0 0 {name=MN_DUM L=0.28u W=1.5u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 1470 520 1450 {lab=OUT}
C {devices/lab_pin.sym} 520 1450 0 0 {name=l92 sig_type=std_logic lab=OUT}
N 480 1500 460 1500 {lab=DNB}
C {devices/lab_pin.sym} 460 1500 0 0 {name=l93 sig_type=std_logic lab=DNB}
N 520 1530 520 1550 {lab=OUT}
C {devices/lab_pin.sym} 520 1550 0 0 {name=l94 sig_type=std_logic lab=OUT}
N 520 1500 540 1500 {lab=VSS}
C {devices/lab_pin.sym} 540 1500 0 1 {name=l95 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 1500 0 0 {name=MND L=0.28u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1470 820 1450 {lab=vd}
C {devices/lab_pin.sym} 820 1450 0 0 {name=l96 sig_type=std_logic lab=vd}
N 780 1500 760 1500 {lab=DNB}
C {devices/lab_pin.sym} 760 1500 0 0 {name=l97 sig_type=std_logic lab=DNB}
N 820 1530 820 1550 {lab=nc}
C {devices/lab_pin.sym} 820 1550 0 0 {name=l98 sig_type=std_logic lab=nc}
N 820 1500 840 1500 {lab=VSS}
C {devices/lab_pin.sym} 840 1500 0 1 {name=l99 sig_type=std_logic lab=VSS}
C {inv_dig.sym} 200 1700 0 0 {name=XHI }
N 90 1680 70 1680 {lab=HI}
C {devices/lab_pin.sym} 70 1680 0 0 {name=l100 sig_type=std_logic lab=HI}
N 310 1680 330 1680 {lab=hib}
C {devices/lab_pin.sym} 330 1680 0 1 {name=l101 sig_type=std_logic lab=hib}
N 310 1700 330 1700 {lab=VDD}
C {devices/lab_pin.sym} 330 1700 0 1 {name=l102 sig_type=std_logic lab=VDD}
N 310 1720 330 1720 {lab=VSS}
C {devices/lab_pin.sym} 330 1720 0 1 {name=l103 sig_type=std_logic lab=VSS}
C {symbols/pfet_03v3.sym} 500 1700 0 0 {name=MPC2 L=2u W=96u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1730 520 1750 {lab=p2}
C {devices/lab_pin.sym} 520 1750 0 0 {name=l104 sig_type=std_logic lab=p2}
N 480 1700 460 1700 {lab=pb}
C {devices/lab_pin.sym} 460 1700 0 0 {name=l105 sig_type=std_logic lab=pb}
N 520 1670 520 1650 {lab=VDD}
C {devices/lab_pin.sym} 520 1650 0 0 {name=l106 sig_type=std_logic lab=VDD}
N 520 1700 540 1700 {lab=VDD}
C {devices/lab_pin.sym} 540 1700 0 1 {name=l107 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 800 1700 0 0 {name=MPCC2 L=1u W=96u nf=12 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 820 1730 820 1750 {lab=pc2}
C {devices/lab_pin.sym} 820 1750 0 0 {name=l108 sig_type=std_logic lab=pc2}
N 780 1700 760 1700 {lab=pbc}
C {devices/lab_pin.sym} 760 1700 0 0 {name=l109 sig_type=std_logic lab=pbc}
N 820 1670 820 1650 {lab=p2}
C {devices/lab_pin.sym} 820 1650 0 0 {name=l110 sig_type=std_logic lab=p2}
N 820 1700 840 1700 {lab=VDD}
C {devices/lab_pin.sym} 840 1700 0 1 {name=l111 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 1100 1700 0 0 {name=MPE2 L=0.28u W=24u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 1120 1730 1120 1750 {lab=pe2}
C {devices/lab_pin.sym} 1120 1750 0 0 {name=l112 sig_type=std_logic lab=pe2}
N 1080 1700 1060 1700 {lab=hib}
C {devices/lab_pin.sym} 1060 1700 0 0 {name=l113 sig_type=std_logic lab=hib}
N 1120 1670 1120 1650 {lab=pc2}
C {devices/lab_pin.sym} 1120 1650 0 0 {name=l114 sig_type=std_logic lab=pc2}
N 1120 1700 1140 1700 {lab=VDD}
C {devices/lab_pin.sym} 1140 1700 0 1 {name=l115 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 200 1900 0 0 {name=MPS2 L=0.28u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 220 1930 220 1950 {lab=OUT}
C {devices/lab_pin.sym} 220 1950 0 0 {name=l116 sig_type=std_logic lab=OUT}
N 180 1900 160 1900 {lab=UPB}
C {devices/lab_pin.sym} 160 1900 0 0 {name=l117 sig_type=std_logic lab=UPB}
N 220 1870 220 1850 {lab=pe2}
C {devices/lab_pin.sym} 220 1850 0 0 {name=l118 sig_type=std_logic lab=pe2}
N 220 1900 240 1900 {lab=VDD}
C {devices/lab_pin.sym} 240 1900 0 1 {name=l119 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 500 1900 0 0 {name=MPD2 L=0.28u W=8u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=pfet_03v3 spiceprefix=X}
N 520 1930 520 1950 {lab=vd}
C {devices/lab_pin.sym} 520 1950 0 0 {name=l120 sig_type=std_logic lab=vd}
N 480 1900 460 1900 {lab=upd}
C {devices/lab_pin.sym} 460 1900 0 0 {name=l121 sig_type=std_logic lab=upd}
N 520 1870 520 1850 {lab=pe2}
C {devices/lab_pin.sym} 520 1850 0 0 {name=l122 sig_type=std_logic lab=pe2}
N 520 1900 540 1900 {lab=VDD}
C {devices/lab_pin.sym} 540 1900 0 1 {name=l123 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 800 1900 0 0 {name=MNC2 L=2u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 1870 820 1850 {lab=n2}
C {devices/lab_pin.sym} 820 1850 0 0 {name=l124 sig_type=std_logic lab=n2}
N 780 1900 760 1900 {lab=IREF}
C {devices/lab_pin.sym} 760 1900 0 0 {name=l125 sig_type=std_logic lab=IREF}
N 820 1930 820 1950 {lab=VSS}
C {devices/lab_pin.sym} 820 1950 0 0 {name=l126 sig_type=std_logic lab=VSS}
N 820 1900 840 1900 {lab=VSS}
C {devices/lab_pin.sym} 840 1900 0 1 {name=l127 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 1100 1900 0 0 {name=MNCC2 L=1u W=32u nf=4 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 1120 1870 1120 1850 {lab=nc2}
C {devices/lab_pin.sym} 1120 1850 0 0 {name=l128 sig_type=std_logic lab=nc2}
N 1080 1900 1060 1900 {lab=nbc}
C {devices/lab_pin.sym} 1060 1900 0 0 {name=l129 sig_type=std_logic lab=nbc}
N 1120 1930 1120 1950 {lab=n2}
C {devices/lab_pin.sym} 1120 1950 0 0 {name=l130 sig_type=std_logic lab=n2}
N 1120 1900 1140 1900 {lab=VSS}
C {devices/lab_pin.sym} 1140 1900 0 1 {name=l131 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 200 2100 0 0 {name=MNE2 L=0.28u W=6u nf=2 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 220 2070 220 2050 {lab=ne2}
C {devices/lab_pin.sym} 220 2050 0 0 {name=l132 sig_type=std_logic lab=ne2}
N 180 2100 160 2100 {lab=HI}
C {devices/lab_pin.sym} 160 2100 0 0 {name=l133 sig_type=std_logic lab=HI}
N 220 2130 220 2150 {lab=nc2}
C {devices/lab_pin.sym} 220 2150 0 0 {name=l134 sig_type=std_logic lab=nc2}
N 220 2100 240 2100 {lab=VSS}
C {devices/lab_pin.sym} 240 2100 0 1 {name=l135 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 500 2100 0 0 {name=MNS2 L=0.28u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 520 2070 520 2050 {lab=OUT}
C {devices/lab_pin.sym} 520 2050 0 0 {name=l136 sig_type=std_logic lab=OUT}
N 480 2100 460 2100 {lab=DN}
C {devices/lab_pin.sym} 460 2100 0 0 {name=l137 sig_type=std_logic lab=DN}
N 520 2130 520 2150 {lab=ne2}
C {devices/lab_pin.sym} 520 2150 0 0 {name=l138 sig_type=std_logic lab=ne2}
N 520 2100 540 2100 {lab=VSS}
C {devices/lab_pin.sym} 540 2100 0 1 {name=l139 sig_type=std_logic lab=VSS}
C {symbols/nfet_03v3.sym} 800 2100 0 0 {name=MND2 L=0.28u W=3u nf=1 m=1 ad="'(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) * W/nf'" pd="'2*(int(nf/2)*0.53u + (nf-2*int(nf/2))*0.445u) + 2*int((nf+1)/2)*W/nf'" as="'((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) * W/nf'" ps="'2*((int((nf+1)/2)-1)*0.53u + (2-(nf-2*int(nf/2)))*0.445u) + 2*(int(nf/2)+1)*W/nf'" nrd="'0.26u / W'" nrs="'0.26u / W'" sa=0 sb=0 sd=0 model=nfet_03v3 spiceprefix=X}
N 820 2070 820 2050 {lab=vd}
C {devices/lab_pin.sym} 820 2050 0 0 {name=l140 sig_type=std_logic lab=vd}
N 780 2100 760 2100 {lab=DNB}
C {devices/lab_pin.sym} 760 2100 0 0 {name=l141 sig_type=std_logic lab=DNB}
N 820 2130 820 2150 {lab=ne2}
C {devices/lab_pin.sym} 820 2150 0 0 {name=l142 sig_type=std_logic lab=ne2}
N 820 2100 840 2100 {lab=VSS}
C {devices/lab_pin.sym} 840 2100 0 1 {name=l143 sig_type=std_logic lab=VSS}
C {devices/title.sym} 160 2600 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
