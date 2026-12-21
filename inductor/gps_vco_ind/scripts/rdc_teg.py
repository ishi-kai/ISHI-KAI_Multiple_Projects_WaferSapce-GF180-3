import sys; import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rdc import solve
f='/home/noritsuna/GPS/inductor/gps_vco_ind/teg/no_guard/teg7p_pair5_L9_L3_nogr.gds'
xs=[48,148,248,348,448,548,648]; y=87.3
T=lambda i:('M5',xs[i]-30,y-30,xs[i]+30,y+30)
for mt,rm5 in [('11K',0.040),('30K',0.011)]:
    rs={'M3':0.09,'M4':0.09,'M5':rm5}
    for name,(p1,p2,ct) in [('L9',(1,2,3)),('L3',(4,5,6))]:
        a=solve(f,T(p1),T(p2),rs,h=1.0); b=solve(f,T(p1),T(ct),rs,h=1.0); c=solve(f,T(p2),T(ct),rs,h=1.0)
        print(mt,name,'P1-P2 %.3f  P1-CT %.3f  P2-CT %.3f  diff %.2f%%'%(a,b,c,100*(b-c)/((b+c)/2)),flush=True)
