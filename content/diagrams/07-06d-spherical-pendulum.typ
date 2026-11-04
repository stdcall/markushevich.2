#import "@preview/cetz:0.5.2"

#let plus(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
#let times(k, a) = (k * a.at(0), k * a.at(1))
#let arc-points(radius, start, end, count: 80) = range(count + 1).map(j => {
  let angle = start + (end - start) * j / count
  (radius * calc.cos(angle), radius * calc.sin(angle))
})

#let pendulum-coordinates() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  let head(a, b, length: 1.8, width: 1.1) = {
    let delta = plus(b, times(-1, a))
    let norm = calc.sqrt(delta.at(0) * delta.at(0) + delta.at(1) * delta.at(1))
    let direction = times(1 / norm, delta)
    let normal = (-direction.at(1), direction.at(0))
    let base = plus(b, times(-length, direction))
    line(
      b,
      plus(base, times(width / 2, normal)),
      plus(b, times(-0.67 * length, direction)),
      plus(base, times(-width / 2, normal)),
      close: true,
      fill: black,
      stroke: none,
    )
  }
  let arrow(a, b) = {
    let delta = plus(b, times(-1, a))
    let norm = calc.sqrt(delta.at(0) * delta.at(0) + delta.at(1) * delta.at(1))
    line(a, plus(b, times(-1.0 / norm, delta)), stroke: 0.5pt)
    head(a, b)
  }
  let radius = 22
  let origin = (0, 0)
  let radial = 0.8
  let height = calc.sqrt(1 - radial * radial)
  let azimuth = 30deg
  // Oblique coordinate display with a conventional spherical outline.
  let display(x, y, u) = (
    radius * 0.8 * (0.8 * x + 0.4 * y),
    radius * 0.8 * (0.9 * y + 0.65 * u),
  )
  let foot = display(radial * calc.cos(azimuth), radial * calc.sin(azimuth), 0)
  let point = display(
    radial * calc.cos(azimuth),
    radial * calc.sin(azimuth),
    height,
  )
  let y-end = display(0, 1.71875, 0)
  let bracket(a, b, bow, first, last) = {
    let delta = plus(b, times(-1, a))
    let points = range(31).map(j => {
      let t = first + (last - first) * j / 30
      plus(plus(a, times(t, delta)), times(calc.sin(180deg * t), bow))
    })
    line(..points, stroke: 0.4pt)
  }

  circle(origin, radius: radius, stroke: 0.7pt)
  let equator = arc-points(radius, 180deg, 360deg).map(p => (
    p.at(0),
    0.43 * p.at(1),
  ))
  line(..equator, stroke: 0.7pt)
  arrow(origin, (1.32 * radius, 0))
  arrow(origin, y-end)
  arrow(origin, (0, 1.34 * radius))
  line(origin, point, stroke: 0.5pt)
  line(origin, foot, point, stroke: 0.5pt)

  bracket(origin, point, (-1.8, 2.1), 0, 0.39)
  bracket(origin, point, (-1.8, 2.1), 0.70, 1)
  bracket(foot, point, (2.1, 0), 0, 0.15)
  bracket(foot, point, (2.1, 0), 0.85, 1)
  let ray-angle = calc.atan2(foot.at(0), foot.at(1))
  let angle-arc = arc-points(0.50 * radius, 0deg, ray-angle)
  line(..angle-arc.slice(12, -12), stroke: 0.4pt)
  head(angle-arc.at(2), angle-arc.first(), length: 1.1, width: 0.8)
  head(angle-arc.at(-3), angle-arc.last(), length: 1.1, width: 0.8)

  content((-0.6, -0.6), $0$, anchor: "north-east")
  content((1.32 * radius, -0.5), $x$, anchor: "north")
  content(plus(y-end, (0.8, 0)), $y$, anchor: "west")
  content((-0.7, 1.34 * radius), $u$, anchor: "east")
  content(plus(point, (0, 0.5)), $M$, anchor: "south")
  content(plus(times(0.51, point), (-0.6, 2.1)), $l$)
  content(plus(times(0.5, plus(foot, point)), (2.4, 0)), $u$)
  content((0.37 * radius, 0.22 * radius), $rho$, anchor: "south")
  content((0.62 * radius, 0.13 * radius), $phi$, anchor: "west")
})
