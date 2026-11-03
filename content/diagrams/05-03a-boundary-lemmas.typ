#import "@preview/cetz:0.5.2"

#let diagram-style() = cetz.draw.set-style(
  stroke: 0.5pt,
  content: (
    padding: 0.8,
    wrap: text.with(top-edge: "bounds", bottom-edge: "bounds"),
  ),
)

#let sum-point(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
#let times-point(a, s) = (a.at(0) * s, a.at(1) * s)
#let polar-point(r, a) = (r * calc.cos(a), r * calc.sin(a))
#let turn-point(p, a) = (
  p.at(0) * calc.cos(a) - p.at(1) * calc.sin(a),
  p.at(0) * calc.sin(a) + p.at(1) * calc.cos(a),
)
#let orbit-size = 6
#let filled-heads = (
  start: "stealth",
  end: "stealth",
  fill: black,
  scale: 0.65,
)
#let filled-end = (end: "stealth", fill: black, scale: 0.65)

#let interval-roots(f, steps: 500) = {
  let result = ()
  for j in range(steps) {
    let a = j / steps
    let b = (j + 1) / steps
    if f(a) * f(b) < 0 {
      for _ in range(40) {
        let c = (a + b) / 2
        if f(a) * f(c) <= 0 { b = c } else { a = c }
      }
      result.push((a + b) / 2)
    }
  }
  result
}

#let polygon-hatching(points, angle: 0deg, step: 0.9) = {
  let p = points.map(it => turn-point(it, -angle))
  let low = calc.floor(calc.min(..p.map(it => it.at(1))) / step)
  let high = calc.ceil(calc.max(..p.map(it => it.at(1))) / step)
  for k in range(low, high + 1) {
    let y = k * step
    let cuts = ()
    for j in range(p.len()) {
      let a = p.at(j)
      let b = p.at(calc.rem(j + 1, p.len()))
      if (
        (a.at(1) <= y and y < b.at(1))
          or (
            b.at(1) <= y and y < a.at(1)
          )
      ) {
        cuts.push(
          a.at(0) + (y - a.at(1)) * (b.at(0) - a.at(0)) / (b.at(1) - a.at(1)),
        )
      }
    }
    cuts = cuts.sorted()
    assert(calc.rem(cuts.len(), 2) == 0)
    for j in range(0, cuts.len(), step: 2) {
      cetz.draw.line(
        turn-point((cuts.at(j), y), angle),
        turn-point((cuts.at(j + 1), y), angle),
        stroke: 0.22pt,
      )
    }
  }
}

#let annular-crossing-arcs() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let outer = 29
  let inner = outer * 0.66
  let angle-a = 80deg
  let angle-b = angle-a - 180deg / orbit-size
  let circle-point(a, r: outer) = polar-point(r, a)
  let curve-angle(t) = 95deg - 60deg * t - 18deg * calc.sin(720deg * t)
  let curve-radius(t) = (
    outer * (0.91 - 0.24 * calc.pow(calc.sin(180deg * t), 2) + 0.03 * t)
  )
  let curve(t) = polar-point(curve-radius(t), curve-angle(t))
  let crossings-a = interval-roots(t => (curve-angle(t) - angle-a) / 1deg)
  let start = crossings-a.last()
  let crossings-b = interval-roots(t => (curve-angle(t) - angle-b) / 1deg)
  let stop = crossings-b.find(t => t > start)
  assert(stop != none and start < stop)
  assert(
    range(501).all(j => (
      inner < curve-radius(j / 500) and curve-radius(j / 500) < outer
    )),
  )
  assert(
    range(101).all(j => {
      let a = curve-angle(start + (stop - start) * j / 100)
      angle-b - 0.001deg <= a and a <= angle-a + 0.001deg
    }),
  )
  circle((0, 0), radius: outer)
  circle((0, 0), radius: inner)
  line(circle-point(angle-a), circle-point(angle-a + 180deg))
  line(circle-point(angle-b), circle-point(angle-b + 180deg))
  line(..range(301).map(j => curve(j / 300)), stroke: 0.85pt)
  line(
    ..range(101).map(j => curve(start + (stop - start) * j / 100)),
    stroke: 0.85pt,
    mark: filled-heads,
  )
  for (a, label, side) in (
    (angle-a, $A$, "south"),
    (angle-b, $B$, "south-west"),
    (angle-b + 180deg, $C$, "north"),
    (angle-a + 180deg, $D$, "north"),
  ) { content(circle-point(a), label, anchor: side) }
  for (a, label, side) in (
    (angle-a, $A_1$, "north-east"),
    (angle-b, $B_1$, "north"),
    (angle-b + 180deg, $C_1$, "south-east"),
    (angle-a + 180deg, $D_1$, "south-west"),
  ) {
    let p = circle-point(a, r: inner)
    circle(p, radius: 0.4, fill: white)
    content(p, label, anchor: side)
  }
  for (a, label, side) in ((90deg, $a$, "south"), (38deg, $b$, "west")) {
    let p = circle-point(a)
    circle(p, radius: 0.4, fill: white)
    content(p, label, anchor: side)
  }
  for (t, label, side) in ((0, $a'_n$, "east"), (1, $b'_n$, "north-west")) {
    circle(curve(t), radius: 0.4, fill: white)
    content(
      if t == 1 { sum-point(curve(t), (5, -1)) } else { curve(t) },
      label,
      anchor: side,
    )
  }
  content((0, 0), $O$, anchor: "west")
  content(circle-point(150deg, r: (inner + outer) / 2), $g'$)
  content(circle-point(0deg, r: (inner + outer) / 2), $d'$)
  content(circle-point(68deg), $sigma'$, anchor: "south")
  content(curve((start + stop) / 2), $sigma_n$, anchor: "south")
  content(sum-point(curve(0.98), (1, -7)), $sigma'_n$)
  let radius-angle = 155deg
  let radial = circle-point(radius-angle, r: inner)
  line((0, 0), times-point(radial, 0.42), mark: (
    start: "stealth",
    fill: black,
    scale: 0.65,
  ))
  line(times-point(radial, 0.61), radial, mark: filled-end)
  content(times-point(radial, 0.515), $r$)
  cetz.angle.angle(
    (0, 0),
    circle-point(angle-b),
    circle-point(angle-a),
    radius: inner * 0.57,
    name: "annular-angle",
    label: none,
    mark: filled-heads,
  )
  content("annular-angle.start", $pi/m$, anchor: "north-west")
})

#let reflected-arc-rotation() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let radius = 35
  let half-angle = 180deg / orbit-size
  let end-point = polar-point(radius, half-angle)
  line((0, 0), end-point)
  line((0, 0), (end-point.at(0), -end-point.at(1)))
  arc(
    (0, 0),
    start: -half-angle,
    stop: half-angle,
    radius: radius,
    anchor: "origin",
  )
  line((0, 0), (radius + 7, 0), mark: filled-end)
  let arc-point(t) = {
    let a = half-angle * t
    let r = radius * (0.79 - 0.09 * calc.pow(calc.sin(180deg * t), 2))
    polar-point(r, a)
  }
  let upper = range(101).map(j => arc-point(j / 100))
  let lower = upper.map(p => (p.at(0), -p.at(1)))
  line(..upper, stroke: 0.8pt, mark: filled-heads)
  line(..lower, stroke: 0.8pt, mark: filled-heads)
  content((0, 0), $O$, anchor: "east")
  content((radius + 7, 0), $zeta$, anchor: "west")
  content(arc-point(0.55), $s_k$, anchor: "south-west")
  let bottom-label = arc-point(0.55)
  content(
    (bottom-label.at(0), -bottom-label.at(1)),
    $s_k^*$,
    anchor: "north-west",
  )
  cetz.angle.angle(
    (0, 0),
    (end-point.at(0), -end-point.at(1)),
    end-point,
    radius: 8.5,
    name: "sector-angle",
    label: none,
    mark: filled-heads,
  )
  content("sector-angle.start", $(2pi)/m$, anchor: "north-east")
})

#let cap-data = {
  let radius = 35
  let center = (0, -18)
  let height = radius + center.at(1)
  let left = 18
  let right = 18
  let notch-left = 4
  let notch-right = 12
  let upper-left(t) = (-left * (1 - t), height * (1 - calc.pow(1 - t, 0.72)))
  let upper-right(t) = (
    right * t,
    height * calc.pow(1 - calc.pow(t, 0.72), 0.75),
  )
  let notch(t) = (
    notch-left + (notch-right - notch-left) * t,
    7 * calc.sin(180deg * t),
  )
  let left-points = range(101).map(j => upper-left(j / 100))
  let right-points = range(1, 101).map(j => upper-right(j / 100))
  let notch-points = range(101).map(j => notch(1 - j / 100))
  let polygon = left-points + right-points + notch-points
  assert(polygon.all(p => {
    let q = sum-point(p, times-point(center, -1))
    calc.pow(q.at(0), 2) + calc.pow(q.at(1), 2) <= calc.pow(radius, 2) + 0.001
  }))
  (
    radius: radius,
    center: center,
    top: (0, height),
    left-points: left-points,
    right-points: right-points,
    notch-points: notch-points,
    polygon: polygon,
    foot-left: (-left, 0),
    foot-right: (right, 0),
    notch-left: (notch-left, 0),
    notch-right: (notch-right, 0),
    base: (-8, -12),
    test: (16, 0),
  )
}

#let jordan-cap() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let d = cap-data
  let original(p) = turn-point(sum-point(p, times-point(d.center, -1)), -50deg)
  let top = original(d.top)
  let center = (0, 0)
  let chord-height = -d.center.at(1)
  let half-chord = calc.sqrt(calc.pow(d.radius, 2) - calc.pow(chord-height, 2))
  circle(center, radius: d.radius)
  polygon-hatching(d.polygon.map(original), step: 0.75)
  line(
    original((-half-chord, 0)),
    original((half-chord, 0)),
    stroke: 0.8pt,
    name: "chord",
  )
  line(center, top, stroke: (dash: "dashed"))
  hobby(
    original(d.base),
    original((-20, -18)),
    original((-23, -4)),
    original(d.foot-left),
    stroke: 0.65pt,
  )
  line(..d.left-points.map(original), stroke: 0.8pt)
  line(..d.right-points.map(original), stroke: 0.8pt)
  hobby(
    original(d.foot-right),
    original((19, -8)),
    original((11, -10)),
    original(d.notch-right),
    stroke: 0.8pt,
  )
  line(..d.notch-points.map(original), stroke: 0.8pt)
  hobby(
    original(d.notch-left),
    original((2, -10)),
    original((-8, -18)),
    original(d.base),
    stroke: 0.65pt,
  )
  content(center, $O$, anchor: "north-east")
  content(top, $zeta$, anchor: "south-west")
  content(original((-7, 9)), $gamma_1$, anchor: "south-east")
  content(original((15, 8)), $gamma_2$, anchor: "west")
  content(original((-4, 5)), $g_0$)
  content(original(d.test), $ast$, padding: 0)
  content(original(d.test), $z_0$, anchor: "east")
  content("chord.end", $delta_0$, anchor: "north-west")
})

#let reflected-jordan-cap() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let d = cap-data
  let reflected(p) = (p.at(0), -p.at(1))
  polygon-hatching(d.polygon, angle: 45deg, step: 0.9)
  line(..d.left-points, stroke: 0.8pt)
  line(..d.right-points, stroke: 0.8pt)
  line(..d.notch-points, stroke: 0.8pt)
  for points in (d.left-points, d.right-points, d.notch-points) {
    line(..points.map(reflected), stroke: (dash: "dashed"))
  }
  line((-d.radius * 0.65, 0), (d.radius * 0.78, 0), mark: filled-end)
  line((0, -d.top.at(1) - 3), (0, d.top.at(1) + 6), mark: filled-end)
  content((d.radius * 0.78, 0), $x$, anchor: "north")
  content((0, d.top.at(1) + 6), $y$, anchor: "east")
  content(d.top, $zeta'$, anchor: "south-west")
  content(reflected(d.top), $overline(zeta')$, anchor: "north-west")
  content((-9, 7), $gamma'_1$, anchor: "south-east")
  content((12, 10), $gamma'_2$, anchor: "south-west")
  content((4, 8), $g'_0$)
  content((4, -8), $g_0^*$)
  circle(d.test, radius: 0.38, fill: white)
  content(d.test, $z'_0$, anchor: "north")
})
