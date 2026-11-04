#import "@preview/cetz:0.5.2"

#let diagram-style() = cetz.draw.set-style(
  stroke: 0.5pt,
  content: (
    padding: 0.7,
    wrap: body => box(
      fill: white,
      inset: 0.1mm,
      text(top-edge: "bounds", bottom-edge: "bounds", body),
    ),
  ),
)

#let polar-point(radius, angle) = (
  radius * calc.cos(angle),
  radius * calc.sin(angle),
)

// Intersect parallel hatch lines with a polygon using the even-odd rule.
#let hatch-polygon(points, slope: 1, step: 0.9, horizontal: false) = {
  let points = if horizontal {
    points.map(p => (p.at(1), p.at(0)))
  } else { points }
  let offsets = points.map(p => p.at(0) - slope * p.at(1))
  let low = calc.floor(calc.min(..offsets) / step)
  let high = calc.ceil(calc.max(..offsets) / step)
  for k in range(low, high + 1) {
    let c = k * step
    let intersections = ()
    for i in range(points.len()) {
      let a = points.at(i)
      let b = points.at(calc.rem(i + 1, points.len()))
      let da = a.at(0) - slope * a.at(1) - c
      let db = b.at(0) - slope * b.at(1) - c
      if (da <= 0 and db > 0) or (db <= 0 and da > 0) {
        let t = da / (da - db)
        intersections.push((
          a.at(0) + t * (b.at(0) - a.at(0)),
          a.at(1) + t * (b.at(1) - a.at(1)),
        ))
      }
    }
    intersections = intersections.sorted(key: p => p.at(1))
    assert(calc.rem(intersections.len(), 2) == 0)
    for i in range(0, intersections.len(), step: 2) {
      let pair = (intersections.at(i), intersections.at(i + 1))
      if horizontal {
        pair = pair.map(p => (p.at(1), p.at(0)))
      }
      cetz.draw.line(..pair, stroke: 0.22pt)
    }
  }
}

#let nested-end-domains() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let radius = 28
  let subdivisions = 120
  let side(r, a, bend, t) = polar-point(
    radius * (r + (1 - r) * t),
    a + bend * calc.sin(2 * calc.pi * t),
  )
  let cap(r, left, right, bend) = (
    ..range(subdivisions + 1).map(i => side(
      r,
      left,
      -bend,
      i / subdivisions,
    )),
    ..range(subdivisions + 1).map(i => polar-point(
      radius,
      left + (right - left) * i / subdivisions,
    )),
    ..range(subdivisions + 1).map(i => side(
      r,
      right,
      bend,
      1 - i / subdivisions,
    )),
    ..range(subdivisions + 1).map(i => polar-point(
      radius * r,
      right + (left - right) * i / subdivisions,
    )),
  )
  let levels = (
    (r: 0.60, left: 180deg, right: 3deg, bend: 4deg),
    (r: 0.80, left: 153deg, right: 43deg, bend: 6deg),
  )
  for (i, data) in levels.enumerate() {
    let region = cap(data.r, data.left, data.right, data.bend)
    hatch-polygon(region, slope: if i == 0 { 1 } else { -1 })
    line(..region, close: true)
    for (a, bend) in (
      (data.left, -data.bend),
      (data.right, data.bend),
    ) {
      let start = side(data.r, a, bend, 0)
      let inward = polar-point(-radius * data.r * 0.52, a)
      let sideways = polar-point(radius * 0.16, a + 90deg)
      let tail(t) = (
        start.at(0)
          + inward.at(0) * t
          + sideways.at(0) * calc.sin(2 * calc.pi * t),
        start.at(1)
          + inward.at(1) * t
          + sideways.at(1) * calc.sin(2 * calc.pi * t),
      )
      line(
        ..range(81).map(j => tail(j / 80)),
        stroke: (dash: "dotted"),
      )
    }
  }
  circle((0, 0), radius: radius)
  content((0, 0), $0$)
  content(polar-point(radius * 0.78, 25deg), $Delta^((n))$)
  content(polar-point(radius * 0.90, 90deg), $Delta^((n+1))$)
  content(polar-point(radius * 1.06, 18deg), $Sigma^((n))$, anchor: "west")
  content(polar-point(radius * 1.06, 64deg), $Sigma^((n+1))$, anchor: "south")
  content(
    cetz.vector.add(polar-point(radius * 0.82, 180deg), (-0.71, 0.88)),
    $delta_1^((n))$,
    anchor: "south",
  )
  content(
    cetz.vector.add(polar-point(radius * 0.82, 3deg), (-3.53, -6.53)),
    $delta_2^((n))$,
    anchor: "south",
  )
  content(
    cetz.vector.add(polar-point(radius * 0.78, 153deg), (-10.41, 6.00)),
    $delta_1^((n+1))$,
  )
  content(
    cetz.vector.add(polar-point(radius * 0.78, 43deg), (-10.41, -4.76)),
    $delta_2^((n+1))$,
  )
  // Thin unheaded label leader; the defining semi-interval is unchanged.
  let label-start = (-24.7, 13.1)
  let label-target = side(0.80, 153deg, -6deg, 0.5)
  let label-direction = cetz.vector.norm(cetz.vector.sub(
    label-target,
    label-start,
  ))
  line(
    label-start,
    cetz.vector.sub(label-target, cetz.vector.scale(label-direction, 0.3)),
    stroke: 0.22pt,
  )
  for data in levels {
    for a in (data.left, data.right) {
      circle(polar-point(radius, a), radius: 0.32, fill: white)
    }
  }
})

#let third-kind-end() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let width = 66
  let height = 30
  line((0, 0), (width, 0), (width, height), (0, height), close: true)
  for n in range(1, 6) {
    let x = width / calc.pow(2, n)
    if calc.rem(n, 2) == 1 {
      line((x, height), (x, height * x / width))
    } else {
      line((x, 0), (x, height * (1 - x / width)))
    }
  }
  line((0, 0), (width, height), stroke: (dash: "dashed"))
  line(
    (0, height),
    (width, 0),
    stroke: (dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 0.65),
  )
  let path(t) = {
    let x = width / 2 * calc.pow(2, -t)
    (x, height * (0.5 - 0.5 * (1 - x / width) * calc.cos(calc.pi * t)))
  }
  line(..range(301).map(i => path(5 * i / 300)), stroke: (dash: "dashed"))
  line(
    ..range(21).map(i => path(3.04 + 0.14 * i / 20)),
    stroke: (dash: "dashed"),
    mark: (
      end: "stealth",
      fill: black,
      length: 0.8mm,
      width: 0.5mm,
      inset: 0.2mm,
    ),
  )
  content((0, 0), $A$, anchor: "east")
  content((0, height), $B$, anchor: "east")
  content(cetz.vector.add(path(0.65), (0.88, 1.76)), $gamma$, anchor: "west")
  content(
    cetz.vector.add((width * 0.045, height * 0.80), (1.59, 0.35)),
    $gamma$,
    anchor: "west",
  )
})

#let cubic-point(a, b, c, d, t) = {
  let u = 1 - t
  (
    u * u * u * a.at(0)
      + 3 * u * u * t * b.at(0)
      + 3 * u * t * t * c.at(0)
      + t * t * t * d.at(0),
    u * u * u * a.at(1)
      + 3 * u * u * t * b.at(1)
      + 3 * u * t * t * c.at(1)
      + t * t * t * d.at(1),
  )
}

#let second-kind-end() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let height = 30
  let width = 36
  let ratio = 0.38
  let a = (0, 0)
  let b = (0, height)
  let c = (0, height * 0.80)
  let valley = width * (1 + ratio) / 2
  let comb = (
    a,
    (width * ratio * ratio, height),
    (width * (ratio * ratio + ratio) / 2, 0),
    (width * ratio, height),
    (valley, 0),
  )
  let levels = (
    (cut: 0.90, reach: 0.52, depth: 0.78, left: 0.80, bulb: 0.18),
    (cut: 0.84, reach: 0.26, depth: 0.51, left: 0.48, bulb: 0.11),
  )
  let cuts = ()
  for (i, data) in levels.enumerate() {
    let cut = (
      width * data.cut,
      height * (width * data.cut - valley) / (width - valley),
    )
    cuts.push(cut)
    let left-end = (0, height * data.reach)
    let crosscut = range(181).map(j => cubic-point(
      left-end,
      (-width * data.left, -height * data.depth),
      (width * 1.02, -height * data.depth),
      cut,
      j / 180,
    ))
    let r = height * data.bulb
    let lobe = range(81).map(j => (
      r * calc.cos(270deg - 180deg * j / 80),
      c.at(1) + r * calc.sin(270deg - 180deg * j / 80),
    ))
    // The lower domains lead to the second-kind end with impression AB.
    let boundary = (b, ..comb, cut, ..crosscut.rev())
    hatch-polygon(boundary, slope: if i == 0 { 1 } else { -1 })
    // A separate chain of half-discs represents the first-kind end at C.
    let cap = ((0, c.at(1) + r), ..lobe)
    hatch-polygon(cap, slope: if i == 0 { 1 } else { -1 })
    line(..lobe)
    line(
      ..crosscut,
      stroke: (dash: if i == 0 { "dashed" } else { "solid" }),
      mark: (start: "stealth", end: "stealth", fill: black, scale: 0.7),
    )
  }
  line(b, (-18, height), (-18, -20), (width, -20), (width, height))
  line(..comb, (width, height))
  line(a, b)
  content(cetz.vector.add(a, (1.06, -1.94)), $A$, anchor: "east")
  content(b, $B$, anchor: "south")
  content(c, $C$, anchor: "west")
  content(
    cetz.vector.add((width * 0.20, -height * 0.38), (0.00, -4.23)),
    $g^((n))$,
  )
  content(
    cetz.vector.add((width * 0.20, -height * 0.19), (0.18, 0.53)),
    $g^((n+1))$,
  )
  // The outer-domain name is connected to its hatch band by an unheaded leader.
  line((width * 0.20, -13.0), (width * 0.20, -10.3), stroke: 0.22pt)
  for p in (a, c) { circle(p, radius: 0.35, fill: white) }
})

#let marked-curve(points, positions, dashed: false) = {
  let start = 0
  for fraction in positions {
    let end = int(calc.round(fraction * (points.len() - 1)))
    cetz.draw.line(
      ..points.slice(start, end + 1),
      stroke: (dash: if dashed { "dashed" } else { "solid" }),
      mark: (end: "stealth", fill: black, scale: 0.65),
    )
    start = end
  }
  if start < points.len() - 1 {
    cetz.draw.line(..points.slice(start), stroke: (
      dash: if dashed { "dashed" } else { "solid" },
    ))
  }
}

#let spiral-boundary() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let scale = 11
  // Exact defining spiral from the author's example.
  let radius(theta) = 2 + 2 / calc.pi * calc.atan(theta) / 1rad
  // Schematic radial display coordinates; the boundary circles stay fixed.
  let radii = (
    1,
    radius(-4 * calc.pi),
    radius(-2 * calc.pi),
    radius(0),
    radius(2 * calc.pi),
    radius(4 * calc.pi),
    3,
  )
  let displayed = (1, 1.15, 1.50, 2, 2.50, 2.85, 3)
  assert(radii.windows(2).all(pair => pair.first() < pair.last()))
  assert(displayed.windows(2).all(pair => pair.first() < pair.last()))
  let display-radius(r) = {
    let result = displayed.last()
    for k in range(radii.len() - 1) {
      if radii.at(k) <= r and r <= radii.at(k + 1) {
        result = (
          displayed.at(k)
            + (r - radii.at(k))
              / (radii.at(k + 1) - radii.at(k))
              * (displayed.at(k + 1) - displayed.at(k))
        )
      }
    }
    scale * result
  }
  let project(r, theta) = polar-point(display-radius(r), theta * 1rad)
  let spiral(theta) = project(radius(theta), theta)
  // The middle radial section joins radius(0) to radius(2*pi).
  // For 0<theta<2*pi, g2 is the complete lower tail 1<r<radius(theta),
  // and g1 is the complete upper tail radius(theta)<r<3, minus the spiral.
  // The hatching shows representative bands, not the whole components.
  let start = 0
  let stop = start + 2 * calc.pi
  let count = 480
  let cross-radius(theta, side) = {
    let t = (theta - start) / (stop - start)
    let neighbour = radius(theta + side * 2 * calc.pi)
    (radius(theta) + 0.76 * (neighbour - radius(theta)) * calc.sin(calc.pi * t))
  }
  let cross-point(theta, side) = project(cross-radius(theta, side), theta)
  let boundary = range(count + 1).map(i => spiral(
    start + (stop - start) * i / count,
  ))
  let crosscuts = ()
  for side in (-1, 1) {
    let crosscut = range(count + 1).map(i => cross-point(
      start + (stop - start) * i / count,
      side,
    ))
    crosscuts.push(crosscut)
    let region = (..boundary, ..crosscut.rev())
    if side == -1 {
      hatch-polygon(region, slope: -1)
    } else {
      hatch-polygon(region, slope: 0, horizontal: true)
    }
  }
  // The finite visible turns represent the two asymptotic spiral tails.
  line(
    ..range(1441).map(i => spiral(
      -2 * calc.pi + 6 * calc.pi * i / 1440,
    )),
  )
  circle((0, 0), radius: scale)
  circle((0, 0), radius: scale * 3)
  marked-curve(crosscuts.at(0).rev(), (0.064, 0.395), dashed: true)
  marked-curve(crosscuts.at(1), (0.04, 0.75))
  // The outer upward indicator belongs to the outer visible spiral turn.
  line(..range(21).map(i => spiral(2 * calc.pi + 0.22 + 0.18 * i / 20)), mark: (
    end: "stealth",
    fill: black,
    scale: 0.65,
  ))
  line((0, 0), (scale * 3, 0), stroke: (dash: "dashed"))
  let cuts = (-2 * calc.pi, 0, 2 * calc.pi, 4 * calc.pi).map(
    t => display-radius(radius(t)),
  )
  for pair in cuts.windows(2) {
    line((pair.first(), 0), (pair.last(), 0), mark: (
      start: "stealth",
      end: "stealth",
      fill: black,
      scale: 0.55,
    ))
  }
  let arcs = (
    (from: 4.0, to: 5.0, label: $Gamma'$, shift: (0.18, 0.53)),
    (from: -4.2, to: -3.5, label: $Gamma''$, shift: (1.23, -0.53)),
  )
  for data in arcs {
    line(
      ..range(101).map(i => spiral(
        data.from + (data.to - data.from) * i / 100,
      )),
      stroke: 1.2pt,
    )
    for theta in (data.from, data.to) {
      let p = spiral(theta)
      let before = spiral(theta - 0.001)
      let after = spiral(theta + 0.001)
      let dx = after.at(0) - before.at(0)
      let dy = after.at(1) - before.at(1)
      let norm = calc.sqrt(dx * dx + dy * dy)
      let normal = (-dy / norm * 0.55, dx / norm * 0.55)
      line(
        (p.at(0) - normal.at(0), p.at(1) - normal.at(1)),
        (p.at(0) + normal.at(0), p.at(1) + normal.at(1)),
      )
    }
    let theta = (data.from + data.to) / 2
    let p = polar-point(display-radius(radius(theta)) - 1.7, theta * 1rad)
    content(cetz.vector.add(p, data.shift), data.label)
  }
  circle((0, 0), radius: 0.33, fill: white)
  let g-angle = 1.9
  content(
    project((radius(g-angle) + cross-radius(g-angle, -1)) / 2, g-angle),
    $G$,
  )
  for (side, theta, label) in ((1, 4.1, $g_1$), (-1, 3.8, $g_2$)) {
    content(
      cetz.vector.add(
        project((radius(theta) + cross-radius(theta, side)) / 2, theta),
        if side == 1 { (1.94, 2.12) } else { (0, 0) },
      ),
      label,
    )
  }
})
