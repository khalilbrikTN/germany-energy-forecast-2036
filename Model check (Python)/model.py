import numpy as np, mpmath as mp
from fractions import Fraction as Fr
np.set_printoptions(precision=6,suppress=True,linewidth=170)
sF=[.999702,.999833,.999311,.995975,.958082]; sM=[.999651,.999629,.998759,.992556,.953041]
p=[1/15,1/10,1/25,1/15,0]; f=[0,.022888,.052116,0,0]; r=.487163; s0F,s0M=.998489,.998228
A=np.zeros((10,10))
for o,s in((0,sF),(5,sM)):
    for i in range(5):
        A[o+i,o+i]=s[i]*(1-p[i])
        if i<4:A[o+i+1,o+i]=s[i]*p[i]
for i in range(5):
    A[0,i]+=r*s0F*f[i]; A[5,i]+=(1-r)*s0M*f[i]
x0=np.array([5659959,3998559,12857544,9202895,10616482,5959936,4349636,13433160,9110377,8388592.])
b=np.array([64497,84710,161219,25266,7808,70668,109503,140522,7565,-2390.])
print('sum x0',x0.sum(),'sum b',b.sum(), 'u said 669366.8')
u=669366.8; B=b/b.sum(); c=np.ones(10); e0=2107.58
print('A\n',A.round(5))
lam,V=np.linalg.eig(A)
for l in sorted(lam,key=lambda z:-abs(z)): print('eig',np.round(l,6),'abs',round(abs(l),6),'*0.98',np.round(.98*l,6),'|.|',round(.98*abs(l),6))
def run(uu,n=12,x=x0):
    X=[x]
    for k in range(n):X.append(A@X[-1]+B*uu)
    return np.array(X)
Xn=run(0);Xm=run(u)
print('year natural migr forced (Jan)')
for k in range(13):print(2025+k,round(Xn[k].sum()/1e6,3),round(Xm[k].sum()/1e6,3),round((Xm[k]-Xn[k]).sum()/1e6,3))
def E(X):t=X.sum(1);return e0*(t[:-1]+t[1:])/2e9
Em,En=E(Xm),E(Xn);q=.98
tb=tp=0
for k in range(0,12):
    P=Em[k]*q**k; 
    if k>=2:tb+=Em[k];tp+=P
    print(2025+k,'base %.3f pol %.3f sav %.3f nat %.3f'%(Em[k],P,Em[k]-P,En[k]))
print('tot',tb,tp,tb-tp,100*(tb-tp)/tb,'rise',Em[11]/Em[2]-1,'nat tot',En[2:12].sum())
print('reported rows sum', sum([178.49,179.39,180.27,181.13,181.98,182.82,183.65,184.47,185.29,186.09]),sum([171.42,168.84,166.27,163.73,161.21,158.71,156.24,153.80,151.39,149.01]),sum([7.07,10.55,13.99,17.40,20.77,24.11,27.41,30.67,33.89,37.08]))
for m in(0,.5,1,1.5):print('mig',m,E(run(m*u))[11])
for rr in(.01,.02,.03):print('eff',rr,Em[11]*(1-rr)**11)
print('eff level',q**2*e0,q**11*e0,q**11)
C=e0*c@(np.eye(10)+A)/2e6; D=e0*c@B/2e6
I=np.eye(10); xs=np.linalg.solve(I-A,B*u)
print('x*',xs.sum()/1e6,'E*',(C@xs+D*u)/1e3,'gain',C@np.linalg.solve(I-A,B)+D,'D',D)
print('mode times',-1/np.log(.993588),-1/np.log(.973716),'period',2*np.pi/abs(np.angle(.899328+.036482j)))
i=np.argmax(abs(lam));v=V[:,i].real;v/=v.sum();w=np.linalg.eig(A.T);j=np.argmax(abs(w[0]));wl=w[1][:,j].real;wl/=wl@v
print('Cv',C@v,'modal E at0',(C@v)*(wl@x0)/1e3,'En0',En[0],'v',v.round(4),'left',wl.round(3))
print('colsums',A.sum(0))
R=np.column_stack([np.linalg.matrix_power(A,k)@B for k in range(10)]);O=np.vstack([C@np.linalg.matrix_power(A,k) for k in range(10)])
for nm,M in(('R',R),('O',O)):print(nm,'rank',np.linalg.matrix_rank(M),'sv',['%.1e'%s for s in np.linalg.svd(M)[1]])
# exact rank with Fractions of rounded rates
F=lambda x:Fr(str(x))
def exA():
    M=[[Fr(0)]*10 for _ in range(10)];W=[15,10,25,15,None]
    for o,s in((0,sF),(5,sM)):
        for i in range(5):
            pi=Fr(1,W[i]) if W[i] else Fr(0)
            M[o+i][o+i]+=F(s[i])*(1-pi)
            if i<4:M[o+i+1][o+i]+=F(s[i])*pi
    for i in range(5):
        M[0][i]+=F(r)*F(s0F)*F(f[i]);M[5][i]+=(1-F(r))*F(s0M)*F(f[i])
    return M
Ax=exA();mul=lambda M,v:[sum(M[i][j]*v[j] for j in range(10)) for i in range(10)]
T=[list(z) for z in zip(*Ax)]
def rank(rows):
    M=[x[:] for x in rows];rk=0
    for col in range(10):
        pv=next((i for i in range(rk,10) if M[i][col]!=0),None)
        if pv is None:continue
        M[rk],M[pv]=M[pv],M[rk]
        for i in range(rk+1,10):
            g=M[i][col]/M[rk][col];M[i]=[a-g*d for a,d in zip(M[i],M[rk])]
        rk+=1
    return rk
def kry(M,v):
    o=[v]
    for _ in range(9):o.append(mul(M,o[-1]))
    return o
Bx=[Fr(int(t)) for t in b];Cx=[1+sum(Ax[i][j] for i in range(10)) for j in range(10)]
print('exact rank R',rank(kry(Ax,Bx)),'O',rank(kry(T,Cx)),'with c only',rank(kry(T,[Fr(1)]*10)))
print('invertible det',np.linalg.det(A))
# PBH margins
for l in lam:
    print(np.round(l,5),'PBH smin ctrl %.1e obs %.1e'%(np.linalg.svd(np.column_stack([A-l*I,B]))[1][-1],np.linalg.svd(np.vstack([A-l*I,C/np.linalg.norm(C)]))[1][-1]))
G=[c@np.linalg.matrix_power(A,k)@B for k in range(12)]
print('NRR per woman approx; female block char at 1:', f[1], 'R0', )
TF=A[:5,:5].copy();L=np.zeros((5,5));L[0]=[r*s0F*z for z in f];T0=TF-L
print('R0=',max(abs(np.linalg.eigvals(L@np.linalg.inv(np.eye(5)-T0)))),'female block eigs',np.linalg.eigvals(TF))
print('TFR approx',10*f[1]+25*f[2])
err=np.array([412,304,495,40,253]);print('mig MAE',abs(err).mean(),'bias',err.mean())
print('mean mig',np.mean([262613,342787,1524408,722752,494274]))
print('births 2025 model',f[1]*x0[1]+f[2]*x0[2],'deaths/net model',(Xn[1]-x0).sum())
print('mig MAPE approx', 280222/.00336)
