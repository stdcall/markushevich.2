#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, polar-point, sum-point, times-point,
)

#let growth-indicators() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let curve-stroke = 0.7pt
  let axis-stroke = 0.4pt
  let direction-stroke = 0.35pt
  let circle-arrow(center, radius, start, stop) = arc(
    sum-point(center, polar-point(radius, start)),
    start: start,
    stop: stop,
    radius: radius,
    stroke: direction-stroke,
    mark: filled-end,
  )
  let axes(origin, left, right, bottom, top) = {
    line(
      sum-point(origin, (-left, 0)),
      sum-point(origin, (right, 0)),
      stroke: axis-stroke,
      mark: filled-end,
    )
    line(
      sum-point(origin, (0, -bottom)),
      sum-point(origin, (0, top)),
      stroke: axis-stroke,
      mark: filled-end,
    )
  }

  // h(theta)=|a| cos(theta+arg a). The diameter endpoint is conjugate(a).
  let conjugate-a = (27, 10)
  let center-a = times-point(conjugate-a, 0.5)
  let radius-a = calc.sqrt(
    calc.pow(center-a.at(0), 2) + calc.pow(center-a.at(1), 2),
  )
  assert(calc.abs(radius-a * 2 - calc.sqrt(27 * 27 + 10 * 10)) < 1e-10)
  circle(center-a, radius: radius-a, stroke: curve-stroke)
  axes((0, 0), 5, 31, 22, 28)
  line((0, 0), conjugate-a, stroke: axis-stroke)
  // The circle is traversed twice; each pair follows increasing 2 theta.
  for inset in (1.5, 3.1) {
    circle-arrow(center-a, radius-a - inset, 48deg, 76deg)
    circle-arrow(center-a, radius-a - inset, 218deg, 243deg)
  }
  content((-1, -0.5), $O$, anchor: "north-east")
  content(
    sum-point(conjugate-a, (0.4, 0.4)),
    $overline(a)$,
    anchor: "south-west",
  )
  content((-5, 31), [1)], anchor: "south-west")

  // h(theta)=|sin theta|: circles of diameter one, centered at +/- i/2.
  let middle = (49, 0)
  let middle-radius = 9.7
  axes(middle, 11, 12, 22, 24)
  for sign in (-1, 1) {
    let center = sum-point(middle, (0, sign * middle-radius))
    circle(center, radius: middle-radius, stroke: curve-stroke)
    circle-arrow(center, middle-radius - 1.6, 145deg, 193deg)
    circle-arrow(center, middle-radius - 1.6, -25deg, 25deg)
  }
  content(
    sum-point(middle, (0.5, 2 * middle-radius)),
    $i$,
    anchor: "south-west",
  )
  content(
    sum-point(middle, (0.5, -2 * middle-radius)),
    $-i$,
    anchor: "north-west",
  )
  content(sum-point(middle, (-11, 31)), [2,3)], anchor: "south-west")

  // Exact polar parametrization w(theta)=cos(2 theta) exp(i theta).
  let rose-origin = (86, 0)
  let rose-radius = 19
  let rose-point(angle) = sum-point(
    rose-origin,
    polar-point(rose-radius * calc.cos(2 * angle), angle),
  )
  let rose-curve = range(721).map(j => rose-point(j * 0.5deg))
  assert(calc.abs(rose-point(45deg).at(0) - rose-origin.at(0)) < 1e-10)
  assert(calc.abs(rose-point(45deg).at(1) - rose-origin.at(1)) < 1e-10)
  line(..rose-curve, stroke: curve-stroke)
  axes(rose-origin, 21, 23, 23, 25)
  // Four outer arrows follow the same increasing-theta traversal.
  for turn in range(4) {
    let center = sum-point(rose-origin, polar-point(
      0.60 * rose-radius,
      turn * 90deg,
    ))
    circle-arrow(
      center,
      0.30 * rose-radius,
      turn * 90deg - 28deg,
      turn * 90deg + 28deg,
    )
  }
  // Tangents at the four zero-radius passages; short direction tails are
  // parallel to these tangents, as in the source, rather than extra petals.
  for (angle, direction) in (
    (45deg, 225deg),
    (135deg, 135deg),
    (225deg, 45deg),
    (315deg, 315deg),
  ) {
    let tangent = polar-point(1, direction)
    let normal = polar-point(0.9, direction + 90deg)
    let tail = sum-point(rose-origin, sum-point(
      times-point(tangent, -2.4),
      normal,
    ))
    let tip = sum-point(rose-origin, sum-point(
      times-point(tangent, 4.1),
      normal,
    ))
    line(tail, tip, stroke: direction-stroke, mark: filled-end)
  }
  content(sum-point(rose-origin, (-7, 31)), [4)], anchor: "south-west")
  content(
    sum-point(rose-origin, (1, -rose-radius - 0.5)),
    $(n=2)$,
    anchor: "north-west",
  )
})
