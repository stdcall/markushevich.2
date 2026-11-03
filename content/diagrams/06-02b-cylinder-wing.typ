#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, filled-heads, polar-point, sum-point, times-point,
)

#let wing-joukowski(p) = {
  let square = p.at(0) * p.at(0) + p.at(1) * p.at(1)
  assert(square > 0)
  ((p.at(0) + p.at(0) / square) / 2, (p.at(1) - p.at(1) / square) / 2)
}

#let cylinder-stream-value(p, circulation) = {
  let radius = calc.sqrt(p.at(0) * p.at(0) + p.at(1) * p.at(1))
  (p.at(1) * (1 - 1 / (radius * radius)) - 2 * circulation * calc.ln(radius))
}

#let cylinder-flow-direction(p, circulation) = {
  let (x, y) = p
  let square = x * x + y * y
  let speed = (
    1 + (y * y - x * x) / (square * square) - 2 * circulation * y / square,
    -2 * x * y / (square * square) + 2 * circulation * x / square,
  )
  let norm = calc.sqrt(speed.at(0) * speed.at(0) + speed.at(1) * speed.at(1))
  assert(norm > 0)
  times-point(speed, 1 / norm)
}

#let cylinder-flow-step(p, circulation, step-size) = {
  let v1 = cylinder-flow-direction(p, circulation)
  let v2 = cylinder-flow-direction(
    sum-point(p, times-point(v1, step-size / 2)),
    circulation,
  )
  let v3 = cylinder-flow-direction(
    sum-point(p, times-point(v2, step-size / 2)),
    circulation,
  )
  let v4 = cylinder-flow-direction(
    sum-point(p, times-point(v3, step-size)),
    circulation,
  )
  let weighted = sum-point(sum-point(v1, v4), times-point(sum-point(v2, v3), 2))
  sum-point(p, times-point(weighted, step-size / 6))
}

#let cylinder-flow-half(start, circulation, stop: none) = {
  let points = (start,)
  let p = start
  let x-limit = if circulation > 1 { 4.4 } else if circulation == 1 {
    4.1
  } else { 4.9 }
  for iteration in range(1600) {
    let next = cylinder-flow-step(p, circulation, 0.012)
    points.push(next)
    p = next
    if calc.abs(p.at(0)) > x-limit or p.at(1) > 4.35 { break }
    if stop != none {
      let distance = sum-point(p, times-point(stop, -1))
      if (
        distance.at(0) * distance.at(0) + distance.at(1) * distance.at(1)
          < 0.0009
      ) { break }
    }
  }
  points
}

#let cylinder-flow-clipped(points, lower-edge) = {
  let pieces = ()
  let piece = ()
  for (j, current) in points.enumerate() {
    if j > 0 {
      let previous = points.at(j - 1)
      if (previous.at(1) < lower-edge) != (current.at(1) < lower-edge) {
        let fraction = (
          (lower-edge - previous.at(1)) / (current.at(1) - previous.at(1))
        )
        let crossing = sum-point(previous, times-point(
          sum-point(current, times-point(previous, -1)),
          fraction,
        ))
        piece.push(crossing)
        if current.at(1) < lower-edge {
          if piece.len() >= 2 { pieces.push(piece) }
          piece = ()
        }
      }
    }
    if current.at(1) >= lower-edge { piece.push(current) }
  }
  if piece.len() >= 2 { pieces.push(piece) }
  pieces
}

#let cylinder-flow-mirror(points) = {
  points.rev().map(p => (-p.at(0), p.at(1)))
}

#let cylinder-stream-radius(value, circulation) = {
  let lower = 1.0
  let upper = 5.0
  for iteration in range(60) {
    let middle = (lower + upper) / 2
    if cylinder-stream-value((0, -middle), circulation) > value {
      lower = middle
    } else { upper = middle }
  }
  (lower + upper) / 2
}

#let cylinder-circulation-flow(regime, unit-size: 7.2) = cetz.canvas(
  length: 1mm,
  {
    import cetz.draw: *
    diagram-style()
    assert(regime in ("supercritical", "critical", "subcritical"))
    let circulation = (
      supercritical: 1.5,
      critical: 1.0,
      subcritical: 0.75,
    ).at(regime)
    let x-limit = (supercritical: 4.4, critical: 4.1, subcritical: 4.9).at(
      regime,
    )
    let lower-edge = (supercritical: -4, critical: -3.9, subcritical: -4.4).at(
      regime,
    )
    let axis-tail = (supercritical: 1, critical: 1.65, subcritical: 1.3).at(
      regime,
    )
    let local(p) = times-point(p, unit-size)
    let trajectory(points, arrow: false) = {
      for piece in cylinder-flow-clipped(points, lower-edge) {
        line(..piece.map(local), mark: if arrow { filled-end } else { none })
      }
    }
    let negative-radii = if regime == "supercritical" {
      (
        1.21,
        1.3,
        1.4,
        1.5,
        1.6,
        1.7,
        1.8,
        1.91,
        2.03,
        2.15,
        2.3,
        2.49,
        2.7,
        2.92,
        3.16,
        3.5,
        3.85,
        4.15,
        4.45,
        4.75,
      )
    } else if regime == "critical" {
      (
        1.15,
        1.3,
        1.47,
        1.64,
        1.82,
        2,
        2.19,
        2.4,
        2.63,
        2.87,
        3.1,
        3.34,
        3.61,
        3.86,
        4.15,
        4.45,
        4.75,
      )
    } else {
      (
        1.13,
        1.28,
        1.43,
        1.58,
        1.75,
        1.85,
        2.1,
        2.28,
        2.49,
        2.7,
        2.95,
        3.2,
        3.5,
        3.8,
        4.1,
        4.5,
        4.85,
        5.2,
      )
    }
    let headed-negative = (
      supercritical: 10,
      critical: 8,
      subcritical: 6,
    ).at(regime)
    for (j, radius) in negative-radii.enumerate() {
      let half = cylinder-flow-half((0, -radius), circulation)
      trajectory(
        cylinder-flow-mirror(half) + half.slice(1),
        arrow: j < headed-negative,
      )
    }
    if regime == "supercritical" {
      let saddle-height = circulation + calc.sqrt(circulation * circulation - 1)
      let saddle = (0, saddle-height)
      let value = cylinder-stream-value(saddle, circulation)
      let radius = cylinder-stream-radius(value, circulation)
      let half-loop = cylinder-flow-half(
        (0, -radius),
        circulation,
        stop: saddle,
      )
      let loop = cylinder-flow-mirror(half-loop) + half-loop.slice(1)
      trajectory((saddle,) + loop + (saddle,))
      let outer = cylinder-flow-half(
        (0.001, saddle-height + 0.001),
        circulation,
      )
      trajectory(cylinder-flow-mirror(outer) + (saddle,) + outer, arrow: true)
      let inner-radius = cylinder-stream-radius(value / 4, circulation)
      let inner-half = cylinder-flow-half((0, -inner-radius), circulation)
      // A closed orbit is completed at its next crossing of the upper axis.
      let upper-crossing = inner-half
        .enumerate()
        .find(pair => {
          pair.at(0) > 20 and pair.at(1).at(0) <= 0
        })
      assert(upper-crossing != none)
      let inner = inner-half.slice(0, upper-crossing.at(0))
      let top = (0, inner.last().at(1))
      trajectory((top,) + cylinder-flow-mirror(inner) + inner.slice(1) + (top,))
    } else if regime == "critical" {
      let near = (0.001, 1 + calc.sqrt(3) * 0.001)
      let half = cylinder-flow-half(near, circulation)
      trajectory(cylinder-flow-mirror(half) + ((0, 1),) + half, arrow: true)
      let upper = cylinder-flow-half((0, 3.4), circulation)
      trajectory(cylinder-flow-mirror(upper) + upper.slice(1), arrow: true)
    } else {
      let critical = (calc.sqrt(1 - circulation * circulation), circulation)
      let half = cylinder-flow-half(times-point(critical, 1.001), circulation)
      trajectory(
        cylinder-flow-mirror(half) + ((-critical.at(0), critical.at(1)),),
      )
      trajectory((critical,) + half, arrow: true)
      for radius in (1.85, 2.55, 3.2, 3.9) {
        let upper = cylinder-flow-half((0, radius), circulation)
        trajectory(cylinder-flow-mirror(upper) + upper.slice(1), arrow: true)
      }
    }
    circle((0, 0), radius: unit-size, stroke: 0.8pt)
    line(
      (0, 0),
      local((x-limit + axis-tail, 0)),
      mark: filled-end,
      name: "flow-x",
    )
    line((0, 0), local((0, 4.85)), mark: filled-end, name: "flow-y")
    content("flow-x.end", $x$, anchor: "north-east")
    content("flow-y.end", $y$, anchor: "north-east")
    content((0, 0), $0$, anchor: "north-east")
  },
)

#let joukowski-profile-construction() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let unit-size = 12.5
  let camber-size = 0.22
  let outer-scale = 1.35
  let inner-center = (0, camber-size)
  let inner-radius = calc.sqrt(1 + camber-size * camber-size)
  let outer-center = (1 - outer-scale, outer-scale * camber-size)
  let outer-radius = outer-scale * inner-radius
  let touching = (1, 0)
  let wing-origin = (57.5, 0)
  let local(p) = times-point(p, unit-size)
  let image(p) = sum-point(wing-origin, local(wing-joukowski(p)))
  let center-distance = calc.sqrt(
    outer-center.at(0) * outer-center.at(0)
      + (outer-center.at(1) - camber-size) * (outer-center.at(1) - camber-size),
  )
  assert(calc.abs(center-distance - outer-radius + inner-radius) < 0.000001)
  // Both boundary images are obtained from the same defining circles.
  circle(local(inner-center), radius: unit-size * inner-radius)
  circle(local(outer-center), radius: unit-size * outer-radius)
  let start-angle = -calc.atan(camber-size)
  let inner-image = range(361).map(j => {
    let t = start-angle + (180deg - 2 * start-angle) * j / 360
    image(sum-point(inner-center, polar-point(inner-radius, t)))
  })
  let outer-image = range(721).map(j => {
    let t = start-angle + 360deg * j / 720
    image(sum-point(outer-center, polar-point(outer-radius, t)))
  })
  line(..inner-image)
  line(..outer-image)

  line(local((-1.9, 0)), local((1.8, 0)), mark: filled-end, name: "xi")
  line(local((0, -1.4)), local((0, 2)), mark: filled-end, name: "eta")
  line(
    sum-point(wing-origin, local((-1.4, 0))),
    sum-point(wing-origin, local((1.8, 0))),
    mark: filled-end,
    name: "x",
  )
  line(
    sum-point(wing-origin, local((0, -1.4))),
    sum-point(wing-origin, local((0, 2))),
    mark: filled-end,
    name: "y",
  )
  line(local(outer-center), local(touching), mark: filled-heads, name: "radius")
  for radius-size in (4.5, 5.3) {
    cetz.angle.angle(
      local(touching),
      local((0, 0)),
      local(outer-center),
      direction: "near",
      radius: radius-size,
      label: none,
    )
  }
  content("xi.end", $xi$, anchor: "north-west")
  content("eta.end", $eta$, anchor: "north-east")
  content("x.end", $x$, anchor: "north-west")
  content("y.end", $y$, anchor: "north-east")
  for (p, label) in (((-1, 0), $-1$), ((0, 0), $0$), ((1, 0), $1$)) {
    content(local(p), label, anchor: if p.at(0) <= 0 { "north-east" } else {
      "north-west"
    })
    content(
      sum-point(sum-point(wing-origin, local(p)), (0, -3)),
      label,
      anchor: if p.at(0) == 0 {
        "north-east"
      } else { "north-west" },
    )
  }
  content("radius.start", $alpha$, anchor: "south-east")
  content("radius.mid", $rho$, anchor: "south")
  content(sum-point(local(touching), (-6.2, -1.2)), $theta$, anchor: "north")
  content(
    local(sum-point(inner-center, polar-point(inner-radius, 125deg))),
    $gamma$,
    anchor: "north-west",
  )
  content(
    local(sum-point(outer-center, polar-point(outer-radius, 125deg))),
    $gamma'$,
    anchor: "north-west",
  )
  content(
    image(sum-point(inner-center, polar-point(inner-radius, 130deg))),
    $delta$,
    anchor: "south-east",
  )
  content(
    image(sum-point(outer-center, polar-point(outer-radius, 130deg))),
    $delta'$,
    anchor: "south-east",
  )
  content(local((1.25, 1.85)), $(zeta)$, anchor: "south")
  content(sum-point(wing-origin, local((1.25, 1.85))), $(z)$, anchor: "south")
})
