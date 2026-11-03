#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, polar-point, sum-point, times-point, turn-point,
)

#let flow-product(a, b) = (
  a.at(0) * b.at(0) - a.at(1) * b.at(1),
  a.at(0) * b.at(1) + a.at(1) * b.at(0),
)
#let flow-norm(a) = calc.sqrt(a.at(0) * a.at(0) + a.at(1) * a.at(1))
#let flow-difference(a, b) = sum-point(a, times-point(b, -1))
#let flow-quotient(a, b) = {
  let square = b.at(0) * b.at(0) + b.at(1) * b.at(1)
  assert(square > 0)
  times-point(flow-product(a, (b.at(0), -b.at(1))), 1 / square)
}
#let flow-root(z) = {
  let radius = flow-norm(z)
  (
    calc.sqrt(calc.max(0, (radius + z.at(0)) / 2)),
    (if z.at(1) < 0 { -1 } else { 1 })
      * calc.sqrt(calc.max(0, (radius - z.at(0)) / 2)),
  )
}
#let flow-window(points, width, height) = {
  let part = ()
  for p in points {
    if calc.abs(p.at(0)) <= width and calc.abs(p.at(1)) <= height {
      part.push(p)
    } else {
      if part.len() >= 2 { cetz.draw.line(..part) }
      part = ()
    }
  }
  if part.len() >= 2 { cetz.draw.line(..part) }
}
#let flow-level-line(normal, level, width, height, stroke: 0.5pt) = {
  let cuts = ()
  for x in (-width, width) {
    if calc.abs(normal.at(1)) > 0.000001 {
      let y = (level - normal.at(0) * x) / normal.at(1)
      if calc.abs(y) <= height { cuts.push((x, y)) }
    }
  }
  for y in (-height, height) {
    if calc.abs(normal.at(0)) > 0.000001 {
      let x = (level - normal.at(1) * y) / normal.at(0)
      if calc.abs(x) <= width { cuts.push((x, y)) }
    }
  }
  if cuts.len() >= 2 {
    cetz.draw.line(cuts.first(), cuts.last(), stroke: stroke)
  }
}

#let uniform-potential-flow() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  // For f(z)=a z, velocity is conjugate(a), at this chosen angle.
  let velocity-angle = 53deg
  let direction = polar-point(1, velocity-angle)
  let normal = turn-point(direction, 90deg)
  for k in range(-8, 9) {
    flow-level-line(normal, 4.4 * k, 31, 19, stroke: if calc.abs(k) == 3 {
      0.9pt
    } else { 0.5pt })
    flow-level-line(direction, 4.4 * k, 31, 19)
  }
  line((-34, 0), (36, 0), mark: filled-end)
  line((0, -22), (0, 24), mark: filled-end)
  let vector-start = (-39, 7)
  line(
    vector-start,
    sum-point(vector-start, times-point(direction, 11)),
    mark: filled-end,
    name: "velocity",
  )
  content("velocity.mid", $overline(a)$, anchor: "north-west")
})

#let quadratic-potential-flow() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  // Re z²=x²-y², Im z²=2xy; three nonzero levels of each sign.
  let bound = 29
  for level in (50, 120, 210) {
    for side in (-1, 1) {
      for swap in (false, true) {
        flow-window(
          range(401).map(j => {
            let t = -bound + 2 * bound * j / 400
            let p = (side * calc.sqrt(t * t + level), t)
            if swap { (p.at(1), p.at(0)) } else { p }
          }),
          bound,
          bound,
        )
      }
      for sign-y in (-1, 1) {
        flow-window(
          range(401).map(j => {
            let x = side * (0.5 + (bound - 0.5) * j / 400)
            (x, sign-y * level / (2 * calc.abs(x)))
          }),
          bound,
          bound,
        )
      }
    }
  }
  line((-28, -28), (25, 25))
  line((25, 25), (30, 30), stroke: (dash: "dashed", thickness: 0.5pt))
  line((-28, 28), (28, -28))
  line((-33, 0), (35, 0), mark: filled-end)
  line((0, -33), (0, 35), mark: filled-end)
})

#let cylinder-potential-flow() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let radius-size = 11
  // The exterior inverse of w=z+1/z sends the rectangular w-grid
  // to the equipotential and stream curves outside the unit obstacle.
  let inverse-joukowsky(w) = {
    let discriminant = flow-root(flow-difference(flow-product(w, w), (4, 0)))
    let first = times-point(sum-point(w, discriminant), 0.5)
    let second = times-point(flow-difference(w, discriminant), 0.5)
    let z = if flow-norm(first) >= flow-norm(second) { first } else { second }
    assert(flow-norm(z) >= 1 - 0.000001)
    times-point(z, radius-size)
  }
  for height in (0.18, 0.5, 0.9, 1.45) {
    for side in (-1, 1) {
      flow-window(
        range(601).map(j => {
          inverse-joukowsky((-5.5 + 11 * j / 600, side * height))
        }),
        39,
        25,
      )
    }
  }
  for value in (
    -3.8,
    -3.2,
    -2.6,
    -2.1,
    -1.4,
    -0.7,
    0.7,
    1.4,
    2.1,
    2.6,
    3.2,
    3.8,
  ) {
    for side in (-1, 1) {
      flow-window(
        range(351).map(j => {
          inverse-joukowsky((value, side * (0.000001 + 2.7 * j / 350)))
        }),
        39,
        25,
      )
    }
  }
  circle((0, 0), radius: radius-size)
  line((-41, 0), (44, 0), mark: filled-end)
  line((0, -27), (0, 30), mark: filled-end)
})

#let two-source-potential-flow() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let focus-distance = 16
  // w=(z-a)/(z-b), a=-1,b=1. Rays and concentric circles in w
  // become the two orthogonal circle pencils in z.
  let inverse-mobius(w) = times-point(
    flow-quotient(sum-point(w, (1, 0)), flow-difference(w, (1, 0))),
    focus-distance,
  )
  for (side, heights) in (
    (1, (0.32, 0.43, 0.55, 1.05)),
    (-1, (0.38, 0.5, 0.65, 0.94, 1.05)),
  ) {
    for height in heights {
      let ray-angle = -side * 2 * calc.atan(1 / height)
      let points = range(601).map(j => {
        inverse-mobius(polar-point(calc.exp(-12 + 24 * j / 600), ray-angle))
      })
      line((-focus-distance, 0), ..points, (focus-distance, 0))
    }
  }
  for ratio in (0.13, 0.22) {
    for q in (ratio, 1 / ratio) {
      flow-window(
        range(801).map(j => {
          inverse-mobius(polar-point(q, j * 360deg / 800))
        }),
        32,
        24,
      )
    }
  }
  for ratio in (0.55, 0.72) {
    let square = ratio * ratio
    let center-distance = focus-distance * (1 + square) / (1 - square)
    let radius-size = focus-distance * 2 * ratio / (1 - square)
    let height = calc.min(24, radius-size * 0.98)
    for side in (-1, 1) {
      line(
        ..range(401).map(j => {
          let y = -height + 2 * height * j / 400
          (
            side
              * (
                center-distance - calc.sqrt(radius-size * radius-size - y * y)
              ),
            y,
          )
        }),
      )
    }
  }
  line((-34, 0), (34, 0))
  line((0, -26), (0, 26))
})

#let double-logarithmic-spirals() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let angle-view = 27deg
  let half-distance = 25
  let source-rate = 1
  let circulation = 0.8
  let a = turn-point((-half-distance, 0), angle-view)
  let b = turn-point((half-distance, 0), angle-view)
  let inverse-mobius(w) = turn-point(
    times-point(
      flow-quotient(sum-point(w, (1, 0)), flow-difference(w, (1, 0))),
      half-distance,
    ),
    angle-view,
  )
  // With log w=t+iθ, the three main curves have Im=m θ-Γ t constant.
  // The transverse curve has Re[(m-iΓ)log w]=m t+Γ θ constant.
  let spiral(phase, slope) = range(1801).map(j => {
    let t = -13 + 26 * j / 1800
    inverse-mobius(polar-point(calc.exp(t), (phase + slope * t) * 1rad))
  })
  for phase in (2.5, calc.pi, 3.8) {
    let path = spiral(phase, circulation / source-rate)
    assert(path.all(p => flow-norm(p) < 65))
    line(..path)
  }
  let transverse = spiral(calc.pi, -source-rate / circulation)
  assert(transverse.all(p => flow-norm(p) < 65))
  line(..transverse)
  line(a, b, stroke: 0.3pt)
  let label-normal = polar-point(3.6, angle-view + 90deg)
  content(sum-point(a, label-normal), $a$)
  content(flow-difference(b, label-normal), $b$)
})

#let dipole-level-circles() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let potential-angle = 38deg
  // For F=c/z, each nonzero Re/Im level is a circle through0.
  // Its centre is half the appropriate signed level coefficient.
  for direction in (potential-angle, potential-angle + 90deg) {
    for side in (-1, 1) {
      for radius-size in (6, 9, 16, 21) {
        circle(polar-point(side * radius-size, direction), radius: radius-size)
      }
    }
  }
  let first-end = polar-point(48, potential-angle)
  let second-end = polar-point(48, potential-angle + 90deg)
  line(polar-point(-46, potential-angle), first-end, mark: filled-end)
  line(polar-point(-46, potential-angle + 90deg), second-end, mark: filled-end)
  content(first-end, $R e^(i alpha)$, anchor: "south-west", angle: 10deg)
  content(second-end, $i R e^(i alpha)$, anchor: "south-east", angle: 10deg)
})
