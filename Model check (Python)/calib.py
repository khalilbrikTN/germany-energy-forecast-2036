import json,numpy as np
from itertools import product
np.set_printoptions(precision=6,suppress=True,linewidth=170)
def load(n):
    d=json.load(open(f'eu/{n}.json'));ids=d['id'];sz=d['size'];ix=[d['dimension'][k]['category']['index'] for k in ids];V=d['value'];o={}
    pos=[ids.index(k) for k in('sex','age','time')]
    for combo in product(*[list(i) for i in ix]):
        f=0
        for c,i,s in zip(combo,ix,sz): f=f*s+i[c]
        if str(f) in V:o[tuple(combo[p] for p in pos)]=V[str(f)]
    return o
P,Dd,Bf,I,Em=[load(n) for n in('pjan','magec','fasec','imm','emi')]
ages=['Y_LT1']+[f'Y{i}' for i in range(1,100)]
bands=[(0,14),(15,24),(25,49),(50,64)]
def cls(T,s,y):
    o=[sum(T[(s,ages[a],y)] for a in range(l,h+1)) for l,h in bands]
    young=sum(T[(s,ages[a],y)] for a in range(0,65))
    return np.array(o+[T[(s,'TOTAL',y)]-T.get((s,'UNK',y),0)-young],float)
Y=[str(y) for y in range(2015,2026)]
X={y:np.concatenate([cls(P,'F',y),cls(P,'M',y)]) for y in Y}
print('x0 2025',X['2025'],X['2025'].sum())
cal=Y[:5];nx=lambda y:str(int(y)+1)
Ex=sum((X[y]+X[nx(y)])/2 for y in cal);De=sum(np.concatenate([cls(Dd,'F',y),cls(Dd,'M',y)]) for y in cal)
s=np.exp(-De/Ex);print('s',s)
def births(y,l,h,sx='T'):return sum(Bf.get((sx,f'Y{a}',y),0) for a in range(l,h+1))
b2=sum(births(y,15,24) for y in cal);b3=sum(births(y,25,49) for y in cal);tot=sum(Bf[('T','TOTAL',y)] for y in cal)
f2,f3=b2/Ex[1],b3/Ex[2];r=sum(Bf[('F','TOTAL',y)] for y in cal)/tot
print('f',f2,f3,'r',r,'tot',tot,'omitted',tot-b2-b3)
inf=[]
for sx in'FM':
    d0=sum(Dd[(sx,'Y_LT1',y)] for y in cal);e0=sum((P[(sx,'Y_LT1',y)]+P[(sx,'Y_LT1',nx(y))])/2 for y in cal);inf.append(np.exp(-.5*d0/e0))
print('infant',inf)
p=[1/15,1/10,1/25,1/15,0];A=np.zeros((10,10))
for o in(0,5):
    for i in range(5):
        A[o+i,o+i]=s[o+i]*(1-p[i])
        if i<4:A[o+i+1,o+i]=s[o+i]*p[i]
for i,f in((1,f2),(2,f3)):A[0,i]+=r*inf[0]*f;A[5,i]+=(1-r)*inf[1]*f
print('eigs',np.sort_complex(np.linalg.eigvals(A))[::-1])
mig={y:np.concatenate([cls(I,k,y)-cls(Em,k,y) for k in'FM']) for y in Y[:10]}
print('mig totals',{y:round(v.sum()) for y,v in mig.items()})
m2=np.mean([mig[y] for y in Y[5:10]],0);m1=np.mean([mig[y] for y in cal],0);print('b20-24',m2,m2.sum(),'mean15-19',m1.sum())
z=f=X['2020'].copy();en=[];eg=[]
for y in Y[5:10]:
    obs=X[nx(y)].sum();en.append((A@X[y]).sum()-obs);eg.append((A@X[y]+m1).sum()-obs)
    z=A@z;f=A@f+m1
    act=(A@X[y]+mig[y]).sum()-obs;print(nx(y),'nat %.0f mig %.0f | with ACTUAL migration %.0f'%(en[-1],eg[-1],act))
obs=np.array([X[nx(y)].sum() for y in Y[5:10]])
print('MAE',np.abs(en).mean(),np.abs(eg).mean(),'MAPE',100*(np.abs(en)/obs).mean(),'RMSE',np.sqrt(np.mean(np.square(en))),np.sqrt(np.mean(np.square(eg))),'bias',np.mean(en),np.mean(eg))
print('free',z.sum()-obs[-1],f.sum()-obs[-1]); print('flags pop', {k:v for k,v in json.load(open('eu/pjan.json'))['status'].items()}.__len__())
pp=X['2025'];x=pp.copy();x2=pp.copy()
for k in range(11):x=A@x;x2=A@x2+m2
print('Jan2036',x.sum()/1e6,x2.sum()/1e6)
n=json.load(open('eu/nrg.json'));t=n['dimension']['time']['category']['index'];v={y:n['value'][str(i)] for y,i in t.items()};print(v)
print('CAGR 2010-25 %.2f%% 2015-25 %.2f%% 2018-25 %.2f%%'%tuple(100*((v['2025']/v[a])**(1/(2025-int(a)))-1) for a in('2010','2015','2018')))
