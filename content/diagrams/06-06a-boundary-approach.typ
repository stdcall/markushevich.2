#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, polar-point, sum-point, times-point,
)

#let disk-to-half-plane() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let radius = 21
  let vertex-angle = 45deg
  let vertex = polar-point(radius, vertex-angle)
  let endpoints = (-105deg, 105deg).map(
    angle => polar-point(radius, vertex-angle + angle),
  )
  let relative-point = (0.45, 0.20)
  let disk-point(q) = (
    radius
      * (q.at(0) * calc.cos(vertex-angle) - q.at(1) * calc.sin(vertex-angle)),
    radius
      * (q.at(0) * calc.sin(vertex-angle) + q.at(1) * calc.cos(vertex-angle)),
  )
  // T(z)=i(1-z/a)/(1+z/a), a=R exp(i theta).
  let transform(p) = {
    let q = (
      (p.at(0) * calc.cos(vertex-angle) + p.at(1) * calc.sin(vertex-angle))
        / radius,
      (-p.at(0) * calc.sin(vertex-angle) + p.at(1) * calc.cos(vertex-angle))
        / radius,
    )
    let denominator = calc.pow(1 + q.at(0), 2) + calc.pow(q.at(1), 2)
    assert(denominator > 0)
    (
      2 * q.at(1) / denominator,
      (1 - calc.pow(q.at(0), 2) - calc.pow(q.at(1), 2)) / denominator,
    )
  }
  let half-plane-origin = (57, -radius)
  let image-scale = 18
  let image-point(p) = sum-point(
    half-plane-origin,
    times-point(transform(p), image-scale),
  )
  let midpoint(p, q) = times-point(sum-point(p, q), 0.5)
  let z = disk-point(relative-point)
  let approach = sum-point(z, times-point(
    sum-point(vertex, times-point(z, -1)),
    0.3,
  ))
  assert(transform(z).at(0) > 0 and transform(z).at(1) > 0)
  assert(approach.at(0) > z.at(0) and approach.at(1) > z.at(1))
  assert(transform(approach).at(0) < transform(z).at(0))
  assert(transform(approach).at(1) < transform(z).at(1))
  assert(calc.abs(transform(vertex).at(0)) < 1e-8)
  assert(calc.abs(transform(vertex).at(1)) < 1e-8)
  assert(calc.abs(transform((0, 0)).at(1) - 1) < 1e-8)

  circle((0, 0), radius: radius)
  for endpoint in endpoints {
    line(endpoint, vertex)
    assert(calc.abs(transform(endpoint).at(1)) < 1e-8)
    // Three exact images determine the image circle of each source chord.
    arc-through(
      image-point(vertex),
      image-point(midpoint(vertex, endpoint)),
      image-point(endpoint),
    )
  }
  line(times-point(vertex, -1), vertex)
  line(z, approach, mark: filled-end)
  let bound = image-scale * calc.tan(52.5deg)
  line(
    sum-point(half-plane-origin, (-1.12 * bound, 0)),
    sum-point(half-plane-origin, (1.24 * bound, 0)),
    mark: filled-end,
  )
  line(
    half-plane-origin,
    sum-point(half-plane-origin, (0, 29)),
    mark: filled-end,
  )
  arc-through(
    image-point(z),
    image-point(midpoint(z, approach)),
    image-point(approach),
    mark: filled-end,
  )
  for point in ((0, 0), z, image-point(z)) {
    circle(point, radius: 0.42, fill: white)
  }
  content((0, radius + 1), $Gamma_R$, anchor: "south")
  content(sum-point(vertex, (0.7, 0.6)), $R e^(i theta_0)$, anchor: "west")
  content((-8, 3), $Delta$, anchor: "center")
  content((1, -1), $0$, anchor: "north-west")
  content(sum-point(z, (0, -0.8)), $z$, anchor: "north")
  content((0, -radius - 6), [а)], anchor: "north")
  content(
    sum-point(half-plane-origin, (12, 22)),
    $tilde(Delta)$,
    anchor: "center",
  )
  content(sum-point(image-point(z), (0.7, 0.5)), $z$, anchor: "south-west")
  content(sum-point(half-plane-origin, (-0.5, -0.7)), $0$, anchor: "north-east")
  content(sum-point(half-plane-origin, (0, -6)), [б)], anchor: "north")
})

#let angular-square() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let height-unit = 18
  let center = (0.30 * height-unit, 0.85 * height-unit)
  let half-side = calc.abs(center.at(0))
  let c = sum-point(center, (-half-side, half-side))
  let d = sum-point(center, (half-side, half-side))
  let e = sum-point(center, (half-side, -half-side))
  let f = sum-point(center, (-half-side, -half-side))
  assert(0 < center.at(0) and center.at(0) < center.at(1))
  assert(center.at(1) < height-unit)
  assert(c.at(0) == 0 and f.at(0) == 0)
  assert(0 < f.at(1) and c.at(1) < 2 * height-unit)
  line((-2.15 * height-unit, 0), (2.25 * height-unit, 0), mark: filled-end)
  line((0, -0.3 * height-unit), (0, 2.32 * height-unit), mark: filled-end)
  for side in (-1, 1) {
    line((0, 0), (side * 2.12 * height-unit, 2.12 * height-unit))
    for angle in (22.5deg, 11.25deg) {
      line(
        (0, 0),
        (side * 2.14 * height-unit, 2.14 * height-unit * calc.tan(angle)),
      )
    }
  }
  line((-height-unit, height-unit), (height-unit, height-unit))
  line((-2 * height-unit, 2 * height-unit), (2 * height-unit, 2 * height-unit))
  line(c, d, e, f, close: true)
  circle(center, radius: 0.42, fill: white)
  for level in (0, 1) {
    cetz.decorations.flat-brace(
      (-0.8, level * height-unit),
      (-0.8, (level + 1) * height-unit),
      amplitude: 0.8,
      name: "height-" + str(level),
    )
    content("height-" + str(level) + ".content", $delta$, anchor: "east")
  }
  content((1.1, 2 * height-unit + 0.5), $S$, anchor: "south-west")
  content(sum-point(c, (0.8, 0.5)), $C$, anchor: "south-west")
  content(sum-point(d, (0.5, 0.5)), $D$, anchor: "south-west")
  content((-height-unit - 0.7, height-unit), $P$, anchor: "north-east")
  content((height-unit + 0.7, height-unit), $Q$, anchor: "north-west")
  content(sum-point(center, (0.7, 0)), $z_0$, anchor: "west")
  content((center.at(0) * 0.45, f.at(1) + 2), $T_(z_0)$, anchor: "south")
  content(sum-point(f, (0.5, -0.5)), $F$, anchor: "north-west")
  content(sum-point(e, (0.5, -0.5)), $E$, anchor: "north-west")
  for (angle, left-label, right-label) in (
    (22.5deg, $P'$, $Q'$),
    (11.25deg, $P''$, $Q''$),
  ) {
    let height = 2.10 * height-unit * calc.tan(angle)
    content(
      (-2.10 * height-unit, height - 0.8),
      left-label,
      anchor: "north-west",
    )
    content(
      (2.10 * height-unit, height - 0.8),
      right-label,
      anchor: "north-east",
    )
  }
  content((-2.12 * height-unit, -0.7), $x'$, anchor: "north-west")
  content((-0.8, -0.7), $O$, anchor: "north-east")
  content((2.22 * height-unit, -0.7), $x$, anchor: "north-east")
})
