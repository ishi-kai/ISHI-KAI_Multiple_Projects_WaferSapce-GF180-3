# Independent DC resistance between terminals: rasterise M3/M4/M5 at 0.5um, sheet conductances, via arrays as vertical links
import sys, numpy as np, klayout.db as db, scipy.sparse as sp, scipy.sparse.linalg as spl
def raster(region, bb, h, dbu):
    nx=int(round((bb.right-bb.left)/h)); ny=int(round((bb.top-bb.bottom)/h))
    img=np.zeros((ny,nx),bool)
    # sample pixel centres
    pts=[]
    reg=region.merged()
    tiles=db.Region()
    for j in range(ny):
        y=bb.bottom+(j+0.5)*h
        row=db.Region(db.DBox(bb.left,y-1e-3,bb.right,y+1e-3).to_itype(dbu)) & reg
        for p in row.each():
            b=p.bbox().to_dtype(dbu)
            i0=int(np.ceil((b.left-bb.left)/h-0.5)); i1=int(np.floor((b.right-bb.left)/h-0.5))
            img[j,max(i0,0):min(i1,nx-1)+1]=True
    return img
def solve(f, term_a, term_b, rs, h=0.5, rvia=4.5, pitch=0.64):
    ly=db.Layout(); ly.read(f); t=ly.top_cells()[0]; dbu=ly.dbu
    g=lambda l,d: db.Region(t.begin_shapes_rec(ly.find_layer(l,d))) if ly.find_layer(l,d) is not None else db.Region()
    M={'M3':g(42,0),'M4':g(46,0),'M5':g(81,0)}
    V={('M4','M5'):g(41,0),('M3','M4'):g(40,0)}
    bb=(M['M5']+M['M4']+M['M3']).bbox().to_dtype(dbu); bb=db.DBox(bb.left-1,bb.bottom-1,bb.right+1,bb.top+1)
    imgs={k:raster(r,bb,h,dbu) for k,r in M.items()}
    vimg={k:raster(r.sized(int(0.19/dbu)).merged(),bb,h,dbu) for k,r in V.items()}
    ny,nx=imgs['M5'].shape
    idx={}; n=0
    for k in M:
        ids=-np.ones((ny,nx),int); m=imgs[k]; c=m.sum(); ids[m]=np.arange(n,n+c); n+=c; idx[k]=ids
    rows=[];cols=[];vals=[]
    def add(a,b,gg):
        rows.extend([a,b,a,b]);cols.extend([a,b,b,a]);vals.extend([gg,gg,-gg,-gg])
    for k,ids in idx.items():
        gg=1.0/rs[k]
        a=ids[:,:-1];b=ids[:,1:];m=(a>=0)&(b>=0)
        for x,y in zip(a[m],b[m]): add(x,y,gg)
        a=ids[:-1,:];b=ids[1:,:];m=(a>=0)&(b>=0)
        for x,y in zip(a[m],b[m]): add(x,y,gg)
    gpix=(h*h/(pitch*pitch))/rvia
    for (lo,hi),vm in vimg.items():
        a=idx[lo];b=idx[hi];m=vm&(a>=0)&(b>=0)
        for x,y in zip(a[m],b[m]): add(x,y,gpix)
    G=sp.csr_matrix((vals,(rows,cols)),shape=(n,n))
    def termnodes(tb):
        lay,x0,y0,x1,y1=tb
        ids=idx[lay]; ys=bb.bottom+(np.arange(ny)+0.5)*h; xs=bb.left+(np.arange(nx)+0.5)*h
        sel=(ys[:,None]>=y0)&(ys[:,None]<=y1)&(xs[None,:]>=x0)&(xs[None,:]<=x1)&(ids>=0)
        return ids[sel]
    A=termnodes(term_a); B=termnodes(term_b)
    fixed=np.zeros(n,bool); fixed[A]=True; fixed[B]=True
    Vv=np.zeros(n); Vv[A]=1.0
    free=~fixed
    Gff=G[free][:,free]; rhs=-G[free][:,fixed]@Vv[fixed]
    Vv[free]=spl.spsolve(Gff.tocsc(),rhs)
    I=(G@Vv)[A].sum()
    return 1.0/I
if __name__=='__main__':
    pass
