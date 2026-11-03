#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, interval-roots, polar-point, sum-point,
  times-point, turn-point,
)

#let inaccessible-comb() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let side = 43
  let vertical(p) = times-point(p, side)
  line((0, 0), (side, 0), (side, side), (0, side))
  line((-3, 0), (side + 8, 0), mark: filled-end)
  line((0, -4), (0, side + 5), mark: filled-end)
  for n in range(1, 4) {
    line(
      vertical((1 / (2 * n), 0)),
      vertical((1 / (2 * n), 3 / 4)),
      stroke: 0.7pt,
    )
  }
  for n in range(1, 3) {
    line(
      vertical((1 / (2 * n + 1), 1 / 4)),
      vertical((1 / (2 * n + 1), 1)),
      stroke: 0.7pt,
    )
  }
  for y in (1 / 4, 3 / 4) {
    line(vertical((0, y)), vertical((1 / 2, y)), stroke: (
      dash: "dashed",
      thickness: 0.35pt,
    ))
  }
  let path(t) = {
    let x = 0.65 - (0.65 - 0.178) * t
    vertical((x, 0.5 + 0.3 * calc.cos(180deg / x)))
  }
  assert(range(1, 4).all(n => 0.5 + 0.3 * calc.cos(360deg * n) > 3 / 4))
  assert(
    range(1, 3).all(n => 0.5 + 0.3 * calc.cos(180deg * (2 * n + 1)) < 1 / 4),
  )
  line(
    ..range(501).map(j => path(j / 500)),
    stroke: (dash: "dashed", thickness: 0.65pt),
    mark: filled-end,
  )
  let limit-point = vertical((0, 0.375))
  circle(limit-point, radius: 0.36, fill: white)
  content(limit-point, $zeta$, anchor: "east")
  content((0, 0), $A$, anchor: "south-east")
  content((0, 0), $O$, anchor: "north-east")
  for (y, label) in ((1, $B$), (1 / 4, $C$), (3 / 4, $D$)) {
    content(vertical((0, y)), label, anchor: "east")
  }
  content((side + 8, 0), $x$, anchor: "north")
  content((0, side + 5), $y$, anchor: "east")
  content(vertical((0.79, 0.54)), $G$)
  content(path(0.04), $gamma$, anchor: "south-west")
})

#let slit-accesses() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let radius = 28
  let end-point = (radius * 0.45, 0)
  let lower-left(t) = sum-point(end-point, (
    -radius * 0.65 * t,
    -radius * (0.45 * t - 0.12 * t * calc.sin(360deg * t)),
  ))
  let lower-right(t) = sum-point(end-point, (
    radius * (0.10 * t * calc.sin(360deg * t) + 0.05 * t),
    -radius * 0.65 * t,
  ))
  let upper(t) = sum-point(end-point, (
    radius * (-0.55 * t + 0.08 * calc.sin(180deg * t)),
    radius * 0.6 * t,
  ))
  assert(
    range(101).all(j => {
      (lower-left, lower-right, upper).all(f => {
        let p = f(j / 100)
        calc.pow(p.at(0), 2) + calc.pow(p.at(1), 2) < calc.pow(radius, 2)
      })
    }),
  )
  circle((0, 0), radius: radius)
  line((0, 0), (radius, 0))
  for f in (lower-left, lower-right, upper) {
    line(..range(151).map(j => f(j / 150)), stroke: 0.85pt)
  }
  // Successive transverse arcs meet the two approaches at their endpoints.
  let levels = (0.86, 0.64, 0.46, 0.30, 0.18)
  line(
    sum-point(lower-right(levels.first()), (radius * 0.06, -radius * 0.04)),
    lower-right(levels.first()),
    stroke: (dash: "dashed", thickness: 0.45pt),
  )
  for (j, level) in levels.enumerate() {
    let first = if calc.rem(j, 2) == 0 { lower-right } else { lower-left }
    let second = if calc.rem(j, 2) == 0 { lower-left } else { lower-right }
    let a = first(level)
    let b = second(level)
    let center = times-point(sum-point(a, b), 0.5)
    let control = sum-point(center, (0, -radius * level * 0.15))
    bezier(a, b, control, stroke: (dash: "dashed", thickness: 0.45pt))
    if j + 1 < levels.len() {
      let next = levels.at(j + 1)
      let between(t) = {
        let parameter = level + (next - level) * t
        let p = second(parameter)
        let q = first(parameter)
        sum-point(p, times-point(
          sum-point(q, times-point(p, -1)),
          -0.12 * calc.sin(180deg * t),
        ))
      }
      line(..range(81).map(k => between(k / 80)), stroke: (
        dash: "dashed",
        thickness: 0.45pt,
      ))
    }
  }
  line(
    ..range(61).map(j => lower-left(levels.last() * (1 - j / 70))),
    stroke: (dash: "dashed", thickness: 0.45pt),
    mark: (end: "stealth", fill: black, scale: 0.5),
  )
  content((0, 0), $O$, anchor: "east")
  content(end-point, $zeta$, anchor: "south-west")
  content(lower-left(1), $gamma_1$, anchor: "east")
  content(lower-right(1), $gamma_2$, anchor: "north")
  content(upper(0.65), $gamma'$, anchor: "north-east")
  content((-radius * 0.3, radius * 0.28), $G_2$)
})

#let greatest-common-divisor(a, b) = {
  while b != 0 {
    let old = b
    b = calc.rem(a, b)
    a = old
  }
  a
}

#let rational-slits() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let scale = 64
  line((-scale * 0.31, 0), (scale * 0.31, 0))
  let rays = ()
  for q in range(2, 7) {
    for p in range(1, q) {
      if greatest-common-divisor(p, q) == 1 {
        rays.push((p, q))
        line((0, 0), polar-point(scale / q, p / q * 180deg), stroke: 0.8pt)
      }
    }
  }
  assert(rays.len() == 11)
  content((-scale * 0.25, scale * 0.12), $G_3$)
})

#let alternating-access-arc() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let radius = 35
  let middle(r) = -90deg + 30deg * calc.sin(720deg * r / radius)
  let spread(r) = 39deg + 9deg * calc.sin(360deg * r / radius)
  let left(r) = polar-point(r, middle(r) - spread(r))
  let right(r) = polar-point(r, middle(r) + spread(r))
  let boundary-left = range(301).map(j => left(radius * j / 300))
  let boundary-right = range(301).map(j => right(radius * j / 300))
  let closing(t) = polar-point(
    radius * (1 + 0.25 * calc.sin(180deg * t)),
    middle(radius) - spread(radius) + 2 * spread(radius) * t,
  )
  let levels = (1.0, 0.75, 0.5, 0.25).map(it => it * radius)
  let stripe-gap(r) = calc.min(0.55, 0.1 * r)
  let stripe-angle(r) = stripe-gap(r) / r * 1rad
  for r in levels { circle((0, 0), radius: r, stroke: 0.4pt) }
  line(..boundary-left, stroke: 0.85pt)
  line(..boundary-right, stroke: 0.85pt)
  line(..range(201).map(j => closing(j / 200)), stroke: 0.85pt)
  let start = left(levels.first())
  for (j, r) in levels.enumerate() {
    let left-angle = middle(r) - spread(r)
    let right-angle = middle(r) + spread(r)
    let reverse = calc.rem(j, 2) == 1
    let start-angle = if reverse { right-angle } else { left-angle }
    let stop-angle = if reverse { left-angle } else { right-angle }
    let across(t) = polar-point(r, start-angle + (stop-angle - start-angle) * t)
    line(..range(121).map(k => across(k / 120)), stroke: 0.85pt)
    let across-stripe(t) = {
      let s = if reverse { 1 - t } else { t }
      polar-point(
        r - stripe-gap(r) * calc.sin(180deg * s),
        start-angle
          + (stop-angle - start-angle) * t
          + stripe-angle(r) * calc.cos(180deg * s),
      )
    }
    line(..range(121).map(k => across-stripe(k / 120)), stroke: (
      dash: "dotted",
      thickness: 0.4pt,
    ))
    if j < 3 {
      let midpoint = across(0.5)
      let direction = if reverse { -1 } else { 1 }
      line(
        sum-point(midpoint, (-2 * direction, 0)),
        sum-point(midpoint, (2 * direction, 0)),
        mark: filled-end,
      )
    }
    if j + 1 < levels.len() {
      let next = levels.at(j + 1)
      let following(t) = {
        let rr = r + (next - r) * t
        let side = if reverse { -1 } else { 1 }
        polar-point(rr, middle(rr) + side * (spread(rr) - stripe-angle(rr)))
      }
      line(..range(161).map(k => following(k / 160)), stroke: (
        dash: "dotted",
        thickness: 0.4pt,
      ))
    }
  }
  line(
    ..range(101).map(j => {
      let r = levels.last() * (1 - j / 100)
      if r == 0 { (0, 0) } else {
        polar-point(r, middle(r) - spread(r) + stripe-angle(r))
      }
    }),
    stroke: (dash: "dotted", thickness: 0.4pt),
  )
  let left-indicator = left(radius * 0.30)
  line(
    sum-point(left-indicator, (-1.5, -1.5)),
    sum-point(left-indicator, (1.5, 1.5)),
    mark: filled-end,
  )
  let curl-point = right(radius * 0.35)
  line(
    sum-point(curl-point, (2, 0.5)),
    sum-point(curl-point, (-2, -0.5)),
    mark: filled-end,
  )
  let outside-indicator = left(radius * 0.94)
  line(
    sum-point(outside-indicator, (-1.3, -2)),
    sum-point(outside-indicator, (-1.3, 2)),
    mark: filled-end,
  )
  content(left(radius), $ast$, padding: 0)
  content((0, 0), $sigma$, anchor: "south")
  content(left(radius * 0.48), $tilde(delta)_1$, anchor: "east")
  content(right(radius * 0.62), $tilde(delta)_2$, anchor: "south-west")
  content(closing(0.5), $tilde(delta)_0$, anchor: "north")
  content(
    polar-point(levels.first(), middle(levels.first())),
    $tilde(delta)_3$,
    anchor: "north",
  )
})

#let product-complex(a, b) = (
  a.at(0) * b.at(0) - a.at(1) * b.at(1),
  a.at(0) * b.at(1) + a.at(1) * b.at(0),
)
#let norm-squared(p) = calc.pow(p.at(0), 2) + calc.pow(p.at(1), 2)
#let quotient-complex(a, b) = {
  assert(norm-squared(b) > 0)
  times-point(product-complex(a, (b.at(0), -b.at(1))), 1 / norm-squared(b))
}
#let power-complex(w, n) = {
  let result = (1, 0)
  for _ in range(n) { result = product-complex(result, w) }
  result
}

#let dense-access-images() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let coefficients = ((2, (-0.46, 0)), (9, (0.007, 0)))
  // Re F'>0 throughout the closed disk, hence F is univalent there.
  assert(coefficients.map(((n, a)) => n * calc.sqrt(norm-squared(a))).sum() < 1)
  let forward(w) = {
    let z = w
    for (n, a) in coefficients {
      z = sum-point(z, product-complex(a, power-complex(w, n)))
    }
    z
  }
  let derivative(w) = {
    let value = (1, 0)
    for (n, a) in coefficients {
      value = sum-point(value, times-point(
        product-complex(a, power-complex(w, n - 1)),
        n,
      ))
    }
    value
  }
  let inverse(z, seed: (0, 0)) = {
    let w = seed
    for _ in range(30) {
      if norm-squared(sum-point(forward(w), times-point(z, -1))) < 1e-20 {
        break
      }
      w = sum-point(w, times-point(
        quotient-complex(
          sum-point(forward(w), times-point(z, -1)),
          derivative(w),
        ),
        -1,
      ))
    }
    assert(norm-squared(sum-point(forward(w), times-point(z, -1))) < 1e-16)
    w
  }
  let unit(t) = polar-point(1, 360deg * t)
  let w-zero = polar-point(1, 80deg)
  let z-zero = forward(w-zero)
  let rho = 0.85
  let hits = interval-roots(
    t => (
      norm-squared(sum-point(forward(unit(t)), times-point(z-zero, -1)))
        - calc.pow(rho, 2)
    ),
    steps: 1000,
  )
  assert(hits.len() == 2)
  let ends = hits.map(unit).sorted(key: p => p.at(0))
  let z-ends = ends.map(forward)
  let angles = z-ends.map(p => {
    let d = sum-point(p, times-point(z-zero, -1))
    calc.atan2(d.at(0), d.at(1))
  })
  let delta = angles.last() - angles.first()
  while delta <= 0deg { delta += 360deg }
  let midpoint = sum-point(z-zero, polar-point(rho, angles.first() + delta / 2))
  if norm-squared(inverse(midpoint)) >= 1 { delta -= 360deg }
  let z-arc(t) = sum-point(z-zero, polar-point(rho, angles.first() + delta * t))
  let z-points = range(301).map(j => z-arc(j / 300))
  let w-points = ()
  let previous = ends.first()
  for z in z-points {
    previous = inverse(z, seed: previous)
    assert(norm-squared(previous) <= 1.000001)
    w-points.push(previous)
  }
  let radius = 21
  let separate = (60, -1)
  let display-w(p) = times-point(p, radius)
  let display-z(p) = sum-point(separate, times-point(
    turn-point(p, 65deg),
    radius,
  ))
  circle((0, 0), radius: radius)
  line(..w-points.map(display-w), stroke: 0.85pt)
  line(
    ..range(361).map(j => display-z(forward(unit(j / 360)))),
    close: true,
    stroke: 0.85pt,
  )
  line(..z-points.map(display-z))
  let first-sample = 110
  let second-sample = 190
  for (point, label, side) in (
    (display-w(w-zero), $w_0$, "south-west"),
    (display-w(w-points.at(first-sample)), $w_(n_k)$, "north-east"),
    (display-w(w-points.at(second-sample)), $b_k$, "north-east"),
    (display-z(z-zero), $z_0$, "south-east"),
    (display-z(z-points.at(first-sample)), $z_(n_k)$, "north"),
    (display-z(z-points.at(second-sample)), $a_k$, "north"),
  ) {
    circle(point, radius: 0.38, fill: white)
    content(point, label, anchor: side)
  }
  content(display-w(ends.first()), $sigma'_k$, anchor: "south-east")
  content(display-w(ends.last()), $sigma''_k$, anchor: "west")
  content(
    sum-point(display-z(z-ends.first()), (-1.2, 0)),
    $zeta'_k$,
    anchor: "east",
  )
  content(
    sum-point(display-z(z-ends.last()), (1, -0.5)),
    $zeta''_k$,
    anchor: "north-west",
  )
  content(display-z(z-arc(0.18)), $gamma'_k$, anchor: "north")
  content(display-z(z-arc(0.78)), $gamma''_k$, anchor: "north-west")
})
