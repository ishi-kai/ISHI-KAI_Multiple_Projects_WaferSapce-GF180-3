v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}

T {3rd-order passive loop filter (referenced to VDDV for Maneatis supply rejection)} 100 80 0 0 0.6 0.6 {}
C {devices/iopin.sym} -100 300 0 0 {name=p0 lab=VC}
C {devices/opin.sym} -100 330 0 0 {name=p1 lab=VT}
C {devices/iopin.sym} -100 360 0 0 {name=p2 lab=VREF_CAP}
C {devices/iopin.sym} -100 390 0 0 {name=p3 lab=VSS}
C {symbols/ppolyf_u_1k.sym} 200 300 0 0 {name=RZ W=1u L=10u model=ppolyf_u_1k spiceprefix=X m=1}
N 200 330 200 350 {lab=z}
C {devices/lab_pin.sym} 200 350 0 0 {name=l1 sig_type=std_logic lab=z}
N 200 270 200 250 {lab=VC}
C {devices/lab_pin.sym} 200 250 0 0 {name=l2 sig_type=std_logic lab=VC}
N 180 300 160 300 {lab=VSS}
C {devices/lab_pin.sym} 160 300 0 0 {name=l3 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 520 300 0 0 {name=C1 W=77e-6 L=77e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=5}
N 520 270 520 250 {lab=z}
C {devices/lab_pin.sym} 520 250 0 0 {name=l4 sig_type=std_logic lab=z}
N 520 330 520 350 {lab=VREF_CAP}
C {devices/lab_pin.sym} 520 350 0 0 {name=l5 sig_type=std_logic lab=VREF_CAP}
C {symbols/cap_mim_2f0fF.sym} 840 300 0 0 {name=C2 W=49.5e-6 L=49.5e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 840 270 840 250 {lab=VC}
C {devices/lab_pin.sym} 840 250 0 0 {name=l6 sig_type=std_logic lab=VC}
N 840 330 840 350 {lab=VREF_CAP}
C {devices/lab_pin.sym} 840 350 0 0 {name=l7 sig_type=std_logic lab=VREF_CAP}
C {symbols/ppolyf_u_1k.sym} 1160 300 0 0 {name=RVT W=2u L=4u model=ppolyf_u_1k spiceprefix=X m=1}
N 1160 330 1160 350 {lab=VT}
C {devices/lab_pin.sym} 1160 350 0 0 {name=l8 sig_type=std_logic lab=VT}
N 1160 270 1160 250 {lab=VC}
C {devices/lab_pin.sym} 1160 250 0 0 {name=l9 sig_type=std_logic lab=VC}
N 1140 300 1120 300 {lab=VSS}
C {devices/lab_pin.sym} 1120 300 0 0 {name=l10 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1480 300 0 0 {name=C3 W=22e-6 L=22e-6 model=cap_mim_2f0_m4m5_noshield spiceprefix=X m=1}
N 1480 270 1480 250 {lab=VT}
C {devices/lab_pin.sym} 1480 250 0 0 {name=l11 sig_type=std_logic lab=VT}
N 1480 330 1480 350 {lab=VREF_CAP}
C {devices/lab_pin.sym} 1480 350 0 0 {name=l12 sig_type=std_logic lab=VREF_CAP}
C {devices/title.sym} 160 800 0 0 {name=l_title author="GNSS AFE rev.5 / GF180MCU"}
