"""Compute coupled polygonal ends and their conformal images."""
from pathlib import Path
import argparse
import cmath
import json
import math

PI = math.pi
SAMPLES = 4096


def point(z):
    return [z.real, z.imag]


def transform(z, origin=0j, unit=1):
    return origin + unit * z


def line(out, points, role="contour", closed=False):
    out.append(dict(points=[point(z) for z in points], role=role, closed=closed))


def arrow(out, start, end, role="shaft", length=1.45, halfwidth=.55):
    direction = (end - start) / abs(end - start)
    rear = end - .64 * length * direction
    line(out, [start, rear], role)
    line(out, [end, end - length * direction + halfwidth * 1j * direction,
               rear, end - length * direction - halfwidth * 1j * direction],
         "head", True)


def ring(out, center, filled=False):
    radius = .38 if filled else .46
    line(out, [center + radius * cmath.exp(2j * PI * k / 96)
               for k in range(96)], "dot" if filled else "ring", True)


def polygon_hatch(out, polygon, spacing=2.8, slope=1):
    """Clip parallel hatch lines to an explicitly computed simple polygon."""
    values = [z.imag - slope * z.real for z in polygon]
    edges = list(zip(polygon, polygon[1:] + polygon[:1]))
    for k in range(math.floor(min(values) / spacing),
                   math.ceil(max(values) / spacing) + 1):
        intercept = k * spacing
        crossings = []
        for a, b in edges:
            va, vb = a.imag - slope * a.real, b.imag - slope * b.real
            if (va <= intercept < vb) or (vb <= intercept < va):
                crossings.append(a + (b - a) * (intercept - va) / (vb - va))
        crossings.sort(key=lambda z: z.real)
        for a, b in zip(crossings[::2], crossings[1::2]):
            if abs(b - a) > 1e-9:
                line(out, [a, b], "hatch")


def exact_hatch(out, bounds, mapping, predicate, spacing, slope=1,
                circle=None, levels=()):
    """Clip a line using exact rectangle, horizontal and circle crossings."""
    xmin, xmax, ymin, ymax = bounds
    values = [y - slope * x for x in [xmin, xmax] for y in [ymin, ymax]]
    for k in range(math.floor(min(values) / spacing),
                   math.ceil(max(values) / spacing) + 1):
        b = k * spacing
        xs = [xmin, xmax]
        if slope:
            xs += [(y - b) / slope for y in (ymin, ymax, *levels)]
        if circle:
            c, radius = circle
            aa = 1 + slope * slope
            bb = 2 * (slope * (b - c.imag) - c.real)
            cc = c.real * c.real + (b - c.imag) ** 2 - radius * radius
            disc = bb * bb - 4 * aa * cc
            if disc >= 0:
                xs += [(-bb + sign * math.sqrt(disc)) / (2 * aa)
                       for sign in [-1, 1]]
        xs = sorted(set(x for x in xs if xmin - 1e-10 <= x <= xmax + 1e-10))
        for a, c in zip(xs, xs[1:]):
            z = complex((a + c) / 2, slope * (a + c) / 2 + b)
            if ymin <= z.imag <= ymax and predicate(z):
                line(out, [mapping(complex(a, slope * a + b)),
                           mapping(complex(c, slope * c + b))], "hatch")


def arc(center, radius, lo, hi, count=2048):
    return [center + radius * cmath.exp(1j * (lo + (hi - lo) * j / count))
            for j in range(count + 1)]


def solve(v, b):
    lo, hi = 1.5, 2.8
    center = complex(-1, b)
    for _ in range(48):
        mid = (lo + hi) / 2
        if abs(complex(mid, v) + cmath.exp(complex(mid, v)) - center) < 10:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def polygon_examples():
    paths, anchors = [], {}
    # The first three panels and the half-strip have straight boundaries.
    for name, origin in [('a', 0j), ('b', -45j), ('v', -105j), ('g', 61+0j)]:
        if name == 'a':
            polygon_hatch(paths, [origin, origin+43, origin+43+14j, origin+14j])
            arrow(paths, origin+21.5, origin)
            arrow(paths, origin+21.5, origin+43)
            anchors['a-I'] = point(origin+21.5-2.8j)
        elif name == 'b':
            polygon_hatch(paths, [origin, origin+43, origin+43+18j, origin+18j], 7.6)
            arrow(paths, origin+13+8j, origin+43+8j)
            anchors['b-II'] = point(origin+26+11.8j)
            anchors['b-I'] = point(origin+26+4.2j)
        elif name == 'v':
            polygon_hatch(paths, [origin, origin+43, origin+43+14j, origin+14j])
            for y in [0, 14]:
                arrow(paths, origin+21.5+y*1j, origin+y*1j)
                arrow(paths, origin+21.5+y*1j, origin+43+y*1j)
        else:
            polygon_hatch(paths, [origin, origin+43, origin+43+14j, origin+14j], 7.6)
            line(paths, [origin+14j, origin])
            for y in [0, 14]:
                arrow(paths, origin+y*1j, origin+43+y*1j)
            anchors['g-II'] = point(origin+22+10.8j)
            anchors['g-III'] = point(origin+4+7j)
            anchors['g-I'] = point(origin+22+3.1j)
    # The two circles are affine pullbacks of the same radius-ten cuts.
    for name, origin, center, radius, unit, bounds in [
        ('d', 61-45j, .4+1j, 10/PI, 5.4, (-4, 4, -.8, 4.25)),
        ('e', 61-105j, .5j, 5/PI, 10.5, (-2.3, 2.3, -1.2, 2.2)),
    ]:
        offset = origin + complex(-bounds[0]*unit, -bounds[2]*unit)
        mapping = lambda z: transform(z, offset, unit)
        exact_hatch(paths, bounds, mapping, lambda z: True, 7.6/unit)
        selected = lambda z: abs(z-center)>radius and (
            z.imag>1 or (z.imag>=0 and z.real>center.real)
            or (name=='e' and z.imag<0))
        exact_hatch(paths, bounds, mapping, selected, 2.8/unit, -1,
                    (center, radius), [0, 1])
        upper_left = center.real-math.sqrt(radius*radius-(1-center.imag)**2)
        if name == 'd':
            lower = center.real+math.sqrt(radius*radius-center.imag**2)
            lo = math.atan2(-center.imag, lower-center.real)
            hi = math.atan2(1-center.imag, upper_left-center.real)
            line(paths, [mapping(z) for z in arc(center,radius,lo,hi)])
            arrow(paths, mapping(.4+1j), mapping(bounds[0]+1j))
            arrow(paths, mapping(-.4+0j), mapping(bounds[1]+0j))
            coords = {'III':-2+1.5j,'IV':-2+.5j,'II':2+.5j,'I':2-.48j}
        else:
            lower = center.real-math.sqrt(radius*radius-center.imag**2)
            lo = math.atan2(-center.imag, lower-center.real)
            hi = math.atan2(1-center.imag, upper_left-center.real)
            line(paths, [mapping(z) for z in arc(center,radius,lo,hi)])
            arrow(paths, mapping(.4+1j), mapping(bounds[0]+1j))
            arrow(paths, mapping(-.4+0j), mapping(bounds[0]+0j))
            coords = {'II':-.5+1.32j,'III':-1.15+.75j,
                      'IV':-1.15+.25j,'I':-1.0-.28j}
        for z in [-.4+0j,.4+1j]:ring(paths,mapping(z))
        for key,z in coords.items():
            p=mapping(z)
            phase=(p.imag-p.real-(offset.imag-offset.real)) % 7.6
            shift=(phase-3.8+3.8) % 7.6-3.8
            anchors[name+'-'+key]=point(p+shift)
    for key in ['b-II','b-I','g-II','g-III','g-I']:
        p=complex(*anchors[key]);phase=(p.imag-p.real) % 7.6
        shift=(phase-3.8+3.8) % 7.6-3.8
        anchors[key]=point(p+shift)
    return dict(paths=paths, anchors=anchors)


def mapped_end(full):
    paths, anchors = [], {}
    vmin, vmax, b = (-PI, PI, 0) if full else (0, PI, PI)
    vv = [vmin+(vmax-vmin)*j/SAMPLES for j in range(SAMPLES+1)]
    uu = [complex(solve(v,b),v) for v in vv]
    zz = [u+cmath.exp(u) for u in uu]
    tt = [cmath.exp(-u/(2 if full else 1)) for u in uu]
    center=-1+b*1j
    if full:
        zorigin,zunit=complex(22,28),1.7
        uorigin,uunit=complex(67,44),3.2
        torigin,tunit=complex(75,8),45
        zbounds=(-13,12,-12,12)
    else:
        zorigin,zunit=complex(17,6),1.25
        uorigin,uunit=complex(54,6),4.8
        torigin,tunit=complex(96,6),90
        zbounds=(-13,12,0,14.5)
    mz=lambda z:zorigin+zunit*z
    mu=lambda z:uorigin+uunit*(z-1.5)
    mt=lambda z:torigin+tunit*z*(1 if full else -1)
    selected=lambda z:abs(z-center)>10 and (z.imag>vmax or
        (full and z.imag<vmin) or z.real>center.real)
    exact_hatch(paths,zbounds,mz,selected,2.8/zunit,1,(center,10),[vmin,vmax])
    line(paths,[mz(z) for z in zz])
    if full:
        for z in [zz[0],zz[-1]]:arrow(paths,mz(z),mz(complex(-13,z.imag)))
        for y in [-PI,PI]:
            line(paths,[mz(complex(zz[0].real,y)),mz(complex(-1,y))], 'guide')
            ring(paths,mz(complex(-1,y)),True)
        line(paths,[mz(-13+0j),mz(12+0j)],'guide')
    else:
        arrow(paths,mz(zz[-1]),mz(complex(-13,PI)))
        arrow(paths,mz(zz[0]),mz(12+0j))
        line(paths,[mz(complex(-13,0)),mz(zz[0])],'guide')
        line(paths,[mz(zz[-1]),mz(center),mz(-1+0j)],'guide')
    uright=6.8 if full else 6.1
    upoly=[mu(u)for u in uu]+[mu(complex(uright,vmax)),mu(complex(uright,vmin))]
    polygon_hatch(paths,upoly)
    line(paths,[mu(u)for u in uu])
    for u in [uu[0],uu[-1]]:arrow(paths,mu(u),mu(complex(uright,u.imag)))
    dimx=8.8 if full else 1.12
    gap=1.7/uunit;mid=(vmin+vmax)/2
    for y,end in [(mid-gap,vmin),(mid+gap,vmax)]:
        arrow(paths,mu(complex(dimx,y)),mu(complex(dimx,end)))
    for y in [vmin,vmax]:
        start=uright if full else dimx-.24
        line(paths,[mu(complex(start,y)),mu(complex(dimx+.24,y))],'tick')
    if full:arrow(paths,mu(complex(uu[SAMPLES//2].real,0)),mu(complex(uright+.8,0)),'dashed-shaft')
    tpoly=[mt(t)for t in tt]
    polygon_hatch(paths,tpoly,2.8,-1 if full else 1)
    line(paths,tpoly);line(paths,[tpoly[-1],tpoly[0]])
    if full:ring(paths,torigin)
    anchors.update(zeta=point(mz(complex(11,12 if full else 14.5))+4j),
                   upper=point(mz(complex(-1,PI))+3.3j),
                   lower=point(mz(complex(-1,-PI))-3.3j),
                   xi=point(mz(12+0j)),
                   uprime=point(mu(complex((1.5+uright)/2,vmax))+4j),
                   dimension=point(mu(complex(dimx,mid))),
                   t=point(torigin+complex(14,23 if full else 20)),
                   O=point(torigin+complex(-2.4,-2.5)),
                   a=point(complex(20,3 if full else -1)),
                   b=point(complex(80 if full else 65,29 if full else -1)),
                   c=point(complex(82 if full else 96,-15 if full else -1)))
    residual=max(abs(abs(z-center)-10)for z in zz)
    return dict(paths=paths,anchors=anchors,proof=dict(radius=10,center=point(center),
                parameter=[vmin,vmax],segments=SAMPLES,bisections=48,
                sampled_max_circle_residual=residual,finite_consistency_only=True,
                x_range=[min(u.real for u in uu),max(u.real for u in uu)],
                ideal_chord_error_mm=dict(middle=257*((vmax-vmin)/SAMPLES)**2/8*uunit,
                                         first=4800*((vmax-vmin)/SAMPLES)**2/8*zunit,
                                         last=(64 if full else 62)*((vmax-vmin)/SAMPLES)**2/8*tunit),
                third_display_rotation=0 if full else PI))


def radial_star():
    paths,anchors=[],{}
    origin=complex(28,5);unit=18
    mz=lambda z:origin+unit*z
    # Six actual slit tips and five displayed infinity accesses.
    for k in range(6):line(paths,[mz(0j),mz(cmath.exp(k*PI*1j/3))])
    for j in range(5):
        angle=j*PI/6;d=cmath.exp(1j*angle)
        start=d if j%2==0 else 0j
        arrow(paths,mz(start),mz(2.22*d),'dashed-shaft')
        anchors['B'+str(j)]=point(mz(2.22*d)+2.5j*d)
    # A common sector and dimension use the same angular data.
    polygon_hatch(paths,[mz(0j)]+[mz(z)for z in arc(0j,1,0,PI/6,256)])
    radius_angle=1.3;head_length=1.1
    trim=.64*head_length/(unit*radius_angle)
    line(paths,[mz(z)for z in arc(0j,radius_angle,trim,PI/6-trim,128)],'shaft')
    for angle,sgn in [(0,-1),(PI/6,1)]:
        tip=mz(radius_angle*cmath.exp(1j*angle))
        direction=sgn*1j*cmath.exp(1j*angle)
        rear=tip-.64*head_length*direction
        line(paths,[tip,tip-head_length*direction+.43j*direction,
                    rear,tip-head_length*direction-.43j*direction],'head',True)
    anchors.update(A=point(mz(1)+complex(0,-3)),
                   C=point(mz(cmath.exp(PI*1j/3))+complex(-2.3,1.8)),
                   D=point(mz(cmath.exp(2*PI*1j/3))+complex(2.3,1.8)),
                   O=point(mz(0j)+complex(-5,2.9)),
                   z=point(origin+complex(-20,38)),
                   angle=point(mz(1.6*cmath.exp(PI*1j/12))))
    c=complex(87,21);radius=18
    line(paths,arc(c,radius,0,2*PI))
    for j in range(5):line(paths,[c,c+radius*cmath.exp(-j*PI*1j/6)],'guide')
    anchors['zeta']=point(c+complex(10,24));anchors['Bprime']=point(c+complex(-3,0))
    for key,j in [('Aprime',0),('Oprime1',1),('Cprime',2),('Oprime2',3),('Dprime',4)]:
        p=c+radius*cmath.exp(-j*PI*1j/6)
        anchors[key]=point(p+5.5*cmath.exp(-j*PI*1j/6))
    return dict(paths=paths,anchors=anchors,proof=dict(n=3,view_radius=2.22,
                left_tips=[point(cmath.exp(k*PI*1j/3))for k in range(6)],
                right_prevertices=[point(cmath.exp(-j*PI*1j/6))for j in range(12)],
                holomorphic_root_factor_at_zero=1))


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,
        default=Path(__file__).resolve().parents[1]/'assets/diagrams/08-07b-infinite-polygon-geometry.json')
    args=parser.parse_args();data=dict(version=1,unit='mm',figures={
        '78':polygon_examples(),'79':mapped_end(False),
        '80':mapped_end(True),'81':radial_star()})
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n')
    print(json.dumps({k:dict(paths=len(v['paths']),**v.get('proof',{}))
                      for k,v in data['figures'].items()},indent=2))


if __name__=='__main__':main()
