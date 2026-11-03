"""Generate vector magnitude and phase contours of Gamma and its reciprocal.

Python 3 standard library only. The function is evaluated by recurrence and
the Stirling expansion in the right half-plane (DLMF 5.5.1 and 5.11.1).
"""

import argparse
import cmath
import json
import math
from pathlib import Path
from functools import lru_cache


COEFFICIENTS = (
    1 / 12, -1 / 360, 1 / 1260, -1 / 1680, 1 / 1188,
    -691 / 360360, 1 / 156, -3617 / 122400,
)


@lru_cache(maxsize=400000)
def reciprocal_gamma(z, shift=40):
    z = complex(z)
    if z.imag == 0 and z.real <= 0 and z.real == int(z.real):
        return 0j
    w = z + shift
    result = (w - .5) * cmath.log(w) - w + .5 * math.log(2 * math.pi)
    result += sum(a / w ** (2 * k + 1)
                  for k, a in enumerate(COEFFICIENTS))
    terms = [cmath.log(z + k) for k in range(shift)]
    total = complex(math.fsum(t.real for t in terms),
                    math.fsum(t.imag for t in terms))
    return cmath.exp(total - result)


def gamma(z, shift=40):
    inverse = reciprocal_gamma(z, shift)
    return 1 / inverse if inverse else complex(math.inf)


def function(z, reciprocal):
    return reciprocal_gamma(z) if reciprocal else gamma(z)


def derivative(z, reciprocal, shift=40):
    if reciprocal and z.imag == 0 and z.real <= 0 and z.real == int(z.real):
        k = -int(z.real)
        return (-1) ** k * math.factorial(k)
    w = z + shift
    psi = cmath.log(w) - .5 / w
    psi -= sum((2 * k + 1) * a / w ** (2 * k + 2)
               for k, a in enumerate(COEFFICIENTS))
    psi -= sum(1 / (z + k) for k in range(shift))
    return (-1 if reciprocal else 1) * function(z, reciprocal) * psi


def inverse_near(target, start, reciprocal):
    """Refine a nearby point on a prescribed complex level."""
    z = complex(start)
    for _ in range(20):
        f = function(z, reciprocal)
        d = derivative(z, reciprocal)
        if not d:
            break
        step = (f - target) / d
        z -= step
        if abs(step) < 2e-13:
            break
    return z


def ceiling(x, reciprocal):
    if reciprocal or x >= -1.5:
        return 6
    if x < -3.5:
        return 2.3
    return 3.2 if x < -2.5 else 4.3


def lift_phase(curve, degrees, cap, reciprocal):
    """Lift argument contours and include their exact cap intersections."""
    lines, line = [], []
    previous = None
    for x, y in curve:
        z = complex(x, y)
        h = abs(function(z, reciprocal))
        cap = ceiling(x, reciprocal)
        if previous is not None:
            p, ph, pc = previous
            if (ph <= pc) != (h <= cap):
                cap = pc if ph <= pc else cap
                target = cap * cmath.exp(1j * math.radians(degrees))
                t = (cap - ph) / (h - ph)
                crossing = inverse_near(target, p + t * (z - p), reciprocal)
                q = [crossing.real, crossing.imag, cap]
                if ph <= cap:
                    line.append(q)
                    if len(line) > 1:
                        lines.append(line)
                    line = []
                else:
                    line = [q]
        if h <= cap:
            line.append([x, y, h])
        previous = z, h, ceiling(x, reciprocal)
    if len(line) > 1:
        lines.append(line)
    return lines


def join_segments(segments):
    def key(p):
        return tuple(round(t, 9) for t in p)
    ends = {}
    for index, segment in enumerate(segments):
        for p in segment:
            ends.setdefault(key(p), []).append(index)
    unused = set(range(len(segments)))
    lines = []
    while unused:
        index = min(unused)
        unused.remove(index)
        line = list(segments[index])
        for side in (1, 0):
            while True:
                endpoint = line[-1] if side else line[0]
                choices = [i for i in ends[key(endpoint)] if i in unused]
                if not choices:
                    break
                index = min(choices)
                unused.remove(index)
                a, b = segments[index]
                p = b if key(a) == key(endpoint) else a
                if side:
                    line.append(p)
                else:
                    line.insert(0, p)
        lines.append(line)
    return lines


def contours(xs, ys, values, level, reciprocal, phase=False):
    angle = math.radians(level) if phase else 0
    rotation = {0: 1 + 0j, 90: -1j, -90: 1j, 180: -1 + 0j}.get(
        level, cmath.exp(-1j * angle)) if phase else 1 + 0j

    def scalar(z):
        f = function(z, reciprocal)
        if phase:
            return (f * rotation).imag
        return math.log(abs(f)) - math.log(level) if f else -1e6

    def value(f):
        if not math.isfinite(f.real):
            return None if phase else 1e6
        return (f * rotation).imag if phase else (
            math.log(abs(f)) - math.log(level) if f else -1e6)

    def crossing(a, b, va, vb):
        if va == 0:
            return a
        if vb == 0:
            return b
        for _ in range(36):
            middle = (a + b) / 2
            vm = scalar(middle)
            if (va < 0) == (vm < 0):
                a, va = middle, vm
            else:
                b, vb = middle, vm
        return (a + b) / 2

    segments = []
    for iy in range(len(ys) - 1):
        for ix in range(len(xs) - 1):
            coordinates = [complex(xs[ix], ys[iy]),
                           complex(xs[ix + 1], ys[iy]),
                           complex(xs[ix + 1], ys[iy + 1]),
                           complex(xs[ix], ys[iy + 1])]
            fs = [values[iy][ix], values[iy][ix + 1],
                  values[iy + 1][ix + 1], values[iy + 1][ix]]
            vs = [value(f) for f in fs]
            if any(v is None for v in vs):
                continue
            found = []
            for edge in range(4):
                other = (edge + 1) % 4
                if (vs[edge] < 0) != (vs[other] < 0):
                    z = crossing(coordinates[edge], coordinates[other],
                                 vs[edge], vs[other])
                    if (not phase
                            or (function(z, reciprocal) * rotation).real > 0):
                        found.append((z.real, z.imag))
            if len(found) == 2:
                segments.append(found)
            elif len(found) == 4:
                center = sum(coordinates) / 4
                if (scalar(center) < 0) == (vs[0] < 0):
                    segments.extend((found[0:2], found[2:4]))
                else:
                    segments.extend(([found[0], found[3]], found[1:3]))
    return join_segments([s for s in segments if math.dist(s[0], s[1]) > 1e-10])


def grid(first, last, step):
    count = round((last - first) / step)
    values = [first + (last - first) * k / count for k in range(count + 1)]
    values.extend(float(k) for k in
                  range(math.ceil(first), math.floor(last) + 1))
    return sorted(set(values))


def projection(point, reciprocal):
    x, y, h = point
    return (30 * x + (20 if reciprocal else -20) * y, 20 * y + 34 * h)


def simplify(points, reciprocal, tolerance=.025):
    if len(points) < 3:
        return points
    a, b = projection(points[0], reciprocal), projection(points[-1], reciprocal)
    v = (b[0] - a[0], b[1] - a[1])
    den = v[0] ** 2 + v[1] ** 2
    maximum, index = 0, 0
    for k, point in enumerate(points[1:-1], 1):
        q = projection(point, reciprocal)
        u = (q[0] - a[0], q[1] - a[1])
        t = min(1, max(0, (u[0] * v[0] + u[1] * v[1]) / den)) if den else 0
        distance = math.hypot(u[0] - t * v[0], u[1] - t * v[1])
        if distance > maximum:
            maximum, index = distance, k
    if maximum <= tolerance:
        return [points[0], points[-1]]
    return (simplify(points[:index + 1], reciprocal, tolerance)[:-1]
            + simplify(points[index:], reciprocal, tolerance))


def visibility_runs(points, reciprocal, bounds, magnitude=None, phase=None):
    """Clip numerical surface polylines against the same capped graph."""
    if not points:
        return []
    vertices = simplify(points, reciprocal)
    samples = []
    for a, b in zip(vertices, vertices[1:]):
        pa, pb = projection(a, reciprocal), projection(b, reciprocal)
        count = max(1, math.ceil(math.dist(pa, pb) / 1.5))
        samples.extend([[a[j] + (b[j] - a[j]) * k / count for j in range(3)]
                        for k in range(count)])
    samples.append(vertices[-1])

    def refine(point):
        z = complex(point[0], point[1])
        if phase is not None:
            target = point[2] * cmath.exp(1j * math.radians(phase))
        elif magnitude is not None:
            current_phase = cmath.phase(function(z, reciprocal))
            target = magnitude * cmath.exp(1j * current_phase)
        else:
            return point
        exact = inverse_near(target, z, reciprocal)
        return [exact.real, exact.imag, point[2]]

    samples = [refine(point) for point in samples]

    def subdivide(a, b, depth=0):
        middle = [(a[j] + b[j]) / 2 for j in range(3)]
        exact = refine(middle)
        deviation = math.dist(projection(middle, reciprocal),
                              projection(exact, reciprocal))
        if deviation > .025 and depth < 12:
            return (subdivide(a, exact, depth + 1)[:-1]
                    + subdivide(exact, b, depth + 1))
        return [a, b]

    if magnitude is not None or phase is not None:
        dense = []
        for a, b in zip(samples, samples[1:]):
            dense.extend(subdivide(a, b)[:-1])
        dense.append(samples[-1])
        samples = dense
    first_x, last_x, first_y, last_y = bounds
    sign = 1 if reciprocal else -1
    ray_ratio = 20 / 30
    maximum_t = last_y - first_y

    def visible(point):
        x, y, h = point
        if h > ceiling(x, reciprocal) + 1e-8:
            return False
        steps = [.04 * k for k in range(1, math.ceil(maximum_t / .04) + 1)]
        if not reciprocal:
            # Include closest approaches to every pole and its cap scale.
            # A uniform ray grid alone can miss the narrowest capped peak.
            speed = math.sqrt(1 + ray_ratio ** 2)
            for k in range(5):
                t_near = ((x + k) * ray_ratio + y) / (1 + ray_ratio ** 2)
                radius = 1 / (math.factorial(k) * ceiling(-k, False))
                steps.extend(t_near + sign * multiple * radius / speed
                             for sign in (-1, 1)
                             for multiple in (0, .25, .5, .75, 1, 1.5, 2))
        for t in sorted(set(t for t in steps if 0 < t <= maximum_t)):
            xx, yy = x + sign * ray_ratio * t, y - t
            if not first_y <= yy <= last_y or not first_x <= xx <= last_x:
                break
            height = min(ceiling(xx, reciprocal),
                         abs(function(complex(xx, yy), reciprocal)))
            if height > h + (20 / 34) * t + .003:
                return False
        return True

    result, line = [], []
    previous, was_visible = None, False
    for point in samples:
        is_visible = visible(point)
        if previous is not None and is_visible != was_visible:
            a, b = previous, point
            for _ in range(28):
                middle = [(a[j] + b[j]) / 2 for j in range(3)]
                if visible(middle) == was_visible:
                    a = middle
                else:
                    b = middle
                if math.dist(projection(a, reciprocal),
                             projection(b, reciprocal)) < .005:
                    break
            boundary = refine([(a[j] + b[j]) / 2 for j in range(3)])
            if was_visible:
                line.append(boundary)
                if len(line) > 1:
                    result.append(line)
                line = []
            else:
                line = [boundary]
        if is_visible:
            line.append(point)
        previous, was_visible = point, is_visible
    if len(line) > 1:
        result.append(line)
    return result


def scene(model):
    reciprocal = model['function'] == 'reciprocal-gamma'
    result = dict(function=model['function'], bounds=model['bounds'],
                  cuts=[cut for cut in model['cuts'] if len(cut['curve']) > 3],
                  magnitude=[], phase=[], roof=[])
    result['projection'] = dict(x=[30, 20 if reciprocal else -20, 0],
                                y=[0, 20, 34])
    xs, ys, heights = model['x'], model['y'], model['heights']
    for j in range(len(ys) - 1):
        for i in range(len(xs) - 1):
            result['roof'].append([
                [xs[i], ys[j], heights[j][i]],
                [xs[i + 1], ys[j], heights[j][i + 1]],
                [xs[i + 1], ys[j + 1], heights[j + 1][i + 1]],
                [xs[i], ys[j + 1], heights[j + 1][i]],
            ])
    first_x, last_x, first_y, last_y = model['bounds']

    def lift(x, y):
        return [x, y, min(ceiling(x, reciprocal),
                         abs(function(complex(x, y), reciprocal)))]

    result['front'] = simplify([lift(x, first_y) for x in xs], reciprocal)
    result['side'] = simplify([lift(last_x, y) for y in ys], reciprocal)
    result['front_hatch'] = [lift(x, first_y)
                             for x in grid(first_x, last_x, .07)]
    result['side_hatch'] = [lift(last_x, y) for y in grid(first_y, last_y, .07)]
    result['cap_regions'] = []
    for cut in model['cuts']:
        curve, height = cut['curve'], cut['height']
        if len(curve) < 4:
            continue
        polygon = [[x, y, height] for x, y in curve]
        if math.dist(curve[0], curve[-1]) > 1e-7:
            if reciprocal:
                polygon.append([first_x, last_y, height])
            elif not (abs(curve[0][0] - last_x) < 1e-8
                      and abs(curve[-1][0] - last_x) < 1e-8):
                continue
        result['cap_regions'].append(polygon)
    for row in model['magnitude']:
        runs, components = [], []
        for index, curve in enumerate(row['curves']):
            points = [[x, y, row['level']] for x, y in curve]
            visible = visibility_runs(points, reciprocal, model['bounds'],
                                      magnitude=row['level'])
            runs.extend(visible)
            components.extend([index] * len(visible))
        result['magnitude'].append(dict(level=row['level'], lines=runs,
                                        components=components))
    for row in model['phase']:
        runs, components = [], []
        for index, curve in enumerate(row['lifted']):
            visible = visibility_runs(curve, reciprocal, model['bounds'],
                                      phase=row['degrees'])
            runs.extend(visible)
            components.extend([index] * len(visible))
        result['phase'].append(dict(degrees=row['degrees'], lines=runs,
                                    components=components))
    # The curtains and cut faces share the exact endpoints of surface wires.
    # Independent chord approximations could otherwise overpaint a junction.
    front_junctions = list(result['front'])
    side_junctions = list(result['side'])
    cap_junctions = []
    for row in result['magnitude'] + result['phase']:
        for line in row['lines']:
            for point in (line[0], line[-1]):
                x, y, h = point
                if abs(y - first_y) < 1e-8:
                    front_junctions.append([x, first_y, h])
                if abs(x - last_x) < 1e-8:
                    side_junctions.append([last_x, y, h])
                if abs(h - ceiling(x, reciprocal)) < 1e-8:
                    cap_junctions.append(point)
    front_points = {round(q[0], 12): q for q in front_junctions}
    side_points = {round(q[1], 12): q for q in side_junctions}
    result['front'] = sorted(front_points.values())
    result['side'] = sorted(side_points.values(),
                            key=lambda q: q[1])
    for point in cap_junctions:
        polygons = [poly for poly in result['cap_regions']
                    if abs(poly[0][2] - point[2]) < 1e-8]
        closest = None
        target = projection(point, reciprocal)
        for poly in polygons:
            for i, (a, b) in enumerate(zip(poly, poly[1:] + poly[:1])):
                pa, pb = projection(a, reciprocal), projection(b, reciprocal)
                v = (pb[0] - pa[0], pb[1] - pa[1])
                den = v[0] ** 2 + v[1] ** 2
                if not den:
                    continue
                u = (target[0] - pa[0], target[1] - pa[1])
                t = min(1, max(0, (u[0] * v[0] + u[1] * v[1]) / den))
                distance = math.hypot(u[0] - t * v[0], u[1] - t * v[1])
                if closest is None or distance < closest[0]:
                    closest = distance, poly, i
        if closest is not None and closest[0] < .1:
            _, polygon, i = closest
            if all(math.dist(point, q) > 1e-10 for q in polygon):
                polygon.insert(i + 1, point)
    result['labels'] = relief_labels(result)
    place_labels(result)
    return result


def relief_labels(surface):
    reciprocal = surface['function'] == 'reciprocal-gamma'
    if reciprocal:
        phases = [
            ('pm', 0, -115, 155), ('-', 90, -94, 100),
            ('mp', 180, -74, 105), ('+', 90, -54, 110),
            ('pm', 0, -34, 115), ('-', 90, -14, 120),
            ('mp', 180, 6, 125), ('+', 90, 26, 130),
            ('pm', 0, 46, 135), ('-', 90, 116, 155),
            ('mp', 180, 141, 165), ('+', 90, 166, 175),
        ]
        magnitudes = [(str(k), k, -45, 34 * k + 15) for k in range(1, 6)]
        magnitudes += [(str(k), k, 145, 34 * k + 40) for k in range(1, 6)]
        magnitudes += [(text, level, x, 20) for text, level, x in (
            ('1,0', 1, 40), ('0,8', .8, 52), ('0,6', .6, 65),
            ('0,4', .4, 83), ('0,2', .2, 110))]
    else:
        phases = [
            ('mp', 180, -134, 10), ('pm', 90, -123, -5),
            ('pm', 0, -113, -14), ('-', 90, -94, 19),
            ('mp', 0, -105, 8), ('mp', 180, -78, 16),
            ('+', 90, -62, 9), ('pm', 0, -44, 9),
            ('-', 90, -27, 9), ('mp', 180, -7, 9),
            ('pm', 0, -44, 93), ('mp', 180, -15, 139),
            ('+', 180, 78, 123), ('+', 90, 86, 109),
            ('+', 30, 48, 38), ('+', 0, 36, 28),
            ('pm', 0, 25, 21), ('+', 30, 33, 13),
            ('pm', 0, 37, -2), ('-', 30, 72, 11),
            ('-', 90, 92, 3), ('-', 180, 155, 54),
            ('mp', 180, -72, 44), ('+', 90, 12, 9),
        ]
        magnitudes = [
            ('0,001', .001, -162, 37), ('0,01', .01, -135, 24),
            ('0,1', .1, -109, 17), ('3', 3, -88, 100),
            ('2', 2, -89, 69), ('0,8', .8, -94, 25),
            ('0,6', .6, -82, 16), ('0,4', .4, -82, 8),
            ('0,2', .2, -82, -1), ('0,1', .1, -82, -8),
            ('0,01', .01, -82, -23), ('0,001', .001, -82, -36),
            ('1', 1, -35, 24), ('2', 2, -44, 68),
            ('3', 3, -41, 105), ('4', 4, -36, 139),
            ('5', 5, -31, 169), ('5', 5, -4, 170),
            ('1', 1, 62, 26), ('2', 2, 88, 70),
            ('3', 3, 100, 102), ('0,8', .8, 32, 41),
            ('1,0', 1, 104, 12), ('0,8', .8, 101, 3),
            ('0,6', .6, 94, -6), ('0,4', .4, 91, -17),
            ('0,2', .2, 85, -30),
            ('1', 1, -94, 36),
        ]

    def nearest(rows, values, target):
        candidates = [(point, row.get('degrees', row.get('level')), component)
                      for row in rows
                      if row.get('degrees', row.get('level')) in values
                      for line, component in
                      zip(row['lines'], row['components'])
                      for point in line]
        return min(candidates, key=lambda item:
                   math.dist(projection(item[0], reciprocal), target))

    labels = []
    for k, (sign, number, x, y) in enumerate(phases, 1):
        values = [number]
        if sign == '-':
            values = [-number] if number != 180 else [180]
        elif sign in ('pm', 'mp') and number not in (0, 180):
            values = [number, -number]
        p, family_value, component = nearest(surface['phase'], values, (x, y))
        labels.append(dict(id=f'P{k:02d}', kind='phase', sign=sign,
                           number=number, point=p, angle=75,
                           offset=[-6, 2], family_value=family_value,
                           component=component))
    for k, (text, value, x, y) in enumerate(magnitudes, 1):
        p, family_value, component = nearest(
            surface['magnitude'], [value], (x, y))
        labels.append(dict(id=f'M{k:02d}', kind='magnitude', text=text,
                           number=value, point=p, angle=0,
                           offset=[-6, 5], family_value=family_value,
                           component=component))
    return labels


def place_labels(surface):
    """Anchor labels at inverse images of prescribed function values."""
    reciprocal = surface['function'] == 'reciprocal-gamma'
    layouts = (
        (
            ('P01', -4.44599429074389, -1.35997934642709e-16,
             30, (-8.970733853, -14.160718), False),
            ('P02', -4.27831459760717, -0.574430107958186,
             0, (-10.00601003, -18.0244213), False),
            ('P03', -3.09741349922719, -1.60203068810876e-17,
             90, (-15, 8), False),
            ('P04', -3.00796618464893, -0.0802686394681754,
             80, (-12.57417554, 26.58740509), False),
            ('P05', -3.08628240128553, 3.57790171777677e-17,
             75, (16.04180166, 1.913269281), False),
            ('P06', -2.23336602262028, -5.32398065782404e-17,
             90, (-15, 24), False),
            ('P07', -2.03622694715917, -0.208884271621323,
             90, (-14.84357204, 25.39032038), False),
            ('P08', -1.57554599231163, -0.0886076349438736,
             90, (6, -3.673940397e-16), False),
            ('P09', -1.02241979613133, -0.245794190505148,
             80, (-20.21469535, -16.74413604), False),
            ('P10', -0.378881760853627, -1.60647147582928e-16,
             85, (-2.889235665, 24.34445147), False),
            ('P11', -1.34347906289832, 3.6059415867466e-17,
             75, (-6.345378659, 26.54686742), False),
            ('P12', -0.290752722797107, -1.6941869121157e-16,
             75, (25.55007066, 14.56687644), False),
            ('P13', 3.87743009633, 2.42641599956,
             75, (-2.759076771, 9.021501836), False),
            ('P14', 3.51633009187988, 1.37722646851854,
             65, (-25.55007066, -14.56687644), False),
            ('P15', 2.1304541766729, 0.949050944109087,
             55, (23.10280773, 3.355633291), False),
            ('P16', 0.155329915179023, 0,
             75, (-1.72380059, 12.88520514), False),
            ('P17', 0.155329915179023, 0,
             75, (7.935457673, 10.29701469), False),
            ('P18', 0.467074705765726, -0.27237392307645,
             50, (7.766458201, 24.81294273), False),
            ('P19', 1.4295982972805, -0.459490571403472,
             70, (24.18325799, 16.73828046), False),
            ('P20', 2.10000000000037, -0.974250299596167,
             75, (15.87091535, 20.59402938), False),
            ('P21', 2.74913373396132, -1.74242424242384,
             75, (1.382027951, 24.47631506), False),
            ('P22', 4.01669952333687, -2.36767869559134,
             80, (-7.007816897, -10.94945215), False),
            ('P23', -0.810098460563566, 6.61287210820941e-17,
             90, (-17, 16), False),
            ('P24', 0.0680734882971493, -0.400610497470207,
             80, (10.07640278, 22.59349701), False),
            ('M01', -4.23362841517284, 1.75983898634618,
             0, (-20, -5), False),
            ('M02', -3.71681824972603, 1.22802334048788,
             10, (-24, -13), False),
            ('M03', -4.30437192261278, 0.0199999999999495,
             0, (-27.5821436, -10.20908196), False),
            ('M04', -2.98000000000004, -0.0531218787150966,
             0, (4, 5), False),
            ('M05', -3.01999999999996, -0.0780525337711356,
             0, (-8, 5), False),
            ('M06', 1.45095674328361, 0.462649077076433,
             20, (6, -15), False),
            ('M07', 0.699992461049015, -0.887545413328367,
             0, (20.68336705, 20.90928807), False),
            ('M08', 0.637546933338725, -1.17984885497787,
             -10, (24, 17), False),
            ('M09', 1.11951006586867, -1.85615884239832,
             -10, (16.62516494, 2.145667922), False),
            ('M10', 0.266849127366245, -1.95287431603692,
             -10, (20.68336705, -20.90928807), False),
            ('M11', -4.30023219165956, -0.919710334819088,
             10, (-20.68336705, -20.90928807), False),
            ('M12', -4.1669564175239, -1.79858111100949,
             0, (-8, -15), False),
            ('M13', -1.53722717690902, -0.490297947096048,
             0, (0, 5), False),
            ('M14', -1.57343944141073, -0.173134798638056,
             0, (4.594868992, -6.624739916), False),
            ('M15', -1.324796060716, 0.0757575757578224,
             0, (-5.906442279, -16.22078727), False),
            ('M16', -1.22947848896098, 0.0757575757578236,
             0, (-4, 5), False),
            ('M17', -1.14461559215735, -0.122389693048941,
             0, (-12, 5), False),
            ('M18', -0.224507926047826, -0.0757575757576959,
             0, (-8, 5), False),
            ('M19', 2.0252705699872, -0.185405283421408,
             0, (24, 5), False),
            ('M20', 3.00213660973538, 0.099999999999982,
             0, (12, 5), False),
            ('M21', 3.40626761153412, 0.0500063082206281,
             0, (8, 5), False),
            ('M22', 0.870076017398872, -0.595009018628306,
             20, (9.093999268, -5.50446885), False),
            ('M23', 2.56040033198172, -1.20180079558148,
             -30, (-23.78460969, 6.803847577), False),
            ('M24', 2.50416841810321, -1.49978304249228,
             -30, (-0.5717967697, -16.99038106), False),
            ('M25', 2.13958583432731, -1.46419958101717,
             -20, (-4.981120078, -5.214253807), False),
            ('M26', 1.82559952784157, -1.66791817055454,
             -10, (-17.95967328, 13.32104108), False),
            ('M27', 1.4508101097852, -2.06316384480225,
             0, (14.91859276, -21.59711995), False),
            ('M28', -2.78735570460633, -0.0883413482244536,
             45, (9, -4), False),
        ),
        (
            ('P01', -3.64300375217493, 0.126577246223068,
             75, (-14.83563916, -16.73032607), False),
            ('P02', -3.20131428348884, 0.510678498475592,
             90, (-17, 24), False),
            ('P03', -2.76165780346684, 0.677140046616237,
             45, (-5.009898809, 29.02268754), True),
            ('P04', -2.29465329121461, 0.886148632030629,
             90, (1.982630964, 15.88378408), True),
            ('P05', -1.78480081770514, 1.03275152980664,
             90, (4.942314663, 37.13258962), True),
            ('P06', -1.24522954760576, 1.21087770524402,
             90, (6.562612444, 36.23944812), True),
            ('P07', -0.641392756153316, 1.37674696406037,
             30, (20.70202219, 37.39383562), True),
            ('P08', 0.13058200585059, 1.26134611565369,
             85, (13.99639999, 10.82131172), False),
            ('P09', 1.15082669386378, 1.46399675649201,
             75, (6.553429722, -14.17930037), False),
            ('P10', 2.10921914080656, 2.24071116170631,
             85, (-6.624739916, 4.594868992), False),
            ('P11', 2.46999663671674, 3.2665727058161,
             45, (4.949747468, 28.99137803), False),
            ('P12', 3.30766114175019, 3.78773573005013,
             75, (17.45601523, -0.5362204616), False),
            ('M01', -1.73584905660386, 0.449251464464028,
             0, (-24, 5), False),
            ('M02', -3.16442954105214, 0.206725988903439,
             0, (-27.5821436, 10.20908196), False),
            ('M03', -2.86773788352797, 0.439002433570288,
             0, (-21.40554159, 15.19219501), False),
            ('M04', -2.82945728578719, 0.541637447019866,
             0, (-24, 5), False),
            ('M05', -2.86725620510639, 0.601004311334756,
             0, (-24, -13), False),
            ('M06', 3.20914657792911, 2.32431831101591,
             0, (-6, 5), False),
            ('M07', 2.85877882009638, 2.64664404616365,
             0, (4, -5), False),
            ('M08', 2.70109539668255, 2.87946681834693,
             0, (-12, 5), False),
            ('M09', 2.56014456117622, 2.99242228364115,
             0, (-12, 5), False),
            ('M10', 2.47803051014652, 3.11111111111133,
             0, (-2, 5), False),
            ('M11', 0.996440213162807, 0.0500000000000034,
             20, (26.58740509, 12.57417554), False),
            ('M12', 2.42852567718707, 0.222531858106208,
             30, (13.28460969, 24.99038106), False),
            ('M13', 3.39308139881216, 1.88780510429914,
             10, (-26.58740509, 12.57417554), False),
            ('M14', 3.99999999999978, 2.58028300799314,
             30, (27.42820323, -8.990381057), False),
            ('M15', 3.85976865136576, 0.246948305813038,
             0, (12, -17), False),
        ),
    )
    by_id = {label['id']: label for label in surface['labels']}
    for key, x, y, angle, offset, mask in layouts[int(reciprocal)]:
        label = by_id[key]
        seed = complex(x, y)
        value = function(seed, reciprocal)
        if label['kind'] == 'phase':
            phase = math.radians(label['family_value'])
            target = abs(value) * cmath.exp(1j * phase)
        else:
            target = label['number'] * value / abs(value)
        z = inverse_near(target, seed, reciprocal)
        label.update(point=[z.real, z.imag, abs(function(z, reciprocal))],
                     angle=angle, offset=list(offset), mask=mask)


def model(reciprocal, step):
    bounds = [-4, 4, 0, 4] if reciprocal else [-4.5, 4.5, -2.5, 2.5]
    xs = grid(bounds[0], bounds[1], step)
    ys = grid(bounds[2], bounds[3], step)
    offsets = (.000025, .0001, .0005, .002, .005, .01, .02, .05, .1)
    xs = sorted(set(xs + [center + side * offset
                          for center in range(-4, 1)
                          for side in (-1, 1) for offset in offsets
                          if bounds[0] <= center + side * offset <= bounds[1]]))
    ys = sorted(set(ys + [side * offset for side in (-1, 1)
                          for offset in offsets
                          if bounds[2] <= side * offset <= bounds[3]]))
    values = [[function(complex(x, y), reciprocal) for x in xs] for y in ys]
    cap = 6
    levels = ([.2, .4, .6, .8, 1, 2, 3, 4, 5, 6] if reciprocal else
              [.001, .01, .1, .2, .4, .6, .8, 1, 2, 3, 4, 5, 6])
    magnitude = [dict(level=r, curves=contours(xs, ys, values, r, reciprocal))
                 for r in levels]
    phases = [dict(degrees=a, curves=contours(xs, ys, values, a,
                                            reciprocal, phase=True))
              for a in range(-150, 181, 30)]
    for phase in phases:
        phase['lifted'] = [line for curve in phase['curves']
                           for line in lift_phase(curve, phase['degrees'],
                                                  cap, reciprocal)]
    heights = [[min(ceiling(x, reciprocal), abs(f))
                for x, f in zip(xs, row)] for row in values]
    cuts = []
    cut_levels = [6] if reciprocal else [2.3, 3.2, 4.3, 6]
    for level in cut_levels:
        curves = contours(xs, ys, values, level, reciprocal)
        for curve in curves:
            if (len(curve) > 3
                    and all(ceiling(x, reciprocal) == level for x, y in curve)):
                cuts.append(dict(height=level, curve=curve))
    return dict(function='reciprocal-gamma' if reciprocal else 'gamma',
                bounds=bounds, cap=cap, step=step, x=xs, y=ys,
                heights=heights, magnitude=magnitude, phase=phases, cuts=cuts,
                poles=[] if reciprocal else [[-k, 0] for k in range(5)],
                zeros=[[-k, 0] for k in range(5)] if reciprocal else [])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--step', type=float, default=.15)
    parser.add_argument('--output', type=Path, default=Path(
        'assets/diagrams/07-04a-gamma-reliefs.json'))
    args = parser.parse_args()
    result = dict(schema=1, evaluation='recurrence and Stirling, N=40',
                  phase='principal argument of the displayed function',
                  surfaces=[scene(model(False, args.step)),
                            scene(model(True, args.step))])
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, separators=(',', ':')) + '\n')


if __name__ == '__main__':
    main()
