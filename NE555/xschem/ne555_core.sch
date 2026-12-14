v {xschem version=3.4.8RC file_version=1.3
* Copyright 2022 GlobalFoundries PDK Authors
*
* Licensed under the Apache License, Version 2.0 (the "License");
* you may not use this file except in compliance with the License.
* You may obtain a copy of the License at
*
*     https://www.apache.org/licenses/LICENSE-2.0
*
* Unless required by applicable law or agreed to in writing, software
* distributed under the License is distributed on an "AS IS" BASIS,
* WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
* See the License for the specific language governing permissions and
* limitations under the License.

}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 580 -540 1170 -80 {flags=graph
y1=-0.05
y2=0
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=m
x1=1.0225648
x2=4.3225647
divx=5
subdivx=1
node=i(vp)
color=4

unitx=1
dataset=-1}
B 2 580 -1000 1170 -540 {flags=graph
y1=-0
y2=67
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.0225648
x2=4.3225647
divx=5
subdivx=1



unitx=1
dataset=-1
color=4
node="\\"resistance; p i(vp) / -1 *\\""}
N -2560 -2020 -2560 -1960 {lab=P}
N -2560 -1900 -2560 -1840 {lab=#net1}
N -2560 -1780 -2560 -1720 {lab=#net2}
N -2560 -1660 -2560 -1600 {lab=M}
N -2620 -1930 -2580 -1930 {lab=B}
N -2620 -1810 -2580 -1810 {lab=B}
N -2620 -1690 -2580 -1690 {lab=B}
N -2620 -1810 -2620 -1690 {lab=B}
N -2620 -1930 -2620 -1810 {lab=B}
N -2700 -1810 -2620 -1810 {lab=B}
C {devices/code_shown.sym} 20 -160 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {devices/lab_pin.sym} -2560 -2020 0 0 {name=l2 sig_type=std_logic lab=P}
C {devices/lab_pin.sym} -2560 -1600 0 0 {name=l3 sig_type=std_logic lab=M}
C {devices/lab_pin.sym} -2700 -1810 0 0 {name=l4 sig_type=std_logic lab=B}
C {devices/code_shown.sym} 300 -440 0 0 {name=NGSPICE only_toplevel=true
value="
vp p 0 3.3
vm m 0 0
vb b 0 0

.control
op
print all
save all
dc vp 0 3.3 0.01
write ne555_core.raw
.endc
"}
C {devices/title.sym} 160 -30 0 0 {name=l5 author="GlobalFoundries PDK Authors"}
C {devices/launcher.sym} 65 -625 0 0 {name=h1
descr="Click left mouse button here with control key
pressed to load/unload waveforms in graph."
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw
"
}
C {gf180mcu_fd_pr/npolyf_u.sym} -2560 -1930 0 0 {name=R1
W=2e-6
L=132e-6
model=npolyf_u
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/npolyf_u.sym} -2560 -1810 0 0 {name=R2
W=2e-6
L=132e-6
model=npolyf_u
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/npolyf_u.sym} -2560 -1690 0 0 {name=R3
W=2e-6
L=132e-6
model=npolyf_u
spiceprefix=X
m=1}
