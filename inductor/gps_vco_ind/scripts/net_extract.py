import sys, klayout.db as db
LY=dict(COMP=(22,0),CO=(33,0),M1=(34,0),V1=(35,0),M2=(36,0),V2=(38,0),M3=(42,0),V3=(40,0),M4=(46,0),V4=(41,0),M5=(81,0),PAD=(37,0))
LBL={(34,10):'M1',(36,10):'M2',(42,10):'M3',(46,10):'M4',(81,10):'M5'}
def run(f):
    ly=db.Layout(); ly.read(f); t=ly.top_cells()[0]
    l2n=db.LayoutToNetlist(db.RecursiveShapeIterator(ly,t,[]))
    rl={}
    for k,(l,d) in LY.items():
        li=ly.find_layer(l,d)
        rl[k]=l2n.make_layer(li,k) if li is not None else l2n.make_layer(k)
    tl={}
    for (l,d),m in LBL.items():
        li=ly.find_layer(l,d)
        if li is not None: tl[m]=l2n.make_text_layer(li,m+'_lbl'); 
    seq=['COMP','CO','M1','V1','M2','V2','M3','V3','M4','V4','M5']
    for k in seq: l2n.connect(rl[k])
    for a,b in zip(seq,seq[1:]): l2n.connect(rl[a],rl[b])
    l2n.connect(rl['M5'],rl['PAD'])
    for m,tlay in tl.items(): l2n.connect(rl[m],tlay)
    l2n.extract_netlist()
    nl=l2n.netlist(); c=nl.circuit_by_name(t.name)
    out=[]
    for n in c.each_net():
        # layers occupied
        layers=[k for k in seq if not l2n.shapes_of_net(n,rl[k],True).is_empty()]
        area={k:round(l2n.shapes_of_net(n,rl[k],True).area()*ly.dbu**2,1) for k in ['M5','M4','M3','M1']}
        bb=l2n.shapes_of_net(n,rl['M5'],True).bbox().to_dtype(ly.dbu)
        out.append((n.expanded_name(),layers,area,str(bb)))
    return out
for f in sys.argv[1:]:
    print('==',f.split('/')[-1])
    o=run(f)
    print(' nets:',len(o))
    for x in o: print('  ',x)
