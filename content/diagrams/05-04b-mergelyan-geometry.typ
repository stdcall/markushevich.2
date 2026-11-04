#import "@preview/cetz:0.5.2"
#let vadd = cetz.vector.add
#let vsub = cetz.vector.sub
#let vmul = cetz.vector.scale

#let cubic(a, b, c, d, t) = {
  let u = 1 - t
  range(2).map(j => (
    u * u * u * a.at(j)
      + 3 * u * u * t * b.at(j)
      + 3 * u * t * t * c.at(j)
      + t * t * t * d.at(j)
  ))
}

#let mergelyan-kernel-geometry() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  set-style(
    stroke: 0.55pt,
    content: (
      padding: 0.85,
      wrap: body => box(
        fill: white,
        inset: 0.25mm,
        text(top-edge: "bounds", bottom-edge: "bounds", body),
      ),
    ),
  )
  let delta-size = 7
  let radius = 4 * delta-size
  let polar(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let first-point = polar(2 * delta-size, 68deg)
  let second-point = polar(3 * delta-size, -25deg)
  let control-first = (radius * 0.82, radius * 0.62)
  let control-second = (radius * 0.86, radius * 0.10)
  let central(t) = cubic(
    first-point,
    control-first,
    control-second,
    second-point,
    t,
  )
  let tangent(t) = {
    let u = 1 - t
    range(2).map(j => (
      3 * u * u * (control-first.at(j) - first-point.at(j))
        + 6 * u * t * (control-second.at(j) - control-first.at(j))
        + 3 * t * t * (second-point.at(j) - control-second.at(j))
    ))
  }
  let unit = cetz.vector.norm
  let normal(t) = {
    let v = unit(tangent(t))
    (-v.at(1), v.at(0))
  }
  let steps = 120
  let offset(width, sign) = range(steps + 1).map(i => {
    let t = i / steps
    vadd(central(t), vmul(normal(t), sign * width))
  })
  let cap(center, direction, width, start) = range(41).map(i => {
    let a = start - 180deg * i / 40
    vadd(center, vmul(
      (
        calc.cos(a) * direction.at(0) - calc.sin(a) * direction.at(1),
        calc.sin(a) * direction.at(0) + calc.cos(a) * direction.at(1),
      ),
      width,
    ))
  })
  let tube-width = 8.3
  let curve-width = 3.1
  let first-normal = normal(0)
  let last-normal = normal(1)
  let end-direction = unit(tangent(1))
  let outside = vadd(second-point, vmul(end-direction, radius * 1.05))
  let channel = (
    ..offset(tube-width, 1),
    vadd(outside, vmul(last-normal, tube-width)),
    vsub(outside, vmul(last-normal, tube-width)),
    ..offset(tube-width, -1).rev(),
    ..cap(first-point, first-normal, tube-width, 180deg),
  )
  let enclosing = (
    ..offset(curve-width, 1),
    ..cap(second-point, last-normal, curve-width, 0deg),
    ..offset(curve-width, -1).rev(),
    ..cap(first-point, first-normal, curve-width, 180deg),
  )

  // Three channels continue through the displayed circle. The ambient
  // compact set may be completed outside the displayed neighbourhood.
  let upper-controls = (
    (-radius * 0.90, radius * 1.12),
    (-radius * 0.04, radius * 0.69),
    (-radius * 0.24, radius * 0.24),
    (-radius * 1.38, -radius * 0.01),
  )
  let lower-controls = (
    (-radius * 0.95, -radius * 1.08),
    (-radius * 0.30, -radius * 0.08),
    (radius * 0.12, -radius * 0.45),
    (radius * 0.02, -radius * 1.40),
  )
  let upper = range(steps + 1).map(i => cubic(
    ..upper-controls,
    i / steps,
  ))
  let lower = range(steps + 1).map(i => cubic(
    ..lower-controls,
    i / steps,
  ))

  // Conditional parallel fill is clipped to the disk before the three
  // channel masks are subtracted; no extra contour or marker is implied.
  for k in range(-44, 45) {
    let distance = k * 0.95
    if calc.abs(distance) < radius {
      let chord = calc.sqrt(radius * radius - distance * distance)
      let n = (1 / calc.sqrt(2), -1 / calc.sqrt(2))
      let v = (1 / calc.sqrt(2), 1 / calc.sqrt(2))
      line(
        vsub(vmul(n, distance), vmul(v, chord)),
        vadd(vmul(n, distance), vmul(v, chord)),
        stroke: 0.22pt,
      )
    }
  }
  line(..channel, close: true, fill: white, stroke: none)
  line(
    ..upper,
    (-radius * 1.6, -radius * 0.02),
    (-radius * 1.6, radius * 1.4),
    close: true,
    fill: white,
    stroke: none,
  )
  line(
    ..lower,
    (radius * 0.02, -radius * 1.6),
    (-radius * 1.4, -radius * 1.6),
    close: true,
    fill: white,
    stroke: none,
  )

  line(..upper)
  line(..lower)
  line(..offset(tube-width, 1), vadd(outside, vmul(last-normal, tube-width)))
  line(
    vsub(outside, vmul(last-normal, tube-width)),
    ..offset(tube-width, -1).rev(),
    ..cap(first-point, first-normal, tube-width, 180deg),
  )
  circle((0, 0), radius: radius)
  line(..enclosing, close: true)
  line(..range(steps + 1).map(i => central(i / steps)))

  line((0, 0), first-point, stroke: (dash: "dashed"))
  line((0, 0), second-point, stroke: (dash: "dashed"))
  line(
    (-radius, 0),
    (0, 0),
    stroke: (dash: "dashed"),
    mark: (
      start: "stealth",
      end: "stealth",
      fill: black,
      length: 2.0mm,
      width: 1.2mm,
      inset: 0.45mm,
    ),
  )

  content((-radius * 1.05, radius * 0.79), $G$)
  content((-radius * 0.58, -radius * 1.10), $G$)
  content((radius * 1.04, -radius * 0.68), $G$)
  content((-radius * 0.40, -radius * 0.28), $E$)
  content(cetz.vector.add((0, 0), (-0.18, -0.18)), $zeta_0$, anchor: "north")
  content(
    vadd(central(0.11), vmul(normal(0.11), curve-width * 0.50)),
    $z_1$,
    padding: 0,
    wrap: body => body,
  )
  content(
    vadd(second-point, vmul(end-direction, curve-width + 0.8)),
    $z_2$,
    anchor: "north",
  )
  content(
    vadd(central(0.23), vmul(normal(0.23), curve-width)),
    $gamma$,
    anchor: "south",
  )
  content(vsub(central(0.39), vmul(normal(0.39), tube-width * 0.72)), $g$)
  content(central(0.62), $l$, anchor: "west")
  let domain-label = cetz.vector.add(
    vadd(central(0.78), vmul(normal(0.78), curve-width * 0.45)),
    (3.35, -1.06),
  )
  content(domain-label, $d$)
  // The unheaded leader identifies the interior d of the closed curve gamma.
  line(
    cetz.vector.add(domain-label, (-1.6, 0)),
    vadd(central(0.78), vmul(normal(0.78), curve-width * 0.53)),
    stroke: 0.22pt,
  )
  content((-radius * 0.50, 0), $4 delta$, anchor: "south")
  for p in ((0, 0), first-point, second-point) {
    circle(p, radius: 0.53, fill: white, stroke: 0.5pt)
  }
})
