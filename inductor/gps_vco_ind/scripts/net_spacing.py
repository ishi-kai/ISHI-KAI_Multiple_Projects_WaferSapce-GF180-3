import sys, klayout.db as db
LY=dict(COMP=(22,0),CO=(33,0),M1=(34,0),V1=(35,0),M2=(36,0),V2=(38,0),M3=(42,0),V3=(40,0),M4=(46,0),V4=(41,0),M5=(81,0))
f=sys.argv[1]; xlim=float(sys.argv[2])*1000
ly=db.Layout(); ly.read(f); t=ly.top_cell()
l2n=db.LayoutToNetlist(db.RecursiveShapeIterator(ly,t,[]))
rl={k:l2n.make_layer(ly.find_layer(*x),k) for k,x in LY.items()}
seq=list(LY)
for k in seq: l2n.connect(rl[k])
for a,b in zip(seq,seq[1:]): l2n.connect(rl[a],rl[b])
l2n.extract_netlist()
c=l2n.netlist().circuit_by_name(t.name); nets=list(c.each_net())
sh=lambda n,k: l2n.shapes_of_net(n,rl[k],True).merged()
D=max(nets,key=lambda n: sh(n,'M5').area() if sh(n,'M5').bbox().center().x<xlim else -1)
print(f.split('/')[-1],'DUT-A net bbox',sh(D,'M5').bbox().to_dtype(.001))
for k in ['M5','M4','M3']:
    a=sh(D,k)
    for n in nets:
        if n==D: continue
        for e in a.separation_check(sh(n,k),30000).each():
            print(f'  {k} {e.distance()/1000:6.2f} um  DUT edge {e.first.to_dtype(.001)}  other({n.expanded_name()}) {e.second.to_dtype(.001)}')
