"""Generate rectangular and rhombic Weierstrass curves and modulus relief.

Use only Python's standard library and an explicit output path.
Numerical checks cover sampled points, not uniform error or contour bounds.
"""

from __future__ import annotations

import argparse
import cmath
import json
import math
from pathlib import Path
from collections import defaultdict


def complete_k(complement: float) -> float:
    a, b = 1.0, complement
    for _ in range(32):
        a, b = (a + b) / 2, math.sqrt(a * b)
        if abs(a - b) <= 2e-16 * a:
            return math.pi / (2 * a)
    raise ArithmeticError("AGM did not converge")


class Weierstrass:
    """DLMF23.8.1/23.8.3/23.8.5 with a positively oriented basis."""

    def __init__(self, w1: complex, w3: complex):
        self.w1, self.w3 = complex(w1), complex(w3)
        self.tau = self.w3 / self.w1
        assert self.tau.imag > 0
        self.q = cmath.exp(1j * math.pi * self.tau)
        self.c = math.pi / (2 * self.w1)

    def reduce(self, z: complex) -> complex:
        v = z / self.w1
        t = v.imag / (2 * self.tau.imag)
        s = (v.real - 2 * t * self.tau.real) / 2
        return z - 2 * round(s) * self.w1 - 2 * round(t) * self.w3

    def value_prime(self, z: complex, count: int = 32) -> tuple[complex, complex]:
        z = self.reduce(complex(z))
        if abs(z) < 1e-13:
            raise ZeroDivisionError("a lattice pole has no finite value")
        u = self.c * z
        sine, cosine = cmath.sin(u), cmath.cos(u)
        series, derivative = 0j, 0j
        for n in range(1, count + 1):
            q2n = self.q ** (2 * n)
            coefficient = n * q2n / (1 - q2n)
            series += coefficient * (1 - cmath.cos(2 * n * u))
            derivative += n * coefficient * cmath.sin(2 * n * u)
        value = self.c**2 * (1 / sine**2 - 1 / 3 + 8 * series)
        prime = self.c**3 * (-2 * cosine / sine**3 + 16 * derivative)
        return value, prime

    def alternative(self, z: complex, count: int = 24) -> complex:
        z = self.reduce(complex(z))
        eta_ratio = math.pi**2 / (2 * self.w1**2) * (
            1 / 6
            + sum(1 / cmath.sin(n * math.pi * self.tau) ** 2
                  for n in range(1, count + 1))
        )
        return -eta_ratio + self.c**2 * sum(
            1 / cmath.sin(self.c * (z + 2 * n * self.w3)) ** 2
            for n in range(-count, count + 1)
        )

    def real(self, z: complex) -> float:
        result = self.value_prime(z)[0]
        assert abs(result.imag) < 1e-10 * max(1, abs(result))
        return result.real


def bisect_level(fun, lo: float, hi: float, level: float) -> float:
    left = fun(lo) - level
    assert left * (fun(hi) - level) <= 0
    for _ in range(64):
        middle = (lo + hi) / 2
        if left * (fun(middle) - level) <= 0:
            hi = middle
        else:
            lo, left = middle, fun(middle) - level
    return (lo + hi) / 2


def sample(fun, lo: float, hi: float, count: int = 257):
    return [[lo + (hi - lo) * j / (count - 1),
             fun(lo + (hi - lo) * j / (count - 1))]
            for j in range(count)]


def build() -> dict:
    alpha, beta = complete_k(0.6), complete_k(0.8)
    rectangular = Weierstrass(alpha, 1j * beta)
    a, b = 1.0, math.sqrt(3)
    # The original rhombus has half-periods a−bi and a+bi. Replacing
    # the first generator by their sum gives the same lattice:
    # (a−bi)+(a+bi)=2a, so tau=1/2+i sqrt(3)/2 in this real basis.
    rhombic = Weierstrass(2 * a, a + 1j * b)
    assert abs(rhombic.tau - complex(0.5, math.sqrt(3) / 2)) < 1e-15
    re = [rectangular.real(alpha),
          rectangular.real(alpha + 1j * beta), rectangular.real(1j * beta)]
    rh = [rhombic.value_prime(a - 1j * b)[0], rhombic.real(2 * a),
          rhombic.value_prime(a + 1j * b)[0]]
    assert re[0] > re[1] > 0 > re[2]
    assert rh[1] > 0
    assert abs(rh[0] - rh[2].conjugate()) < 1e-12
    graphs = {}
    # The abscissas are divided by the relevant half-period. Ordinates
    # are the actual wp values, with only a linear display scale later.
    cap47 = 10 * re[0]
    t0 = bisect_level(lambda t: rectangular.real(t * alpha), 0.03, 1, cap47)
    graphs['47'] = [sample(lambda t: rectangular.real(t * alpha),
                           2 * j + t0, 2 * j + 2 - t0) for j in range(3)]
    graphs['48'] = [sample(lambda t: rectangular.real(alpha + 1j * t * beta), 0, 5)]
    graphs['49'] = [sample(lambda t: rectangular.real(t * alpha + 1j * beta), 0, 4)]
    cap50 = 4 * abs(re[2])
    t0 = bisect_level(lambda t: rectangular.real(1j * t * beta), 0.03, 1, -cap50)
    graphs['50'] = [sample(lambda t: rectangular.real(1j * t * beta),
                           2 * j + t0, 2 * j + 2 - t0) for j in range(2)]
    cap52 = 9 * rh[1]
    t0 = bisect_level(lambda t: rhombic.real(t * a), 0.03, 2, cap52)
    graphs['52'] = [sample(lambda t: rhombic.real(t * a),
                           4 * j + t0, 4 * j + 4 - t0) for j in range(2)]
    cap53 = 6 * rh[1]
    t1 = bisect_level(lambda t: rhombic.real(2 * a + 1j * t * b), 0, 1.97, -cap53)
    graphs['53'] = [sample(lambda t: rhombic.real(2 * a + 1j * t * b), 0, t1),
                    sample(lambda t: rhombic.real(2 * a + 1j * t * b), 4-t1, 4+t1)]
    checks=[]
    for model_name, model in [('rectangular', rectangular), ('rhombic', rhombic)]:
        half = [model.value_prime(model.w1)[0],
                model.value_prime(model.w1+model.w3)[0],
                model.value_prime(model.w3)[0]]
        g2 = -4 * (half[0]*half[1] + half[0]*half[2] + half[1]*half[2])
        g3 = 4 * half[0] * half[1] * half[2]
        assert abs(sum(half)) < 1e-12
        for s in (-0.83,-0.4,0.1,0.6,0.93):
            for t in (-0.91,-0.35,0.12,0.55,0.88):
                z=s*model.w1+t*model.w3
                value, prime=model.value_prime(z)
                rhs=4*value**3-g2*value-g3
                checks.append(dict(model=model_name,z=[z.real,z.imag],
                    truncation_relative=abs(value-model.value_prime(z,18)[0])/max(1,abs(value)),
                    alternative_relative=abs(value-model.alternative(z))/max(1,abs(value)),
                    ode_relative=abs(prime**2-rhs)/max(1,abs(rhs),abs(prime**2))))
    for c in checks:
        assert max(c['truncation_relative'],c['alternative_relative'],c['ode_relative']) < 1e-11
    graph_checks = []
    for number, branches in graphs.items():
        model = rectangular if int(number) < 52 else rhombic
        errors = []
        for branch in branches:
            for t, value in branch:
                z = {
                    '47': lambda: t * alpha,
                    '48': lambda: alpha + 1j * t * beta,
                    '49': lambda: t * alpha + 1j * beta,
                    '50': lambda: 1j * t * beta,
                    '52': lambda: t * a,
                    '53': lambda: 2 * a + 1j * t * b,
                }[number]()
                errors.append((
                    abs(value-model.value_prime(z,18)[0])/max(1,abs(value)),
                    abs(value-model.alternative(z))/max(1,abs(value)),
                ))
        graph_checks.append(dict(figure=int(number),points=len(errors),
            truncation_relative=max(e[0] for e in errors),
            alternative_relative=max(e[1] for e in errors)))
    assert all(max(c['truncation_relative'],c['alternative_relative']) < 1e-11
               for c in graph_checks)
    return dict(
        schema_version=1,
        numerical_scope='sampled points; no uniform error or contour bound',
        references=['https://dlmf.nist.gov/23.8#E1','https://dlmf.nist.gov/23.8#E3',
                    'https://dlmf.nist.gov/23.8#E5','https://dlmf.nist.gov/19.8#E5'],
        rectangular=dict(alpha=alpha,beta=beta,k=0.8,e=re),
        rhombic=dict(a=a,b=b,original_half_periods=[[a,-b],[a,b]],
                     evaluation_half_periods=[[2*a,0],[a,b]],
                     critical_values=[[z.real,z.imag] if isinstance(z,complex) else [z,0] for z in rh]),
        caps={'47':cap47,'50':cap50,'52':cap52,'53':cap53},
        graph_samples=graphs,
        graph_point_checks=graph_checks,
        checks=checks,
        maxima={key:max(c[key] for c in checks) for key in
                ('truncation_relative','alternative_relative','ode_relative')},
    )


A=complete_k(.6);B=complete_k(.8);MODEL=Weierstrass(A,1j*B)
E=[34/75,7/75,-41/75];CAP=5.;SX=14.;SY=3.6;TY=10.7/B;SZ=9.

def project(v):return (SX*v[0]+SY*v[1],TY*v[1]+SZ*v[2])
def lerp(a,b,t):return tuple(x+(y-x)*t for x,y in zip(a,b))
def key(p):return tuple(round(x,8) for x in p)
def cross(a,b):return a[0]*b[1]-a[1]*b[0]

def wp(z):
    try:return MODEL.value_prime(z)[0]
    # At a pole this sentinel only selects the display cut; it is not a finite wp value.
    except ZeroDivisionError:return complex(1e8,0)

def zero():
    lo,hi=0.,A
    for _ in range(60):
        t=(lo+hi)/2
        if wp(t+1j*B).real<0:lo=t
        else:hi=t
    return (lo+hi)/2

ZERO=zero()

def polygon_clip(poly,level,above):
    out=[]
    for a,b in zip(poly,poly[1:]+poly[:1]):
        aa=a[2]>=level if above else a[2]<=level
        bb=b[2]>=level if above else b[2]<=level
        if aa:out.append(a)
        if aa!=bb:out.append(lerp(a,b,(level-a[2])/(b[2]-a[2])))
    return out

def triangles(poly):
    return [(poly[0],poly[j],poly[j+1]) for j in range(1,len(poly)-1)]

class Occlusion:
    def __init__(self,faces,cell=3.,top_count=None):
        self.cell=cell;self.faces=[];self.kinds=[];self.buckets=defaultdict(list)
        for source_index,tri in enumerate(faces):
            p=[project(v) for v in tri];a,b,c=p
            ab=(b[0]-a[0],b[1]-a[1]);ac=(c[0]-a[0],c[1]-a[1]);det=cross(ab,ac)
            if abs(det)<1e-12:continue
            # lambda1 and lambda2 as affine functions of screen coordinates.
            c1=(ac[1]/det,-ac[0]/det)
            c2=(-ab[1]/det,ab[0]/det)
            f=(a,c1,c2,[v[1] for v in tri])
            index=len(self.faces);self.faces.append(f)
            self.kinds.append('surface' if top_count is None or source_index<top_count else 'wall')
            xx=[v[0] for v in p];yy=[v[1] for v in p]
            for ix in range(math.floor(min(xx)/cell),math.floor(max(xx)/cell)+1):
                for iy in range(math.floor(min(yy)/cell),math.floor(max(yy)/cell)+1):self.buckets[ix,iy].append(index)

    @staticmethod
    def lambdas(face,p):
        a,c1,c2,_=face;dx,dy=p[0]-a[0],p[1]-a[1]
        l1=c1[0]*dx+c1[1]*dy;l2=c2[0]*dx+c2[1]*dy
        return (1-l1-l2,l1,l2)

    def segment(self,a,b):
        p0,p1=project(a),project(b)
        if math.dist(p0,p1)<1e-7:return []
        candidates=set()
        for ix in range(math.floor(min(p0[0],p1[0])/self.cell),math.floor(max(p0[0],p1[0])/self.cell)+1):
            for iy in range(math.floor(min(p0[1],p1[1])/self.cell),math.floor(max(p0[1],p1[1])/self.cell)+1):candidates.update(self.buckets.get((ix,iy),()))
        blocked=[]
        for i in candidates:
            face=self.faces[i];l0=self.lambdas(face,p0);l1=self.lambdas(face,p1);lo,hi=0.,1.
            for v,w in zip(l0,l1):
                d=w-v
                if abs(d)<1e-13:
                    if v< -1e-9:lo=2.;break
                elif d>0:lo=max(lo,(-1e-9-v)/d)
                else:hi=min(hi,(-1e-9-v)/d)
            if hi<=lo:continue
            ys=face[3];d0=sum(l*y for l,y in zip(l0,ys))-a[1]
            d1=sum(l*y for l,y in zip(l1,ys))-b[1]
            # Smaller y is closer to the observer; coplanar paths are retained.
            c=-1e-7;dd=d1-d0
            if abs(dd)<1e-12:
                if d0>=c:continue
            elif dd>0:hi=min(hi,(c-d0)/dd)
            else:lo=max(lo,(c-d0)/dd)
            lo=max(lo,0.);hi=min(hi,1.)
            if hi>lo:blocked.append((lo,hi))
        merged=[]
        for lo,hi in sorted(blocked):
            if merged and lo<=merged[-1][1]+1e-9:merged[-1][1]=max(hi,merged[-1][1])
            else:merged.append([lo,hi])
        shown=[];last=0.
        for lo,hi in merged+[[1.,1.]]:
            if lo-last>1e-8:
                u,v=lerp(a,b,last),lerp(a,b,lo)
                if math.dist(project(u),project(v))>1e-5:shown.append((u,v))
            last=max(last,hi)
        return shown

def join_segments(segments):
    links=defaultdict(list);points={};edges=[]
    for a,b in segments:
        ka,kb=key(project(a)),key(project(b))
        if ka==kb:continue
        e=tuple(sorted((ka,kb)))
        if e in points:continue
        points[e]=(a,b);j=len(edges);edges.append((ka,kb));links[ka].append(j);links[kb].append(j)
    used=set();paths=[]
    for starts in [list(k for k,v in links.items() if len(v)!=2),list(links)]:
        for start in starts:
            for edge in links[start]:
                if edge in used:continue
                seq=[start];at=start;j=edge
                while j not in used:
                    used.add(j);x,y=edges[j];at=y if x==at else x;seq.append(at)
                    candidates=[k for k in links[at] if k not in used]
                    if len(links[at])!=2 or not candidates:break
                    j=candidates[0]
                if len(seq)>1:paths.append([[float(x),float(y)] for x,y in seq])
    return paths

def contour(tri,values,clip_cap=True):
    points=[]
    for j in range(3):
        k=(j+1)%3;a,b=tri[j],tri[k];v,w=values[j],values[k]
        if abs(v)<1e-13:points.append(a)
        if v*w<0:points.append(lerp(a,b,-v/(w-v)))
    unique={key(p[:3]):p for p in points}
    if len(unique)!=2:return []
    a,b=unique.values()
    if clip_cap:
        if a[2]>=CAP and b[2]>=CAP:return []
        if a[2]>CAP:a=lerp(a,b,(CAP-a[2])/(b[2]-a[2]))
        if b[2]>CAP:b=lerp(b,a,(CAP-b[2])/(a[2]-b[2]))
    return [(a[:3],b[:3])]

def build_relief(n):
    xs=sorted(set([-A+3*A*j/(3*n) for j in range(3*n+1)]+[-A,0.,A,2*A,-ZERO,ZERO,2*A-ZERO]))
    ys=[3*B*j/(3*n) for j in range(3*n+1)];ys[0]=0.;ys[n]=B;ys[2*n]=2*B;ys[-1]=3*B
    grid={}
    for iy,y in enumerate(ys):
        for ix,x in enumerate(xs):
            if x>A+1e-12 and y<B-1e-12:continue
            w=wp(complex(x,y))
            if min(abs(x-v) for v in (-ZERO,ZERO,2*A-ZERO))<1e-12 and min(abs(y-v) for v in (B,3*B))<1e-12:w=0j
            elif min(abs(x-v) for v in (-A,0,A,2*A))<1e-12 or min(abs(y-v) for v in (0,B,2*B,3*B))<1e-12:
                assert abs(w.imag)<1e-9*max(1,abs(w));w=complex(w.real,0.)
            grid[ix,iy]=(x,y,abs(w),w.real,w.imag)
    original=[];top=[];caps=[];boundary=defaultdict(list);sign_edges=defaultdict(list)
    for iy in range(len(ys)-1):
        for ix in range(len(xs)-1):
            ids=[(ix,iy),(ix+1,iy),(ix+1,iy+1),(ix,iy+1)]
            if not all(v in grid for v in ids):continue
            v=[grid[k] for k in ids]
            for tri in [(v[0],v[1],v[2]),(v[0],v[2],v[3])]:
                original.append(tri)
                low=polygon_clip(list(tri),CAP,False);high=polygon_clip(list(tri),CAP,True)
                for t in triangles(low):top.append(tuple(p[:3] for p in t))
                for t in triangles(high):
                    tt=tuple((p[0],p[1],CAP) for p in t);top.append(tt);caps.append(tt)
    for tri in top:
        pp=[project(p) for p in tri];front=cross((pp[1][0]-pp[0][0],pp[1][1]-pp[0][1]),(pp[2][0]-pp[0][0],pp[2][1]-pp[0][1]))>0
        for a,b in zip(tri,tri[1:]+tri[:1]):sign_edges[tuple(sorted((key(a),key(b))))].append((front,a,b))
    silhouette=[(items[0][1],items[0][2]) for items in sign_edges.values() if any(v[0] for v in items) and (not all(v[0] for v in items) or len(items)==1)]
    # Boundary profiles use the same sampled field as the top facets.
    bounds=[]
    for iy,y in enumerate(ys):
        if y<=B+1e-12:bounds.append(grid[min(range(len(xs)),key=lambda i:abs(xs[i]-A)),iy])
    west=[grid[0,j] for j in range(len(ys))]
    east=[grid[len(xs)-1,j] for j,y in enumerate(ys) if y>=B-1e-12]
    south=[grid[i,0] for i,x in enumerate(xs) if x<=A+1e-12]
    notch=[grid[i,n] for i,x in enumerate(xs) if x>=A-1e-12]
    north=[grid[i,len(ys)-1] for i in range(len(xs))]
    profiles=[south,bounds,notch,east,north,west]
    walls=[];profile_segments=[]
    for seq in profiles:
        for a,b in zip(seq,seq[1:]):
            mids=[]
            if (a[2]-CAP)*(b[2]-CAP)<0:mids=[lerp(a,b,(CAP-a[2])/(b[2]-a[2]))]
            chain=[a]+mids+[b]
            for aa,bb in zip(chain,chain[1:]):
                u=(aa[0],aa[1],min(CAP,aa[2]));v=(bb[0],bb[1],min(CAP,bb[2]));u0=(u[0],u[1],0.);v0=(v[0],v[1],0.)
                walls.extend([(u0,v0,v),(u0,v,u)]);profile_segments.append((u,v))
    occ=Occlusion(top+walls,top_count=len(top));groups=[];checks=[]
    levels=[.1,.2,.3,.4,.6,.8,1.,1.5,2.,2.5,3.,3.5,4.,4.5,CAP]
    for level in levels:
        segs=[]
        for tri in original:
            if min(p[2] for p in tri)<=level<=max(p[2] for p in tri):segs+=contour(tri,[p[2]-level for p in tri],False)
        visible=[s for a,b in segs for s in occ.segment(a,b)]
        groups.append(dict(kind='modulus',value=level,paths=join_segments(visible)))
        errors=[]
        for a,b in segs[::max(1,len(segs)//64)]:
            p=lerp(a,b,.5);errors.append(abs(abs(wp(complex(p[0],p[1])))-level))
        checks.append(dict(kind='modulus',value=level,midpoint_samples=len(errors),max_absolute_residual=max(errors,default=0.)))
    for theta in [math.pi*j/4 for j in range(1,4)]:
        c,s=math.cos(theta),math.sin(theta);segs=[]
        for tri in original:
            if min(p[2] for p in tri)>=CAP:continue
            val=[p[4]*c-p[3]*s for p in tri]
            if min(val)<=0<=max(val):segs+=contour(tri,val)
        visible=[s for a,b in segs for s in occ.segment(a,b)]
        groups.append(dict(kind='phase',degrees=theta*180/math.pi,paths=join_segments(visible)))
        errs=[]
        for a,b in segs[::max(1,len(segs)//64)]:
            p=lerp(a,b,.5);w=wp(complex(p[0],p[1]))
            if abs(w)>.05:errs.append(abs((w*cmath.exp(-1j*theta)).imag)/abs(w))
        checks.append(dict(kind='phase',degrees=theta*180/math.pi,sampled_sine_phase_error=max(errs,default=0.)))
    # The real-value preimage is exactly the half-period grid, not a
    # marching-triangle interpolation across the critical saddle points.
    real_segments=[]
    for x in (-A,0.,A,2*A):
        ix=min(range(len(xs)),key=lambda i:abs(xs[i]-x));seq=[grid[ix,j] for j in range(len(ys)) if (ix,j) in grid]
        for a,b in zip(seq,seq[1:]):
            if a[2]>=CAP and b[2]>=CAP:continue
            aa,bb=a,b
            if aa[2]>CAP:aa=lerp(aa,bb,(CAP-aa[2])/(bb[2]-aa[2]))
            if bb[2]>CAP:bb=lerp(bb,aa,(CAP-bb[2])/(aa[2]-bb[2]))
            real_segments.append((aa[:3],bb[:3]))
    for j in (0,n,2*n,3*n):
        seq=[grid[i,j] for i in range(len(xs)) if (i,j) in grid]
        for a,b in zip(seq,seq[1:]):
            if a[2]>=CAP and b[2]>=CAP:continue
            if a[2]>CAP:a=lerp(a,b,(CAP-a[2])/(b[2]-a[2]))
            if b[2]>CAP:b=lerp(b,a,(CAP-b[2])/(a[2]-b[2]))
            real_segments.append((a[:3],b[:3]))
    groups.append(dict(kind='real-phase',degrees=[0,180],paths=join_segments([s for a,b in real_segments for s in occ.segment(a,b)])))
    groups.append(dict(kind='silhouette',paths=join_segments([s for a,b in silhouette+profile_segments for s in occ.segment(a,b)])))
    # Visible vertical hatches on the four front-facing boundary walls.
    hatch=[]
    for seq in profiles[:4]:
        walked=0.;next_hatch=0.
        for a,b in zip(seq,seq[1:]):
            length=math.dist(a[:2],b[:2])
            while next_hatch<walked+length-1e-12:
                p=lerp(a,b,(next_hatch-walked)/length);u=min(CAP,p[2]);hatch+=occ.segment((p[0],p[1],0.),(p[0],p[1],u))
                next_hatch+=.06
            walked+=length
    groups.append(dict(kind='wall-hatch',paths=join_segments(hatch)))
    # Horizontal chords on the planar display cut. They are not wire
    # families of the uncut function and never cover another drawn path.
    roof=[]
    for y in [j*.08 for j in range(math.ceil(3*B/.08)+1)]:
        intervals=[]
        for tri in caps:
            xs0=[]
            for a,b in zip(tri,tri[1:]+tri[:1]):
                if (a[1]-y)*(b[1]-y)<0:xs0.append(a[0]+(b[0]-a[0])*(y-a[1])/(b[1]-a[1]))
                elif abs(a[1]-y)<1e-12:xs0.append(a[0])
            if len(xs0)>=2:intervals.append((min(xs0),max(xs0)))
        merged=[]
        for lo,hi in sorted(intervals):
            if merged and lo<=merged[-1][1]+1e-8:merged[-1][1]=max(hi,merged[-1][1])
            else:merged.append([lo,hi])
        roof.extend([((lo,y,CAP),(hi,y,CAP)) for lo,hi in merged if hi-lo>1e-8])
    groups.append(dict(kind='cap-hatch',paths=join_segments(roof)))
    back_axis=join_segments(occ.segment((0.,3*B,0.),(0.,5*B,0.)))
    negative_real_y=2*B-.475
    negative_real_value=wp(1j*negative_real_y)
    negative_imag_x=1.1;lo,hi=0.,B
    for _ in range(64):
        y=(lo+hi)/2
        if wp(negative_imag_x+1j*y).real>0:lo=y
        else:hi=y
    negative_imag_y=(lo+hi)/2
    negative_imag_value=wp(negative_imag_x+1j*negative_imag_y)
    annotation_anchors=dict(negative_real=[0.,negative_real_y,abs(negative_real_value)],negative_imaginary=[negative_imag_x,negative_imag_y,abs(negative_imag_value)])
    assert negative_real_value.real<0 and abs(negative_real_value.imag)<1e-12
    assert negative_imag_value.imag<0 and abs(negative_imag_value.real)<1e-12
    poles=[(0.,0.),(0.,2*B),(2*A,2*B)];half_errors=[abs(wp(A)-E[0]),abs(wp(A+1j*B)-E[1]),abs(wp(1j*B)-E[2])]
    out=dict(schema_version=1,function='abs(wp(x+iy))',normalization=dict(k=.8,alpha=A,beta=B,e=E),
     window=[[-A,0],[A,0],[A,B],[2*A,B],[2*A,3*B],[-A,3*B]],cap=CAP,
     projection=dict(x_scale=SX,y_x_scale=SY,y_vertical_scale=TY,height_scale=SZ,depth='nearer means smaller y'),
     annotation_anchors=annotation_anchors,phase_degrees_step=45,groups=groups,back_axis=back_axis,back_axis_tip=project((0.,5*B,0.)),poles=poles,zero_on_y_B=ZERO,numerical_scope='piecewise-linear sampled heightfield; selected residual checks, no uniform bound',
     checks=dict(half_period_errors=half_errors,contours=checks),statistics=dict(nodes=len(grid),base_triangles=len(original),surface_triangles=len(top),occluder_triangles=len(occ.faces),
       visible_paths=sum(len(g['paths']) for g in groups),visible_points=sum(sum(len(p) for p in g['paths']) for g in groups)))
    assert max(half_errors)<1e-12
    return out


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--relief-subdivisions',type=int,default=96)
    args=parser.parse_args()
    data=build()
    data['relief']=build_relief(args.relief_subdivisions)
    args.output.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n')
    print(json.dumps({'curve_checks':data['maxima'],'relief_statistics':data['relief']['statistics']},indent=2))

if __name__ == '__main__':
    main()
